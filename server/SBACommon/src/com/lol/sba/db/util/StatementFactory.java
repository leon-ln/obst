package com.lol.sba.db.util;

import java.io.Serializable;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.concurrent.ConcurrentHashMap;

import com.lol.sba.quiz.db.statement.PreStatement;

public class StatementFactory {

	public static ConcurrentHashMap<String, FunctionDescriptor> functions = new ConcurrentHashMap<String, FunctionDescriptor>();
	
	private enum Type
	{
		INTEGER,
		DOUBLE,
		FLOAT,
		STRING,
		BOOLEAN,
		LONG,
		DATE,
		TIMESTAMP,
		INTEGER_ARRAY,
		INT_ARRAY,
		DOUBLE_ARRAY,
		FLOAT_ARRAY,
		LONG_ARRAY,
		STRING_ARRAY;
	}
	
	protected static PreStatement buildStatement(String SQL, FunctionDescriptor functiondescriptor, Object [] params) throws SQLException
	{
		PreStatement pre = new PreStatement(SQL);
		
		int index = 0;
		
		for(Type t : functiondescriptor.typeindex)
		{
			switch (t) 
			{
			case INTEGER:
				pre.setInt(index+1, (Integer)params[index]);
				break;
			case STRING:
				pre.setString(index+1, (String)params[index]);
				break;
			case BOOLEAN:
				pre.setBoolean(index+1, (Boolean)params[index]);
				break;
			case TIMESTAMP:
				pre.setTimestamp(index+1, (Timestamp)params[index]);
				break;
			case DATE:
				pre.setDate(index+1, (Date)params[index]);
				break;
			case FLOAT:
				pre.setFloat(index+1, (Float)params[index]);
				break;
			case LONG:
				pre.setLong(index+1, (Long)params[index]);
				break;
			case DOUBLE:
				pre.setDouble(index+1, (Double)params[index]);
				break;
			case INT_ARRAY:
				pre.setArray(index+1, (int [])params[index]);
				break;
			case STRING_ARRAY:
				pre.setArray(index+1, (String [])params[index]);
				break;
			case DOUBLE_ARRAY:
				pre.setArray(index+1, (double [])params[index]);
				break;
			case FLOAT_ARRAY:
				pre.setArray(index+1, (float [])params[index]);
				break;
			case LONG_ARRAY:
				pre.setArray(index+1, (long [])params[index]);
				break;

			default:
				throw new RuntimeException("Reached default in ReadFactory statement setting: " + t.name());
			}
			
			index++;
		}
		
		return pre;
	}
	
	public static Update create(final String UPDATE, final Object ... params)
	{
		StringBuilder sb = new StringBuilder();
	
		for(Object param : params)
		{
			sb.append(param.getClass().getName());	
		}
		
		FunctionDescriptor func = functions.get(sb.toString());
		
		if(func == null)
		{
			// Making a new function descriptor
			func = new FunctionDescriptor(params);
			functions.putIfAbsent(sb.toString(), func);
			
			func = functions.get(sb.toString());
		}
		
		final FunctionDescriptor functiondescriptor = func;
		
		Update r = new Update(UPDATE,params) 
		{
			private static final long serialVersionUID = 1L;

				@Override
				protected PreparedStatement getStatement(Connection con) throws SQLException
				{
					PreStatement pre = buildStatement(UPDATE, functiondescriptor, params);

					return pre.getStatement(con);
				}
		};
		
		return r;	
	}
	
	public static <T> Read<T> create(final String SELECT, Class<T> cla, final Object ... params)
	{
		StringBuilder sb = new StringBuilder();
	
		for(Object param : params)
		{
			sb.append(param.getClass().getName());	
		}
		
		String funcKey = sb.toString();
		
		FunctionDescriptor func = functions.get(funcKey);
		
		if(func == null)
		{
			// Making a new function descriptor
			func = new FunctionDescriptor(params);
			functions.putIfAbsent(funcKey, func);
			
			func = functions.get(funcKey);
		}
		
		final FunctionDescriptor functiondescriptor = func;
		
		Read<T> r = new Read<T>(cla, SELECT, functiondescriptor, params);
		
		return r;	
	}
	
	
	static class FunctionDescriptor implements Serializable
	{
		private static final long serialVersionUID = 1L;
	
		public Type [] typeindex;
			
		public FunctionDescriptor(Object ... params)
		{
			typeindex = new Type [params.length];
			
			int index = 0;
			
			for(Object param : params)
			{
				if(param instanceof Integer)
				{
					typeindex[index] = Type.INTEGER;
				}
				else if(param instanceof String)
				{
					typeindex[index] = Type.STRING;
				}
				else if(param instanceof Boolean)
				{
					typeindex[index] = Type.BOOLEAN;
				}
				else if(param instanceof Timestamp)
				{
					typeindex[index] = Type.TIMESTAMP;
				}
				else if(param instanceof Long)
				{
					typeindex[index] = Type.LONG;
				}
				else if(param instanceof Date)
				{
					typeindex[index] = Type.DATE;
				}
				else if(param instanceof Float)
				{
					typeindex[index] = Type.FLOAT;
				}
				else if(param instanceof Double)
				{
					typeindex[index] = Type.DOUBLE;
				}
				else if(param instanceof String[])
				{
					typeindex[index] = Type.STRING_ARRAY;
				}
				else if(param instanceof int []) 
				{
					typeindex[index] = Type.INT_ARRAY;
				}
				else if(param instanceof double [])
				{
					typeindex[index] = Type.DOUBLE_ARRAY;
				}
				else if(param instanceof float [])
				{
					typeindex[index] = Type.FLOAT_ARRAY;
				}
				else if(param instanceof long [])
				{
					typeindex[index] = Type.LONG_ARRAY;
				}
				else
				{
					assert false;
					throw new RuntimeException("Type not supported by ReadFactory: " + param.getClass().getName());
				}
				
				index++;
			}
		}
	}
		
}
