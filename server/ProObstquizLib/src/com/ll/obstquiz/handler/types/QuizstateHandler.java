package com.ll.obstquiz.handler.types;

import java.io.IOException;
import java.io.PrintWriter;
import java.lang.reflect.Type;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.google.gson.Gson;
import com.google.gson.JsonSyntaxException;
import com.google.gson.reflect.TypeToken;
import com.ll.obsquiz.value.CurrentUser;
import com.ll.obsquiz.value.DeviceSession;
import com.ll.obsquiz.value.QuizAvailable;
import com.ll.obsquiz.value.Quizstate;
import com.ll.obstquiz.handler.Handler;
import com.ll.obstquiz.tools.ParseVal;
import com.ll.obstquiz.tools.ResultFlush;

public class QuizstateHandler implements Handler
{
	public static final String ACTION_PUSHQUIZSTATE = "pushquizstate";
	public static final String ACTION_PULLQUIZSTATES = "pullquizstate";

	@Override
	public boolean handle(String action, HttpServletRequest re,	HttpServletResponse resp) throws IOException, SQLException, ServletException 
	{
		if(ACTION_PUSHQUIZSTATE.equals(action))
		{
			try
			{
				String data = ParseVal.assertAndGet(re, DATA);

				Gson gson = new Gson();

				Type arrayCcType = new TypeToken<ArrayList<Quizstate>>(){}.getType();
				ArrayList<Quizstate> quizstates = gson.fromJson(data,arrayCcType);

				for(Quizstate quizstate : quizstates)
				{
					Quizstate.addQuizstates(quizstate);
				}
			}
			catch(JsonSyntaxException ex)
			{
				ex.printStackTrace();

				resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
			}
		}
		if(ACTION_PULLQUIZSTATES.equals(action))
		{
			try
			{
				long time = ParseVal.resolveLong(re, TIME);

				CurrentUser cu = DeviceSession.instance.getSession((String)re.getAttribute(SESSION));
				
				ArrayList<Quizstate> questions = Quizstate.getQuizstates(cu.getUserguid(), time);

				ResultFlush.data(resp, questions);

			}
			catch(JsonSyntaxException ex)
			{
				ex.printStackTrace();

				resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
			}
		}
		return true;
	}

	@Override
	public String[] actions() 
	{
	
		return new String[]{ACTION_PULLQUIZSTATES, ACTION_PUSHQUIZSTATE};
	}

}
