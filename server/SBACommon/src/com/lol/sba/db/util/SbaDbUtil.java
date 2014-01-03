package com.lol.sba.db.util;

import java.sql.Connection;
import java.sql.SQLException;

import org.apache.tomcat.jdbc.pool.DataSource;
import org.apache.tomcat.jdbc.pool.PoolProperties;


public class SbaDbUtil
{

	private static  DataSource datasource;


	/*
	 * Creating a new Connection Driver. The Driver is automagically added to
	 * DriverManager
	 */
	static
	{
		init();
	}
	
	private static void init()
	{
		PoolProperties p = new PoolProperties();
		p.setUrl(DatabaseConfig.get().getConnectionURL());
		p.setDriverClassName("com.mysql.jdbc.Driver");
		p.setUsername(DatabaseConfig.get().getUsername());
		p.setPassword(DatabaseConfig.get().getPassword());
		p.setJmxEnabled(true);
		p.setTestWhileIdle(false);
		p.setTestOnBorrow(true);
		p.setValidationQuery("SELECT 1");
		p.setTestOnReturn(false);
		p.setValidationInterval(30000);
		p.setTimeBetweenEvictionRunsMillis(30000);
		p.setMaxActive(DatabaseConfig.get().getPoolSize());
		p.setInitialSize(Math.max(1, DatabaseConfig.get().getPoolSize()/4));
		p.setMinIdle(Math.max(1, DatabaseConfig.get().getPoolSize()/4));
		p.setMaxIdle(Math.max(1, DatabaseConfig.get().getPoolSize()/2));
		p.setMaxWait(10000);
		p.setRemoveAbandonedTimeout(60);
		p.setMinEvictableIdleTimeMillis(30000);
		p.setLogAbandoned(true);
		p.setRemoveAbandoned(false);
		p.setJdbcInterceptors(
				"org.apache.tomcat.jdbc.pool.interceptor.ConnectionState;"+
						"org.apache.tomcat.jdbc.pool.interceptor.StatementFinalizer;"+
				"org.apache.tomcat.jdbc.pool.interceptor.SlowQueryReport(threshold=1000)");
		datasource = new DataSource();
		datasource.setPoolProperties(p);
	}

	public static Connection getConnection() throws SQLException
	{

		return datasource.getConnection();

	}
	
	public static javax.sql.DataSource getSource()
	{
		return datasource;
	}
	
	
	public static void resetAllConnections()
	{
		datasource.close();
		init();
	}


	
	/**
	 * After this is called every call to the database is rejected.
	 * 
	 * 1: Should therefore only be called by the actor responsible of making sure
	 * everything important is written to the database before this is called.
	 * 
	 * In proper shutdown this should happen:
	 * 1: N users has an ongoing request on kwas
	 * 2: Tomcat is given the order to shutdown/reload context
	 * 3: Tomcat waits for the ongoing user requests to finish while denying new requests
	 * 4: Requests are finished and Tomcat destroys the context.
	 * 5: Tomcat calls all listeners to do work before shutdown in random order.
	 * 6: DatabaseCommiter gets the shutdown call and finish all writes to the database while Tomcat waits.
	 * 7: DatabaseCommiter has successfully written everything and ended its thread.
	 * 8: Now it is okei to call this method. 
	 */
	public static void shutdown()
	{
		datasource.close();
		
	}

}
