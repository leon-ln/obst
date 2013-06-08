package com.ll.obstquiz.handler.types;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import com.ll.obsquiz.value.CurrentUser;
import com.ll.obsquiz.value.DeviceSession;
import com.ll.obsquiz.value.Quiz;
import com.ll.obstquiz.handler.Handler;
import com.ll.obstquiz.tools.ParseVal;

public class QuizHandler implements Handler
{
	public static final String ACTION_PULLQUIZ = "pullquiz";
	public static final String ACTION_PULLQUIZES = "pullquizes";

	@Override
	public boolean handle(String action, HttpServletRequest re, HttpServletResponse resp) throws IOException, SQLException, ServletException 
	{
		if(ACTION_PULLQUIZ.equals(action))
		{
			
			int quizid = ParseVal.resolveInt(re, QUIZID);

			ArrayList<Quiz> questions = Quiz.getQuiz(quizid);
	
			Gson gson = new Gson();
			String result = gson.toJson(questions);

			resp.setCharacterEncoding("UTF-8");
			resp.setContentType("application/json");

			PrintWriter pw = new PrintWriter(resp.getOutputStream());

			pw.print(result);
			pw.flush();
		}
		else if(ACTION_PULLQUIZES.equals(action))
		{
			CurrentUser cu = DeviceSession.instance.getSession((String)re.getAttribute(SESSION));
			long lastSync = ParseVal.resolveLong(re, TIME);
			
			ArrayList<Quiz> questions = Quiz.getQuizes(cu.isSuper(), lastSync);

			Gson gson = new Gson();
			String result = gson.toJson(questions);

			resp.setCharacterEncoding("UTF-8");
			resp.setContentType("application/json");

			PrintWriter pw = new PrintWriter(resp.getOutputStream());

			pw.print(result);
			pw.flush();
		}
		return true;
	}

	@Override
	public String[] actions() 
	{
		return new String[]{ACTION_PULLQUIZ, ACTION_PULLQUIZES};
	}

}
