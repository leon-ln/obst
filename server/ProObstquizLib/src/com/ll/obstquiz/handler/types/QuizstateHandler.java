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
				int version = ParseVal.resolveInt(re, VERSION);

				Gson gson = new Gson();

				Type arrayCcType = new TypeToken<ArrayList<Quizstate>>(){}.getType();
				ArrayList<Quizstate> quizstates = gson.fromJson(data,arrayCcType);

				CurrentUser cu = DeviceSession.instance.getSession((String)re.getAttribute(SESSION));
				
				for(Quizstate quizstate : quizstates)
				{
					if(cu.getUserguid().equals(quizstate.getUserguid()))
					{
						Quizstate.addQuizstates(cu.getUserguid(), quizstate,version);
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
		if(ACTION_PULLQUIZSTATES.equals(action))
		{
			try
			{
				long time = ParseVal.resolveLong(re, TIME);
				int version = ParseVal.resolveInt(re, VERSION);
				
				CurrentUser cu = DeviceSession.instance.getSession((String)re.getAttribute(SESSION));
				
				ArrayList<Quizstate> questions = Quizstate.getQuizstates(cu.getUserguid(), time, version);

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
