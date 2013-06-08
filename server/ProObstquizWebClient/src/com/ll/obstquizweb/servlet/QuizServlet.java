package com.ll.obstquizweb.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import com.ll.obsquiz.value.Quiz;
import com.ll.obstquiz.handler.ActionHandler;

@WebServlet(name="ObstquizWeb", urlPatterns={"/quiz"})
public class QuizServlet extends HttpServlet
{
	

	public static final String ACTION = "action";

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp)throws ServletException, IOException 
	{
		String action = req.getParameter(ACTION);
		
		try
		{
			if(!ActionHandler.handle(action, req, resp))
			{
				resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
			}
		}
		catch(SQLException e)
		{
			throw new ServletException(e);
		}
	}

}
