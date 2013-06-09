package com.ll.obstquiz.handler.types;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import com.ll.obsquiz.value.QuizStart;
import com.ll.obstquiz.handler.Handler;

public class QuizStartHandler implements Handler
{
	public static final String ACTION_PULLQUIZSTART = "pullquizstart";

	@Override
	public boolean handle(String action, HttpServletRequest re, HttpServletResponse resp) throws IOException, SQLException, ServletException 
	{
		if(ACTION_PULLQUIZSTART.equals(action))
		{
			QuizStart qs = QuizStart.getQuizStart();
	
			Gson gson = new Gson();
			String result = gson.toJson(qs);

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
		return new String[]{ACTION_PULLQUIZSTART};
	}

}
