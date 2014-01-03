package com.lol.sba.quiz.common.util;

import java.util.Map;
import java.util.Map.Entry;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import org.apache.commons.lang.time.FastDateFormat;

public class ParseVal 
{
	static final FastDateFormat formater = FastDateFormat.getInstance("yyyy-MM-dd HH:mm:ss");

	public static String longToDateString(long time)
	{
		return formater.format(time);
	}
	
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
	
	public static String getParamters(HttpServletRequest req)
	{
		Map<String,String[]> m = req.getParameterMap();
		
		StringBuilder sb = new StringBuilder();
		
		for(Entry<String,String[]> e : m.entrySet())
		{
			sb.append(e.getKey() + ": " + e.getValue() + "\n");
		}
		
		return sb.toString();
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
