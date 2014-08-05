package com.lol.sba.primer.app.action;

import java.io.IOException;
import java.io.PrintWriter;
import java.lang.reflect.Type;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import com.google.gson.JsonSyntaxException;
import com.google.gson.reflect.TypeToken;
import com.lol.sba.db.util.DatabaseReader;
import com.lol.sba.db.util.DatabaseWriter;
import com.lol.sba.primer.app.db.value.ObstrepSession;
import com.lol.sba.primer.app.db.value.Session;
import com.lol.sba.primer.app.db.value.SessionCase;
import com.lol.sba.primer.app.db.value.SessionState;
import com.lol.sba.primer.app.misc.DeviceSession;

public class ActionSession {
	
	public static final String ACTION_PULLSESSIONCASES = "pullsessioncases";				//done
	public static final String ACTION_PUSHSESSIONSTATES = "pushsessionstates";				//done
	public static final String ACTION_PULLSESSIONSTATES = "pullsessionstates";
	public static final String ACTION_PULLSESSIONS = "pullsessions";

	public static boolean handleAction(DefaultParams p, HttpServletResponse arg1) throws  SQLException, IOException
	{
		boolean handled = false;
		
		if(ACTION_PULLSESSIONS.equals(p.getAction()))
		{
//			ArrayList<Session> sessions = Session.getSessions();

			ArrayList<Session> sessions = DatabaseReader.readMulti(Session.getReadAll()); 
			
			Gson gson = new Gson();
			String result = gson.toJson(sessions);

			arg1.setCharacterEncoding("UTF-8");
			arg1.setContentType("application/json");

			PrintWriter pw = new PrintWriter(arg1.getOutputStream());

			pw.print(result);
			pw.flush();	
			
			handled = true;
		}
		if(ACTION_PUSHSESSIONSTATES.equals(p.getAction()))
		{
			try
			{
				Gson gson = new Gson();

				Type arrayCcType = new TypeToken<ArrayList<SessionState>>(){}.getType();
				ArrayList<SessionState> sss = gson.fromJson(p.getData(),arrayCcType);

				for(SessionState ss : sss)
				{
//					SessionState.addSessionState(ss, p.getSession());
					ss.setDevicesessionguid(p.getSession());
				}
				
				DatabaseWriter.save(sss);
			}
			catch(JsonSyntaxException ex)
			{
				ex.printStackTrace();

				arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
			}
			
			handled = true;
		}
		else if(ACTION_PULLSESSIONSTATES.equals(p.getAction()))
		{
			ObstrepSession os = DeviceSession.instance.getSession(p.getSession());
			
			int operatorid = os.getRefId();
			
//			ArrayList<SessionState> cases = SessionState.getSessionStates(operatorid, p.getSession(), p.getTime());
			ArrayList<SessionState> cases = DatabaseReader.readMulti(SessionState.getByOperatorExcludeDeviceThenAfter(operatorid, p.getSession(), p.getTime())); 
					
			Gson gson = new Gson();
			String result = gson.toJson(cases);

			arg1.setCharacterEncoding("UTF-8");
			arg1.setContentType("application/json");

			PrintWriter pw = new PrintWriter(arg1.getOutputStream());

			pw.print(result);
			pw.flush();	
			
			handled = true;
		}
		else if(ACTION_PULLSESSIONCASES.equals(p.getAction()))
		{
//			ArrayList<SessionCase> cases = SessionCase.getSessionCases();
			ArrayList<SessionCase> cases = DatabaseReader.readMulti(SessionCase.getReadAll());

			Gson gson = new Gson();
			String result = gson.toJson(cases);

			arg1.setCharacterEncoding("UTF-8");
			arg1.setContentType("application/json");

			PrintWriter pw = new PrintWriter(arg1.getOutputStream());

			pw.print(result);
			pw.flush();	
			
			handled = true;
		}
		
		return handled;
	}
}
