package com.ll.obstquiz.tools;

import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

public class ParseVal {

	public static int resolveInt(HttpServletRequest req, String name) throws ServletException
	{
		String maxindex = req.getParameter(name);

		if(maxindex != null)
		{
			try
			{
				return Integer.parseInt(maxindex);
			}
			catch(NumberFormatException ex)
			{
				throw new ServletException("Parameter '" + name + "' must be of type Integer");
			}
		}

		return 0;
	}
	
	public static long resolveLong(HttpServletRequest req, String name) throws ServletException
	{
		String maxindex = req.getParameter(name);

		if(maxindex != null)
		{
			try
			{
				return Long.parseLong(maxindex);
			}
			catch(NumberFormatException ex)
			{
				throw new ServletException("Parameter '" + name + "' must be of type Integer");
			}
		}

		return 0;
	}
	
	public static String assertAndGet(HttpServletRequest req, String name) throws ServletException
	{
		String val = req.getParameter(name);
		
		if(val==null)
		{
			throw new ServletException("Missing parameter '" + name + "'");
		}
		
		return val;
	}
	
}
