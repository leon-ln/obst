package com.lol.sba.db.util;

public class DatabaseConfig 
{
	private static final DBConfig dbconfig;
	
	static
	{
		DBConfig tmp = null;
		
		try 
		{
			tmp = (DBConfig)DatabaseConfig.class.getClassLoader().loadClass("com.lol.sba.db.DBConfigImp").newInstance();
		} 
		catch (InstantiationException | IllegalAccessException | ClassNotFoundException e) 
		{
			e.printStackTrace();
		}
		
		dbconfig = tmp;
	}
	
	public static DBConfig get()
	{
		return dbconfig;
	}
	
	

}
