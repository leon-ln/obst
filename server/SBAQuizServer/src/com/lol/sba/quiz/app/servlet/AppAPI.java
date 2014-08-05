package com.lol.sba.quiz.app.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.google.gson.Gson;
import com.ll.obsquiz.value.CurrentUser;
import com.ll.obsquiz.value.DeviceSession;
import com.ll.obstquiz.handler.ActionHandler;

@WebServlet(name="obsquiz", urlPatterns={"/obstquiz.ap"}, loadOnStartup=1)
public class AppAPI extends HttpServlet
{
	static
	{
		try 
		{
			Class.forName ("com.mysql.jdbc.Driver").newInstance ();
		} 
		catch (InstantiationException e) 
		{
			e.printStackTrace();
		} 
		catch (IllegalAccessException e) 
		{
			e.printStackTrace();
		} 
		catch (ClassNotFoundException e) 
		{
			e.printStackTrace();
		}
	}



	
	@Override
	protected void service(HttpServletRequest arg0, HttpServletResponse arg1) throws ServletException, IOException 
	{

		String action = arg0.getParameter(Constants.ACTION);
		String session = arg0.getParameter(Constants.SESSION);
		
//		System.err.println("Calling action: " + action);
		
		if(session == null)
		{
			HttpSession hses = arg0.getSession(false);
			if(hses!=null)
			{
				CurrentUser cu = (CurrentUser)hses.getAttribute("currentuser");
				if(cu != null)
				{
					session = cu.getSessionData().getSession();
				}
			}
		}
		
		arg0.setAttribute(Constants.SESSION, session);
		
		try
		{
			if(Constants.ACTION_LOGIN.equals(action))
			{
				String username = arg0.getParameter(Constants.USERNAME);
				String password = arg0.getParameter(Constants.PASSWORD);

				if(password != null)
				{
					CurrentUser currentuser = null;

					if(username != null)
					{
						currentuser = DeviceSession.instance.authenticate(username, password);	
					}

					if(currentuser != null)
					{
						HttpSession hses = arg0.getSession(true);
						hses.setAttribute("currentuser", currentuser);
						String forward = (String)hses.getAttribute("auth_forward");
						if(forward != null)
						{
							arg0.getRequestDispatcher(forward).forward(arg0, arg1);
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
						}
					}
					else
					{
						HttpSession hses = arg0.getSession(true);
						String forward = (String)hses.getAttribute("noauth_forward");
						if(forward != null)
						{
							arg0.getRequestDispatcher(forward).forward(arg0, arg1);
						}
						else
						{
							arg1.sendError(HttpServletResponse.SC_UNAUTHORIZED);
						}
					}
				}
				else
				{
					arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
				}
			}
			else if(session!=null && Constants.ACTION_VALIDATESESSION.equals(action))
			{
				if(!DeviceSession.instance.isAuthenticated(session))
				{
					arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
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
			else if(session!=null && DeviceSession.instance.isAuthenticated(session))
			{
				
				if(!ActionHandler.handle(action, arg0, arg1))
				{
					arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
				}
			}
			else
			{
				arg1.sendError(HttpServletResponse.SC_UNAUTHORIZED);
			}
		}
		catch(SQLException ex)
		{
			ex.printStackTrace();
			arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
		}

	}

}
