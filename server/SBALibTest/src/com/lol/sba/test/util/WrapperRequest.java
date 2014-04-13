package com.lol.sba.test.util;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.security.Principal;
import java.util.Collection;
import java.util.Enumeration;
import java.util.Locale;
import java.util.Map;

import javax.servlet.AsyncContext;
import javax.servlet.DispatcherType;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.ServletInputStream;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

public class WrapperRequest implements HttpServletRequest
{
	private HttpServletRequest request;

	public WrapperRequest(HttpServletRequest request)
	{
		this.request = request;
	}
	
	public String getServerName()
	{
		return "desk.2ldev.com";
	}

	public boolean authenticate(HttpServletResponse arg0) throws IOException, ServletException
	{
		return request.authenticate(arg0);
	}

	public AsyncContext getAsyncContext()
	{
		return request.getAsyncContext();
	}

	public Object getAttribute(String arg0)
	{
		return request.getAttribute(arg0);
	}

	public Enumeration<String> getAttributeNames()
	{
		return request.getAttributeNames();
	}

	public String getAuthType()
	{
		return request.getAuthType();
	}

	public String getCharacterEncoding()
	{
		return request.getCharacterEncoding();
	}

	public int getContentLength()
	{
		return request.getContentLength();
	}

	public String getContentType()
	{
		return request.getContentType();
	}

	public String getContextPath()
	{
		return request.getContextPath();
	}

	public Cookie[] getCookies()
	{
		return request.getCookies();
	}

	public long getDateHeader(String arg0)
	{
		return request.getDateHeader(arg0);
	}

	public DispatcherType getDispatcherType()
	{
		return request.getDispatcherType();
	}

	public String getHeader(String arg0)
	{
		return request.getHeader(arg0);
	}

	public Enumeration<String> getHeaderNames()
	{
		return request.getHeaderNames();
	}

	public Enumeration<String> getHeaders(String arg0)
	{
		return request.getHeaders(arg0);
	}

	public ServletInputStream getInputStream() throws IOException
	{
		return request.getInputStream();
	}

	public int getIntHeader(String arg0)
	{
		return request.getIntHeader(arg0);
	}

	public String getLocalAddr()
	{
		return request.getLocalAddr();
	}

	public String getLocalName()
	{
		return request.getLocalName();
	}

	public int getLocalPort()
	{
		return request.getLocalPort();
	}

	public Locale getLocale()
	{
		return request.getLocale();
	}

	public Enumeration<Locale> getLocales()
	{
		return request.getLocales();
	}

	public String getMethod()
	{
		return request.getMethod();
	}

	public String getParameter(String arg0)
	{
		return request.getParameter(arg0);
	}

	public Map<String, String[]> getParameterMap()
	{
		return request.getParameterMap();
	}

	public Enumeration<String> getParameterNames()
	{
		return request.getParameterNames();
	}

	public String[] getParameterValues(String arg0)
	{
		return request.getParameterValues(arg0);
	}

	public Part getPart(String arg0) throws IOException, IllegalStateException, ServletException
	{
		return request.getPart(arg0);
	}

	public Collection<Part> getParts() throws IOException, IllegalStateException, ServletException
	{
		return request.getParts();
	}

	public String getPathInfo()
	{
		return request.getPathInfo();
	}

	public String getPathTranslated()
	{
		return request.getPathTranslated();
	}

	public String getProtocol()
	{
		return request.getProtocol();
	}

	public String getQueryString()
	{
		return request.getQueryString();
	}

	public BufferedReader getReader() throws IOException
	{
		return request.getReader();
	}

	@SuppressWarnings("deprecation")
	public String getRealPath(String arg0)
	{
		return request.getRealPath(arg0);
	}

	public String getRemoteAddr()
	{
		return request.getRemoteAddr();
	}

	public String getRemoteHost()
	{
		return request.getRemoteHost();
	}

	public int getRemotePort()
	{
		return request.getRemotePort();
	}

	public String getRemoteUser()
	{
		return request.getRemoteUser();
	}

	public RequestDispatcher getRequestDispatcher(String arg0)
	{
		return request.getRequestDispatcher(arg0);
	}

	public String getRequestURI()
	{
		return request.getRequestURI();
	}

	public StringBuffer getRequestURL()
	{
		return request.getRequestURL();
	}

	public String getRequestedSessionId()
	{
		return request.getRequestedSessionId();
	}

	public String getScheme()
	{
		return request.getScheme();
	}

	public int getServerPort()
	{
		return request.getServerPort();
	}

	public ServletContext getServletContext()
	{
		return request.getServletContext();
	}

	public String getServletPath()
	{
		return request.getServletPath();
	}

	public HttpSession getSession()
	{
		return request.getSession();
	}

	public HttpSession getSession(boolean arg0)
	{
		return request.getSession(arg0);
	}

	public Principal getUserPrincipal()
	{
		return request.getUserPrincipal();
	}

	public boolean isAsyncStarted()
	{
		return request.isAsyncStarted();
	}

	public boolean isAsyncSupported()
	{
		return request.isAsyncSupported();
	}

	public boolean isRequestedSessionIdFromCookie()
	{
		return request.isRequestedSessionIdFromCookie();
	}

	public boolean isRequestedSessionIdFromURL()
	{
		return request.isRequestedSessionIdFromURL();
	}

	@SuppressWarnings("deprecation")
	public boolean isRequestedSessionIdFromUrl()
	{
		return request.isRequestedSessionIdFromUrl();
	}

	public boolean isRequestedSessionIdValid()
	{
		return request.isRequestedSessionIdValid();
	}

	public boolean isSecure()
	{
		return request.isSecure();
	}

	public boolean isUserInRole(String arg0)
	{
		return request.isUserInRole(arg0);
	}

	public void login(String arg0, String arg1) throws ServletException
	{
		request.login(arg0, arg1);
	}

	public void logout() throws ServletException
	{
		request.logout();
	}

	public void removeAttribute(String arg0)
	{
		request.removeAttribute(arg0);
	}

	public void setAttribute(String arg0, Object arg1)
	{
		request.setAttribute(arg0, arg1);
	}

	public void setCharacterEncoding(String arg0) throws UnsupportedEncodingException
	{
		request.setCharacterEncoding(arg0);
	}

	public AsyncContext startAsync()
	{
		return request.startAsync();
	}

	public AsyncContext startAsync(ServletRequest arg0, ServletResponse arg1)
	{
		return request.startAsync(arg0, arg1);
	}
	
	
}
