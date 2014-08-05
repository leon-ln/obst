package com.lol.sba.quiz.db.statement;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;

public class PreStatement
{
	public static final char RT = '?';
	
	ArrayList<String> templateStrings;
	private String [] parameterStrings;
	private KikoraSqlType [] parameterValues;
	
	public PreStatement(String sql)
	{
		templateStrings = new ArrayList<String>();
		int lastParmEnd = 0;
		boolean inQuotes = false;
		
		for (int i = 0; i < sql.length(); ++i) 
		{
		    int c = sql.charAt(i);
			    
		    if (c == '\'') {
		    	inQuotes = !inQuotes;
		    }
		    
		    if (c == RT && !inQuotes)
			{
			    templateStrings.add(sql.substring (lastParmEnd, i));
			    lastParmEnd = i + 1;
			}
		}
		
		templateStrings.add(sql.substring (lastParmEnd, sql.length()));
		
		parameterStrings = new String[templateStrings.size() - 1];
		parameterValues = new KikoraSqlType[templateStrings.size() - 1];
	}
	
	private void appendArrayTemplate(int index, int len) throws SQLException
	{
		if(index < 1 || index > parameterStrings.length)
		{
			throw new SQLException("Parameter index out of range (" + index + " > " + parameterStrings.length + ").");
		}
		
		if(len < 1)
		{
			throw new SQLException("Array lenght is less than 1.");
		}
		
		StringBuilder sb = new StringBuilder();
		
		sb.append("(");
		
		if(len == 0)
		{
			sb.append("null");
		}
		else
		{
			char sep = ' ';
			
			for(int i = 0; i < len; i++)
			{
				sb.append(sep);
				sb.append("?");
				
				sep = ',';
			}
		}
		
		sb.append(")");

		parameterStrings[index-1] = sb.toString();
	}
	
	public void setArray(int index, int [] array) throws SQLException
	{
		if(array == null)
		{
			throw new NullPointerException("Array null in setArray()");
		}
		
		appendArrayTemplate(index, array.length);
		
		parameterValues[index-1] =  new KikoraSqlIntArray(array);
	}
	
	public void setArray(int index, String [] array) throws SQLException
	{
		if(array == null)
		{
			throw new NullPointerException("Array null in setArray()");
		}
		
		appendArrayTemplate(index, array.length);
		
		parameterValues[index-1] =  new KikoraSqlStringArray(array);
	}
	
	public void setArray(int index, double [] array) throws SQLException
	{
		if(array == null)
		{
			throw new NullPointerException("Array null in setArray()");
		}
		
		appendArrayTemplate(index, array.length);
		
		parameterValues[index-1] =  new KikoraSqlDoubleArray(array);
	}
	
	public void setArray(int index, float [] array) throws SQLException
	{
		if(array == null)
		{
			throw new NullPointerException("Array null in setArray()");
		}
		
		appendArrayTemplate(index, array.length);
		
		parameterValues[index-1] =  new KikoraSqlFloatArray(array);
	}
	
	public void setArray(int index, long [] array) throws SQLException
	{
		if(array == null)
		{
			throw new NullPointerException("Array null in setArray()");
		}
		
		appendArrayTemplate(index, array.length);
		
		parameterValues[index-1] =  new KikoraSqlLongArray(array);
	}
	
	
	
	public void setInt(int index, int value) throws SQLException
	{
		if(index < 1 || index > parameterStrings.length)
		{
			throw new SQLException("Parameter index out of range (" + index + " > " + parameterStrings.length + ").");
		}
		
		parameterStrings[index-1] = "?";
		parameterValues[index-1] =  new KikoraSqlInt(value);
	}
	
	public void setBoolean(int index, boolean value) throws SQLException
	{
		if(index < 1 || index > parameterStrings.length)
		{
			throw new SQLException("Parameter index out of range (" + index + " > " + parameterStrings.length + ").");
		}
		
		parameterStrings[index-1] = "?";
		parameterValues[index-1] =  new KikoraSqlBoolean(value);
	}
	
	public void setDate(int index, Date value) throws SQLException
	{
		if(index < 1 || index > parameterStrings.length)
		{
			throw new SQLException("Parameter index out of range (" + index + " > " + parameterStrings.length + ").");
		}
		
		parameterStrings[index-1] = "?";
		parameterValues[index-1] =  new KikoraSqlDate(value);
	}
	
	public void setDouble(int index, double value) throws SQLException
	{
		if(index < 1 || index > parameterStrings.length)
		{
			throw new SQLException("Parameter index out of range (" + index + " > " + parameterStrings.length + ").");
		}
		
		parameterStrings[index-1] = "?";
		parameterValues[index-1] =  new KikoraSqlDouble(value);
	}
	
	public void setFloat(int index, float value) throws SQLException
	{
		if(index < 1 || index > parameterStrings.length)
		{
			throw new SQLException("Parameter index out of range (" + index + " > " + parameterStrings.length + ").");
		}
		
		parameterStrings[index-1] = "?";
		parameterValues[index-1] =  new KikoraSqlFloat(value);
	}
	
	public void setLong(int index, long value) throws SQLException
	{
		if(index < 1 || index > parameterStrings.length)
		{
			throw new SQLException("Parameter index out of range (" + index + " > " + parameterStrings.length + ").");
		}
		
		parameterStrings[index-1] = "?";
		parameterValues[index-1] =  new KikoraSqlLong(value);
	}
	
	public void setTimestamp(int index, Timestamp value) throws SQLException
	{
		if(index < 1 || index > parameterStrings.length)
		{
			throw new SQLException("Parameter index out of range (" + index + " > " + parameterStrings.length + ").");
		}
		
		parameterStrings[index-1] = "?";
		parameterValues[index-1] =  new KikoraSqlTimestamp(value);
	}
	
	public void setString(int index, String value) throws SQLException
	{
		if(index < 1 || index > parameterStrings.length)
		{
			throw new SQLException("Parameter index out of range (" + index + " > " + parameterStrings.length + ").");
		}
		
		parameterStrings[index-1] = "?";
		parameterValues[index-1] =  new KikoraSqlString(value);
	}
	
	private String getSql() throws SQLException
	{
		StringBuilder sb = new StringBuilder();
		
		for(int i = 0; i < parameterStrings.length; i++)
		{
			if(parameterStrings[i] == null)
			{
				throw new SQLException("No value specified for parameter " + (i + 1));
			}
			
			sb.append(templateStrings.get(i));
			sb.append(parameterStrings[i]);
		}
		
		sb.append(templateStrings.get(templateStrings.size() -1));
		
		return sb.toString();
	}
	
	public PreparedStatement getStatement(Connection con) throws SQLException
	{
		PreparedStatement stm = con.prepareStatement(this.getSql());
		
		int offset = 1;
		
		for(KikoraSqlType type : parameterValues)
		{
			offset = type.set(stm, offset);
		}
		
		return stm;
	}
	
	
	
	@Override
	public String toString()
	{
		try
		{
			return "PreStatment SQL: " + getSql();
		}
		catch(SQLException ex)
		{
			ex.printStackTrace();
		}
		
		return "null";
	}

}
