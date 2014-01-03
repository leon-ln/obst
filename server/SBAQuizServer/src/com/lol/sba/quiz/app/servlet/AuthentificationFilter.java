package com.lol.sba.quiz.app.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.google.gson.Gson;
import com.ll.obsquiz.value.CurrentUser;
import com.ll.obsquiz.value.DeviceSession;

public class AuthentificationFilter implements Filter
{

	@Override
	public void destroy() {
		// TODO Auto-generated method stub
		
	}

	@Override
	public void doFilter(ServletRequest arg0, ServletResponse arg1,FilterChain arg2) throws IOException, ServletException 
	{
		HttpServletRequest request = (HttpServletRequest)arg0;
		HttpServletResponse response = (HttpServletResponse)arg1;
		
		String action = request.getParameter(Constants.ACTION);
		String session = request.getParameter(Constants.SESSION);
		
		if(session == null && !Constants.ACTION_LOGIN.equals(action))
		{
			response.sendError(HttpServletResponse.SC_UNAUTHORIZED);
		}
		
		if(session!=null && Constants.ACTION_VALIDATESESSION.equals(action))
		{
			if(!DeviceSession.instance.isAuthenticated(session))
			{
				response.sendError(HttpServletResponse.SC_BAD_REQUEST);
			}
			else
			{
				arg1.setCharacterEncoding("UTF-8");
				arg1.setContentType("text/html");

				PrintWriter pw = new PrintWriter(arg1.getOutputStream());

				pw.print("ok");
				pw.flush();
			}
		}
		
//		System.err.println("Calling action: " + action);
		
		if(session == null)
		{
			HttpSession hses = request.getSession(false);
			if(hses!=null)
			{
				CurrentUser cu = (CurrentUser)hses.getAttribute("currentuser");
				if(cu != null)
				{
					session = cu.getSessionData().getSession();
				}
			}
		}
		
		request.setAttribute(Constants.SESSION, session);
		
		if(Constants.ACTION_LOGIN.equals(action))
		{
			String username = request.getParameter(Constants.USERNAME);
			String password = request.getParameter(Constants.PASSWORD);

			if(password != null)
			{
				CurrentUser currentuser = null;

				if(username != null)
				{
					try 
					{
						currentuser = DeviceSession.instance.authenticate(username, password);
					} 
					catch (SQLException e) 
					{
						e.printStackTrace();
						response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
						return;
					}	
				}

				if(currentuser != null)
				{
					HttpSession hses = request.getSession(true);
					hses.setAttribute("currentuser", currentuser);
					String forward = (String)hses.getAttribute("auth_forward");
					if(forward != null)
					{
						request.getRequestDispatcher(forward).forward(arg0, arg1);
					}
					else
					{
						Gson gson = new Gson();
						String result = gson.toJson(currentuser.getSessionData());

						arg1.setCharacterEncoding("UTF-8");
						arg1.setContentType("application/json");

						PrintWriter pw = new PrintWriter(arg1.getOutputStream());

						pw.print(result);
						pw.flush();
						return;
					}
				}
				else
				{
					HttpSession hses = request.getSession(true);
					String forward = (String)hses.getAttribute("noauth_forward");
					if(forward != null)
					{
						request.getRequestDispatcher(forward).forward(arg0, arg1);
					}
					else
					{
						response.sendError(HttpServletResponse.SC_UNAUTHORIZED);
					}
				}
			}
			else
			{
				response.sendError(HttpServletResponse.SC_BAD_REQUEST);
			}
		}
		
	}

	@Override
	public void init(FilterConfig arg0) throws ServletException {
		// TODO Auto-generated method stub
		
	}

}
