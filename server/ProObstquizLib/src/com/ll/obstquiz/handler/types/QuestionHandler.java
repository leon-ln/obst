package com.ll.obstquiz.handler.types;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import com.ll.obsquiz.value.Question;
import com.ll.obstquiz.handler.Handler;
import com.ll.obstquiz.tools.ParseVal;

public class QuestionHandler implements Handler
{

	public static final String ACTION_PULLQUESTIONS="pullquestions";
	public static final String ACTION_PULLQUESTION="pullquestion";
	public static final String ACTION_PULLQUESTIONSBYQUIZ="pullquestionsbyquiz";

	
	@Override
	public boolean handle(String action, HttpServletRequest re,	HttpServletResponse resp) throws IOException, SQLException, ServletException 
	{
		if(ACTION_PULLQUESTIONS.equals(action))
		{
			long time = ParseVal.resolveLong(re, TIME);
			int version = ParseVal.resolveInt(re, VERSION);
			
			ArrayList<Question> questions = Question.getQuestions(time,version);

			Gson gson = new Gson();
			String result = gson.toJson(questions);

			resp.setCharacterEncoding("UTF-8");
			resp.setContentType("application/json");

			PrintWriter pw = new PrintWriter(resp.getOutputStream());

			pw.print(result);
			pw.flush();
		}
		else if(ACTION_PULLQUESTION.equals(action))
		{
			int quizid = ParseVal.resolveInt(re, QUIZID);
			int questionid = ParseVal.resolveInt(re, QUESTIONID);

			ArrayList<Question> questions = Question.getQuestion(quizid, questionid);

			Gson gson = new Gson();
			String result = gson.toJson(questions);

			resp.setCharacterEncoding("UTF-8");
			resp.setContentType("application/json");

			PrintWriter pw = new PrintWriter(resp.getOutputStream());

			pw.print(result);
			pw.flush();
		}
		else if(ACTION_PULLQUESTIONSBYQUIZ.equals(action))
		{
			int quizid = ParseVal.resolveInt(re, QUIZID);

			ArrayList<Question> questions = Question.getQuizQuestions(quizid);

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
	
		return new String [] {ACTION_PULLQUESTION, ACTION_PULLQUESTIONS, ACTION_PULLQUESTIONSBYQUIZ};
	}

}
