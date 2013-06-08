package com.ll.obstquiz.handler;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public interface Handler {
	
	public static final String VERSION = "version";
	public static final String DATA = "data";
	public static final String MAXINDEX = "maxindex";
	public static final String QUESTIONID ="questionid";
	public static final String QUIZID = "quizid";
	public static final String TIME = "time";
	
	public static final String SESSION = "session";
	public static final String USERNAME = "username";
	public static final String PASSWORD = "password";
	public static final String USERGUID = "userguid";

	public boolean handle(String action, HttpServletRequest re, HttpServletResponse resp) throws IOException, SQLException, ServletException;
	
	public String [] actions();
}
