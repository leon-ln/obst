package com.lol.sba.db;

import com.lol.sba.db.util.DBConfig;

public class DBConfigImp implements DBConfig
{

	@Override
	public String getConnectionURL() 
	{
		return "jdbc:mysql://localhost:3306/obstrep";
	}

	@Override
	public String getUsername() 
	{
		return "obstrep";
	}

	@Override
	public String getPassword() 
	{
		return "obstetricsrule";
	}

	@Override
	public int getPoolSize() 
	{
		return 8;
	}

}
