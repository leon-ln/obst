package com.lol.sba.test.util;

import java.util.HashSet;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpSession;

public abstract class ServiceAdapterBase
{
	private HashSet<HttpSession> sessions = new HashSet<HttpSession>();
	
	protected ServiceAdapterBase(HttpServlet service)
	{
//		Config.setCustomUserDatabaseName("KikoraUserStatic");
//		Config.setCustomContentDatabaseName("KikoraContentStatic");
//		Config.setDatabaseUser("frontend");
//		Config.setDatabasePassword("frontend_test");
//			
//		Config.setMigrate(true);
//		Config.setCustomDatabaseConnection("jdbc:mysql://localhost:3306/");
				
		currentServlet = new WrapperServlet(service);
		
//		SQLBuilder.instance.init();
	}

	private HttpServlet currentServlet = null;

	public HttpServlet getServlet()
	{
		return currentServlet;
	}
	
//	public HttpSession login(String username, String password)
//	{
//		HttpSession session = TestLogin.login(username, password);
//		
//		assert(session != null);
//		
//		sessions.add(session);
//		
//		return session;
//	}
	
	public void resetAll()
	{
		/*
		 * Make sure no sessions are reused
		 */
		for(HttpSession session : sessions)
		{
			session.invalidate();
		}
	}
}
