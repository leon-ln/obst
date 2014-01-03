package com.lol.sba.primer.app.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.lol.sba.primer.app.action.DefaultParams;

@WebServlet(name="primer", urlPatterns={"/obstrep.ap", "/primer.ap"})
public class PrimerServlet 
{
	public static final String ACTION_LOGIN = "login";

	public static final String ACTIOI_PULLBLACKLIST = "pullblackl";	
	
	public static final String ACTION_VALIDATESESSION = "validatesession";

	protected void service(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException 
	{
		try
		{
			DefaultParams p = new DefaultParams(req);
			
			if(ACTION_LOGIN.equals(p.getAction()))
			{
				
			}
		}
		catch(Exception ex)
		{
			ex.printStackTrace();
			res.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
		}
	}
}
