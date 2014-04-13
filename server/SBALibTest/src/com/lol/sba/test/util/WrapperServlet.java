package com.lol.sba.test.util;

import java.io.IOException;
import java.util.Enumeration;

import javax.servlet.ServletConfig;
import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;

public class WrapperServlet extends HttpServlet
{
	private static final long serialVersionUID = 1234;
	
	private final HttpServlet service;
	
	public WrapperServlet(HttpServlet service)
	{
		this.service = service;
	}
	
	public void service(ServletRequest request, ServletResponse response) throws ServletException, IOException
	{
		WrapperRequest req = new WrapperRequest((HttpServletRequest)request);		
		
		service.service(req, response);

	}
	
	public void destroy()
	{
		service.destroy();
	}

	public boolean equals(Object obj)
	{
		return service.equals(obj);
	}

	public String getInitParameter(String name)
	{
		return service.getInitParameter(name);
	}

	@SuppressWarnings({ "unchecked", "rawtypes" })
	public Enumeration getInitParameterNames()
	{
		return service.getInitParameterNames();
	}

	public ServletConfig getServletConfig()
	{
		return service.getServletConfig();
	}

	public ServletContext getServletContext()
	{
		return service.getServletContext();
	}

	public String getServletInfo()
	{
		return service.getServletInfo();
	}

	public String getServletName()
	{
		return service.getServletName();
	}

	public int hashCode()
	{
		return service.hashCode();
	}

	public void init() throws ServletException
	{
		service.init();
	}

	public void init(ServletConfig config) throws ServletException
	{
		service.init(config);
	}

	public void log(String message, Throwable t)
	{
		service.log(message, t);
	}

	public void log(String msg)
	{
		service.log(msg);
	}

	public String toString()
	{
		return service.toString();
	}
}
