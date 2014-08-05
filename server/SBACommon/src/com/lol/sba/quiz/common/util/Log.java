package com.lol.sba.quiz.common.util;

public class Log {

	public static final Log log = new Log();
	
	public void exception(String msg, Exception e)
	{
		System.err.println("EXCEPTION: " + msg);
		e.printStackTrace();
	}
	
	public void error(String msg)
	{
		System.err.println("ERROR: " + msg);
	}
	
}
