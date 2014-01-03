package com.lol.sba.db.util;

public interface DBConfig 
{
	public String getConnectionURL();
	
	public String getUsername();
	
	public String getPassword();
	
	public int getPoolSize();
}
