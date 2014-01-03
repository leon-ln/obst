package com.lol.sba.db.util;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Collection;

import com.lol.sba.db.util.value.Value;
import com.lol.sba.db.util.value.ValueKey;
import com.lol.sba.db.util.value.ValueUniqueKey;
import com.lol.sba.quiz.common.flyway.DatabaseAsserter;
import com.lol.sba.quiz.common.util.Log;

public class DatabaseWriter
{
	static
	{
		DatabaseAsserter.execute();
	}
	
	@SuppressWarnings("unchecked")
	private static <T extends Value<T>> T saveKey(ValueKey<T> t) throws SQLException
	{
		Connection con = null;

		try
		{
			con = SbaDbUtil.getConnection();

			PreparedStatement stm = null;

			if(t.getId()>0)
			{
				stm = t.createUpdate(con);
			}
			else
			{
				stm = t.createInsert(con);
			}

			stm.executeUpdate();

			if(t.getId() < 1)
			{
				ResultSet rs = stm.getGeneratedKeys();
	
				if(rs.next())
				{
					t.setId(rs.getInt(1));
	
					rs.close();
				}
				else if(t instanceof ValueUniqueKey)
				{
					stm.close();
					con.close();
					con = null;
					
					ValueUniqueKey<T> vu = (ValueUniqueKey<T>)t;
					T newvu = DatabaseReader.readSingle(vu.getLoadByUnique());
					
					vu.merge(newvu);
				}
				else {
					
					Log.log.error("No key returned when inserting " + t.getClass().getName());
					return null;
				}
			}
			
			stm.close();
		}
		finally
		{
			if(con!=null)
			{
				con.close();
			}
		}
		
		return (T)t;
	}
	
	
	
	@SuppressWarnings("unchecked")
	private static <T extends Value<?>> T saveVal(Value<?> t) throws SQLException
	{
		Connection con = null;

		try
		{
			con = SbaDbUtil.getConnection();

			PreparedStatement stm = t.createInsert(con);

			stm.executeUpdate();

			stm.close();

			return (T)t;
		}
		finally
		{
			if(con != null)
			{
				con.close();
			}
		}
	}

	public static <T extends Value<T>> T saveChecked(Value<T> t) throws SQLException
	{
		if(t == null) return null;
		
		try
		{
			if(t instanceof ValueKey<?>)
			{
				return saveKey((ValueKey<T>)t);
			}
			else
			{
				return saveVal(t);
			}
		}
		catch(SQLException ex)
		{
			Log.log.error( "When inserting " + t.getClass().getName());
			Log.log.exception("When inserting " + t.getClass().getName(), ex);
			Log.log.error( "Failed to write: " + t);
			
			throw ex;
		}
	}
	
	public static <T extends Value<T>> T save(Value<T> t)
	{
		if(t == null) return null;
		
		try
		{
			return saveChecked(t);
		}
		catch(SQLException ex)
		{
			return null;
		}
	}
	
	public static <T extends Value<T>> Collection<T> saveChecked(Collection<T> values) throws SQLException
	{
		ArrayList<T> vreturn = new ArrayList<T>();
		
		if(values == null || values.size() == 0) return vreturn;
		
		for(T v : values)
		{
			vreturn.add(saveChecked(v));
		}
		
		return vreturn;
	}
	
	public static <T extends Value<T>> Collection<T> save(Collection<T> values)
	{
		ArrayList<T> vreturn = new ArrayList<T>();
		
		if(values == null || values.size() == 0) return vreturn;
		
		for(T v : values)
		{
			vreturn.add(save(v));
		}
		
		return vreturn;
	}
	
	public static boolean delete(Value<?> del)
	{
		if(del == null) return false;
		
		Connection con = null;
		
		try
		{
			con = SbaDbUtil.getConnection();
			
			PreparedStatement stm = del.createDelete(con);
			
			stm.executeUpdate();
			
			stm.close();
			
		}
		catch(SQLException ex)
		{
			Log.log.error( "When deleting " + del.getClass().getName());
			Log.log.exception("When deleting " + del.getClass().getName(), ex);
			Log.log.error( "Failed to delete: " + del);
			return false;
		}
		finally
		{
			try
			{
				if(con != null)
				{
					con.close();
				}
			}
			catch(SQLException ex)
			{
				Log.log.exception("Failed close connection", ex);
			}
		}
		
		return true;
	}
	
	public static <T extends Value<?>> boolean delete(Collection<T> values)
	{
		if(values == null || values.size() == 0) return true;
		
		boolean success = true;
		
		for(Value<?> v : values)
		{
			success = delete(v) && success;
		}
		
		return success;
	}
	
	public static boolean update(Update up)
	{
		if(up == null) return false;
		
		Connection con = null;
		
		try
		{
			con = SbaDbUtil.getConnection();
			
			PreparedStatement stm = up.get(con);
			
			stm.executeUpdate();
			
			stm.close();
			
		}
		catch(SQLException ex)
		{
			Log.log.error( "When updating");
			Log.log.exception("When updating", ex);
			Log.log.error( "Failed to update: " + up);
			return false;
		}
		finally
		{
			try
			{
				if(con != null)
				{
					con.close();
				}
			}
			catch(SQLException ex)
			{
				Log.log.exception("Failed close connection", ex);
			}
		}
		
		return true;
	}
	
}
