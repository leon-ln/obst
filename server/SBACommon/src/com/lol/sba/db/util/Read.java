package com.lol.sba.db.util;

import java.io.Serializable;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.Arrays;

import com.lol.sba.db.util.StatementFactory.FunctionDescriptor;
import com.lol.sba.quiz.db.statement.PreStatement;

public class Read <T> implements Serializable
{
	private static final long serialVersionUID = 1L;
	
	private Class<T> returnClass;
	
	private String SQL;
	
	private FunctionDescriptor fd;
	
	private Object [] params;
	
	public Read(Class<T> cla, String SQL, FunctionDescriptor fd, Object ... params)
	{
		this.returnClass = cla;
		this.SQL = SQL;
		this.fd = fd;
		this.params = params;
	}
	
	public String getSQL()
	{
		return this.SQL;
	}
	
	public void setSQL(String SQL)
	{
		this.SQL = SQL;
	}
	
	public PreparedStatement get(Connection con) throws SQLException
	{
		PreStatement pre = StatementFactory.buildStatement(SQL, fd, params);
		
//		System.err.println(pre);
		
		return pre.getStatement(con);
	}
	
	public Object[] getParams()
	{
		return this.params;
	}
	
//	protected abstract PreparedStatement getStatement(Connection con) throws SQLException;

	public Class<T> getCreateClass()
	{
		return returnClass;
	}

	@Override
	public String toString()
	{
		StringBuilder builder = new StringBuilder();
		builder.append("Read [returnClass=");
		builder.append(returnClass);
		builder.append(", SQL=");
		builder.append(SQL);
		builder.append(", fd=");
		builder.append(fd);
		builder.append(", params=");
		builder.append(Arrays.toString(params));
		builder.append("]");
		return builder.toString();
	}
	
	
}
