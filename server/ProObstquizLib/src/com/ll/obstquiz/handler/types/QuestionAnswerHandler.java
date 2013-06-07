package com.ll.obstquiz.handler.types;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import com.ll.obsquiz.value.QuestionAnswer;
import com.ll.obstquiz.handler.Handler;
import com.ll.obstquiz.tools.ParseVal;

public class QuestionAnswerHandler implements Handler
{

	public static final String ACTION_PULLQUESTIONANSWERS="pullquestionanswers";
	public static final String ACTION_PULLQUESTIONANSWERSBYQUESTION="pullquestionanswersbyquestion";
	
	@Override
	public boolean handle(String action, HttpServletRequest re,	HttpServletResponse resp) throws IOException, SQLException, ServletException 
	{
		if(ACTION_PULLQUESTIONANSWERS.equals(action))
		{
			long time = ParseVal.resolveLong(re, TIME);

			ArrayList<QuestionAnswer> questionanswers = QuestionAnswer.getQuestionAnswers(time);

			Gson gson = new Gson();
			String result = gson.toJson(questionanswers);

			resp.setCharacterEncoding("UTF-8");
			resp.setContentType("application/json");

			PrintWriter pw = new PrintWriter(resp.getOutputStream());

			pw.print(result);
			pw.flush();
		}
		else if(ACTION_PULLQUESTIONANSWERSBYQUESTION.equals(action))
		{
			int questionid = ParseVal.resolveInt(re, QUESTIONID);

			ArrayList<QuestionAnswer> questionanswers = QuestionAnswer.getQuestionAnswersByQuestion(questionid);

			Gson gson = new Gson();
			String result = gson.toJson(questionanswers);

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
	
		return new String[]{ACTION_PULLQUESTIONANSWERS,ACTION_PULLQUESTIONANSWERSBYQUESTION};
	}

}
