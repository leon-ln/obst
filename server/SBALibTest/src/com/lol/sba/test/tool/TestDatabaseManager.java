package com.lol.sba.test.tool;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import com.lol.sba.db.util.DatabaseConfig;

/**
 * This handles the database communication (setting up new databases and creating data in them) for 
 * the test system. Uses KWAS Admin to communicate directly to the KWAS server that will handle the
 * requests.
 * @author leon, lars
 *
 */
public class TestDatabaseManager 
{
	private static String user = DatabaseConfig.get().getUsername();
	private static String password = DatabaseConfig.get().getPassword();
	
	private static String getDatabasePath()
	{
		
		return "jdbc:mysql://localhost:3306/";
	}
	
	public static void clearDatabase() throws InstantiationException, IllegalAccessException, ClassNotFoundException, SQLException 
	{
		Connection con = null;

		try 
		{
			Statement stm;
			ResultSet rs;

			Class.forName("com.mysql.jdbc.Driver").newInstance();
			con = DriverManager.getConnection(getDatabasePath() + "obstrep",user, password);
			stm = con.createStatement();

			// List all tables in the database
			String cmd = "show tables from obstrep";
			rs = stm.executeQuery(cmd);

			Statement tablesStm = con.createStatement();

			tablesStm.execute("SET foreign_key_checks=0");
			
			/* Go though each table and clone it */
			while(rs.next())
			{
				if(!rs.getString(1).equals("schema_version"))
				{
					// Find the creation string for the original table
					tablesStm.execute("truncate table obstrep." + rs.getString(1));
				}
			}
			
			
			tablesStm.execute("SET foreign_key_checks=1");
			
			tablesStm.close();
			rs.close();
			stm.close();
		} 
		finally 
		{
			if(con != null)
			{
				con.close();
			}
		}
	}

	
	
	
}
