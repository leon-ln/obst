package com.lol.sba.test.util;

import java.util.Enumeration;
import java.util.HashMap;
import java.util.Random;

import javax.servlet.ServletContext;
import javax.servlet.http.HttpSession;
import javax.servlet.http.HttpSessionContext;

public class HttpTestSession implements HttpSession
{
	private static Random rand = new Random();
	
	private String id = "";
	
	private HashMap<String, Object> attributes = new HashMap<String, Object>();
	
	public HttpTestSession()
	{
		id =  "test" + rand.nextLong();
	}
	
	@Override
	public Object getAttribute(String arg0) 
	{
		return attributes.get(arg0);
	}

	@Override
	public Enumeration<String> getAttributeNames() 
	{
		return null;

	}

	@Override
	public long getCreationTime() 
	{

		return 0;
	}

	@Override
	public String getId() {
		
		return id;
	}

	@Override
	public long getLastAccessedTime() {
		// TODO Auto-generated method stub
		return 0;
	}

	@Override
	public int getMaxInactiveInterval() {
		// TODO Auto-generated method stub
		return 0;
	}

	@Override
	public ServletContext getServletContext() {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public HttpSessionContext getSessionContext() {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public Object getValue(String arg0) {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public String[] getValueNames() {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public void invalidate() {
		// TODO Auto-generated method stub
		
	}

	@Override
	public boolean isNew() {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public void putValue(String arg0, Object arg1) {
		// TODO Auto-generated method stub
		
	}

	@Override
	public void removeAttribute(String arg0) 
	{
		this.attributes.remove(arg0);
	}

	@Override
	public void removeValue(String arg0) {
		// TODO Auto-generated method stub
		
	}

	@Override
	public void setAttribute(String arg0, Object arg1) 
	{
		this.attributes.put(arg0, arg1);
		
	}

	@Override
	public void setMaxInactiveInterval(int arg0) {
		// TODO Auto-generated method stub
		
	}

	
	@Override
	public String toString()
	{
		return this.id;
	}
}
