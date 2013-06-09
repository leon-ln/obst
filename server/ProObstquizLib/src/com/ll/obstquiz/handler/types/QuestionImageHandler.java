package com.ll.obstquiz.handler.types;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import com.ll.obsquiz.value.QuestionImage;
import com.ll.obstquiz.handler.Handler;
import com.ll.obstquiz.tools.ParseVal;

public class QuestionImageHandler implements Handler
{

	public static final String ACTION_PULLQUESTIONIMAGES="pullquestionimages";
	public static final String ACTION_PULLQUESTIONIMAGEBYQUESTION="pullquestionimagesbyquestion";
	
	@Override
	public boolean handle(String action, HttpServletRequest re,	HttpServletResponse resp) throws IOException, SQLException, ServletException 
	{
		if(ACTION_PULLQUESTIONIMAGES.equals(action))
		{
			long time = ParseVal.resolveLong(re, TIME);
			
			ArrayList<QuestionImage> questionoptions = QuestionImage.getQuestionImages(time);

			Gson gson = new Gson();
			String result = gson.toJson(questionoptions);

			resp.setCharacterEncoding("UTF-8");
			resp.setContentType("application/json");

			PrintWriter pw = new PrintWriter(resp.getOutputStream());

			pw.print(result);
			pw.flush();
		}
		else if(ACTION_PULLQUESTIONIMAGEBYQUESTION.equals(action))
		{
			int questionid = ParseVal.resolveInt(re, QUESTIONID);

			ArrayList<QuestionImage> questionoptions = QuestionImage.getQuestionImagesByQuestion(questionid);

			Gson gson = new Gson();
			String result = gson.toJson(questionoptions);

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
	
		return new String []{ACTION_PULLQUESTIONIMAGES,ACTION_PULLQUESTIONIMAGEBYQUESTION};
	}

}
