package com.lol.sba.db.util;

import java.io.Serializable;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.Arrays;

public abstract class Update implements Serializable
{
	private static final long serialVersionUID = 1L;
	
	/* Needed for logging if exception occurs */
	private final String sql;
	private final Object [] params;
	
	public Update(final String sql, final Object [] params) 
	{
		this.sql = sql;
		this.params = params;
	}
	
	public PreparedStatement get(Connection con) throws SQLException
	{
		return getStatement(con);
	}
	
	protected abstract PreparedStatement getStatement(Connection con) throws SQLException;

	
	@Override
	public String toString() 
	{
		StringBuilder builder = new StringBuilder();
		builder.append("Update [sql=");
		builder.append(sql);
		builder.append(", params=");
		builder.append(Arrays.toString(params));
		builder.append("]");
		return builder.toString();
	}
}
