package com.ll.obstquiz.handler.types;

import java.io.IOException;
import java.lang.reflect.Type;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import com.google.gson.JsonSyntaxException;
import com.google.gson.reflect.TypeToken;
import com.ll.obsquiz.value.CurrentUser;
import com.ll.obsquiz.value.DeviceSession;
import com.ll.obsquiz.value.QuizAvailable;
import com.ll.obstquiz.handler.Handler;
import com.ll.obstquiz.tools.ParseVal;
import com.ll.obstquiz.tools.ResultFlush;

public class QuizAvailableHandler implements Handler
{

	public static final String ACTION_PUSHQUIZAVAILABLE = "pushquizavailable";
	public static final String ACTION_PULLQUIZAVAILABLES = "pullquizavailable";

	
	@Override
	public boolean handle(String action, HttpServletRequest re,	HttpServletResponse resp) throws IOException, SQLException, ServletException 
	{
		if(ACTION_PULLQUIZAVAILABLES.equals(action))
		{
			long time = ParseVal.resolveLong(re, TIME);

			CurrentUser cu = DeviceSession.instance.getSession((String)re.getAttribute(SESSION));
			
			ArrayList<QuizAvailable> questions = QuizAvailable.getQuizAvailables(cu.getUserguid(), time);

			ResultFlush.data(resp, questions);
		}
		else if(ACTION_PUSHQUIZAVAILABLE.equals(action))
		{
			try
			{
				String data = ParseVal.assertAndGet(re, DATA);

				Gson gson = new Gson();

				Type arrayCcType = new TypeToken<ArrayList<QuizAvailable>>(){}.getType();
				ArrayList<QuizAvailable> quizstates = gson.fromJson(data,arrayCcType);

				CurrentUser cu = DeviceSession.instance.getSession((String)re.getAttribute(SESSION));
				
				for(QuizAvailable quizstate : quizstates)
				{
					if(cu.getUserguid().equals(quizstate.getUserguid()))
					{
						QuizAvailable.addQuizAvailable(cu.getUserguid(), quizstate);
					}
					else
					{
						System.err.println("Tried to set data with userguid = " + quizstate.getUserguid() + " when userguid on session = " + cu.getUserguid());
						throw new IOException("Bad boy!");
					}
				}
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
	
		return new String [] {ACTION_PULLQUIZAVAILABLES, ACTION_PUSHQUIZAVAILABLE};
	}

}
