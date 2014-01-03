package com.lol.sba.db.util;

import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.lol.sba.quiz.common.flyway.DatabaseAsserter;
import com.lol.sba.quiz.common.util.Log;

public class DatabaseReader
{
	static
	{
		DatabaseAsserter.execute();
	}
	
	public static <T> ArrayList<T> readMulti(Read<T> r)
	{
		Connection con = null;
		ArrayList<T> list = new ArrayList<T>();
		
		try
		{	
			Class<T> clas = r.getCreateClass();
			Constructor<T> constructor = clas.getConstructor(ResultSet.class);
			
			if(constructor == null)
			{
				throw new IllegalAccessException("No constructor that takes an ResultSet for type: " + clas.getName());
			}
			
			T object = null;
			
			con = SbaDbUtil.getConnection();
			
			PreparedStatement stm = r.get(con);
			
			ResultSet rs = stm.executeQuery();
			
			while(rs.next())
			{
				object = constructor.newInstance(rs);
				
				list.add(object);
			}
			
			rs.close();
			
			stm.close();
			
			return list;
		}
		catch(IllegalAccessException e)
		{
			Log.log.exception("DatabaseReader readMulti", e);
		}
		catch(InstantiationException e)
		{
			Log.log.exception("DatabaseReader readMulti", e);
		}
		catch(SQLException e)
		{
			Log.log.exception("DatabaseReader readMulti("+r.getSQL()+")", e);
		}
		catch(SecurityException e)
		{
			Log.log.exception("DatabaseReader readMulti", e);
		}
		catch(NoSuchMethodException e)
		{
			Log.log.exception("DatabaseReader readMulti", e);
		}
		catch(IllegalArgumentException e)
		{
			Log.log.exception("DatabaseReader readMulti", e);
		}
		catch(InvocationTargetException e)
		{
			Log.log.exception("DatabaseReader readMulti", e);
		}
		finally
		{
			if(con != null)
			{
				try
				{
					con.close();
				}
				catch(SQLException e)
				{}
			}
		}
		
		return list;
	}
	
	public static <T> T readSingleChecked(Read<T> r) throws IllegalAccessException, InvocationTargetException, NoSuchMethodException, SQLException, InstantiationException
	{
		Connection con = null;
		
		try
		{
			Class<T> clas = r.getCreateClass();
			Constructor<T> constructor = clas.getConstructor(ResultSet.class);
			
			if(constructor == null)
			{
				throw new IllegalAccessException("No constructor that takes an ResultSet for type: " + clas.getName());
			}
			
			T object = null;
			
			con = SbaDbUtil.getConnection();
			
			PreparedStatement stm = r.get(con);
			
			ResultSet rs = stm.executeQuery();
			
			if(rs.next())
			{
				object = constructor.newInstance(rs);
			}
			
			rs.close();
			
			stm.close();
			
			return object;
		}
		catch(IllegalAccessException e)
		{
			Log.log.exception("DatabaseReader readSingle", e);
			throw e;
		}
		catch(InstantiationException e)
		{
			Log.log.exception("DatabaseReader readSingle", e);
			throw e;
		}
		catch(SQLException e)
		{
			Log.log.exception("DatabaseReader readSingle", e);
			throw e;
		}
		catch(SecurityException e)
		{
			Log.log.exception("DatabaseReader readSingle", e);
			throw e;
		}
		catch(NoSuchMethodException e)
		{
			Log.log.exception("DatabaseReader readSingle", e);
			throw e;
		}
		catch(IllegalArgumentException e)
		{
			Log.log.exception("DatabaseReader readSingle", e);
			throw e;
		}
		catch(InvocationTargetException e)
		{
			Log.log.exception("DatabaseReader readSingle", e);
			throw e;
		}
		finally
		{
			if(con != null)
			{
				try
				{
					con.close();
				}
				catch(SQLException e)
				{}
			}
		}
	}
	
	public static <T> T readSingle(Read<T> r)
	{
		try
		{
			return readSingleChecked(r);
		}
		catch(IllegalAccessException e)
		{
			return null;
		}
		catch(InvocationTargetException e)
		{
			return null;
		}
		catch(NoSuchMethodException e)
		{
			return null;
		}
		catch(SQLException e)
		{
			return null;
		}
		catch(InstantiationException e)
		{
			return null;
		}
	}
}
