package com.lol.sba.primer.app.action;

import java.io.UnsupportedEncodingException;
import java.sql.SQLException;

import javax.servlet.http.HttpServletRequest;

public class DefaultParams {

	public static final String USERNAME = "username";
	public static final String PASSWORD = "password";
	public static final String HOSPITALID = "hospitalid";
	public static final String TIME = "time";
	public static final String DATA = "data";
	public static final String SESSION = "session";
	public static final String ACTION = "action";
	
	private String username;
	private String password;
	private int hospitalid;
	private long time;
	private String data;
	private String session;
	private String action;
	
	public DefaultParams(HttpServletRequest req) throws SQLException, UnsupportedEncodingException
	{
		this.username = req.getParameter(USERNAME);
		this.password = req.getParameter(PASSWORD);
		if(req.getParameter(HOSPITALID)!=null)
		{
			try
			{
				this.hospitalid = Integer.parseInt(req.getParameter(HOSPITALID));
			}
			catch(NumberFormatException ex)
			{
				throw new SQLException(ex);
			}
		}
		if(req.getParameter(TIME)!=null)
		{
			try
			{
				this.time = Long.parseLong(req.getParameter(TIME));
			}
			catch(NumberFormatException ex)
			{
				throw new SQLException(ex);
			}
		}
		this.data = req.getParameter(DATA);
		if(this.data!=null)
		{
				/*
				 * Tomcat belives it is ISO 8859-1 even though it is UTF8,
				 * so correcting it back to UTF8
				 */
				this.data = new String(data.getBytes("ISO-8859-1"), "UTF-8");	
		}
		this.session = req.getParameter(SESSION);
		this.action = req.getParameter(ACTION);
	}

	public String getUsername() {
		return username;
	}

	public String getPassword() {
		return password;
	}

	public int getHospitalid() {
		return hospitalid;
	}

	public long getTime() {
		return time;
	}

	public String getData() {
		return data;
	}

	public String getSession() {
		return session;
	}

	public String getAction() {
		return action;
	}

	@Override
	public String toString() {
		return "DefaultParams [username=" + username + ", password=" + password
				+ ", hospitalid=" + hospitalid + ", time=" + time + ", data="
				+ data + ", session=" + session + ", action=" + action + "]";
	}
	
	
	
}
