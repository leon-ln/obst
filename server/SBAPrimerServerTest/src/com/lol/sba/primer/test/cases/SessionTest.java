package com.lol.sba.primer.test.cases;

import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.sql.SQLException;
import java.util.HashSet;
import java.util.List;
import java.util.Properties;
import java.util.Set;

import javax.servlet.ServletException;

import org.junit.Test;

import com.lol.sba.primer.app.action.ActionSession;
import com.lol.sba.primer.app.action.DefaultParams;
import com.lol.sba.primer.app.db.value.SessionState;
import com.lol.sba.primer.test.DefaultData;
import com.lol.sba.primer.test.JsonEquals;
import com.lol.sba.primer.test.JsonEquals.JsonEqualsResult;
import com.lol.sba.primer.test.JsonTestCase;
import com.lol.sba.primer.test.Messages;

public class SessionTest extends JsonTestCase
{
	private static Set<String> IGNORE = null;
	
	static
	{
		IGNORE = new HashSet<>();
		
		IGNORE.add("devicesessionguid");
	}
	@Test
	public void pull() throws ServletException, IOException
	{
		String session = LoginTest.runLogin();
		
		Properties p = new Properties();
		p.put(DefaultParams.ACTION, ActionSession.ACTION_PULLSESSIONS);
		p.put(DefaultParams.SESSION,session);
		
		resp = doRequest(p);

		JsonEqualsResult res = JsonEquals.equals(resp, Messages.getString("sessionPull"));
				
		assertTrue(res);
	}
	
	@Test
	public void pullSessionCases()throws ServletException, IOException
	{
		String session = LoginTest.runLogin();
		
		Properties p = new Properties();
		p.put(DefaultParams.ACTION, ActionSession.ACTION_PULLSESSIONCASES);
		p.put(DefaultParams.SESSION,session);
		
		resp = doRequest(p);

		JsonEqualsResult res = JsonEquals.equals(resp, Messages.getString("sessionCasesPull"));
				
		assertTrue(res);
	}
	
	@Test
	public void pullSessionStatesExpectEmpty()throws ServletException, IOException
	{
		String session = LoginTest.runLogin();
		
		List<SessionState> sss = DefaultData.getSessionStates(session);
		
		Properties p = new Properties();
		p.put(DefaultParams.ACTION, ActionSession.ACTION_PUSHSESSIONSTATES);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.DATA, DefaultData.GSON.toJson(sss));
		
		resp = doRequest(p);
		
		p = new Properties();
		p.put(DefaultParams.ACTION, ActionSession.ACTION_PULLSESSIONSTATES);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.TIME, ""+DefaultData.getBeforeCenter());
		
		resp = doRequest(p);

		JsonEqualsResult res = JsonEquals.equals(IGNORE, resp, Messages.getString("sessionStatesPullExpectEmpty"));
				
		assertTrue(res);
	}
	
	@Test
	public void pullSessionStatesExpectFew() throws ServletException, IOException
	{
		String session = LoginTest.runLogin();
		
		List<SessionState> sss = DefaultData.getSessionStates(session);
		
		Properties p = new Properties();
		p.put(DefaultParams.ACTION, ActionSession.ACTION_PUSHSESSIONSTATES);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.DATA, DefaultData.GSON.toJson(sss));
		
		resp = doRequest(p);
		
		session = LoginTest.runLogin();
		
		p = new Properties();
		p.put(DefaultParams.ACTION, ActionSession.ACTION_PULLSESSIONSTATES);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.TIME, ""+DefaultData.getAtCenter());
		
		resp = doRequest(p);

		JsonEqualsResult res = JsonEquals.equals(IGNORE, resp, Messages.getString("sessionStatesPullExpectFew"));
				
		assertTrue(res);
	}
	
	@Test
	public void pullSessionStatesExpectAll() throws ServletException, IOException
	{
		String session = LoginTest.runLogin();
		
		List<SessionState> sss = DefaultData.getSessionStates(session);
		
		Properties p = new Properties();
		p.put(DefaultParams.ACTION, ActionSession.ACTION_PUSHSESSIONSTATES);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.DATA, DefaultData.GSON.toJson(sss));
		
		resp = doRequest(p);
		
		session = LoginTest.runLogin();
		
		p = new Properties();
		p.put(DefaultParams.ACTION, ActionSession.ACTION_PULLSESSIONSTATES);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.TIME, ""+(DefaultData.getBeforeCenter()-1000000000));
		
		resp = doRequest(p);

		JsonEqualsResult res = JsonEquals.equals(IGNORE, resp, Messages.getString("sessionStatesPullExpectAll"));
				
		assertTrue(res);
	}
	
	
	
	public static void main(String [] args) throws IllegalArgumentException, IllegalAccessException, InvocationTargetException, InstantiationException, ClassNotFoundException, IOException, SQLException
	{
		updateTests(new SessionTest());
	}
}
