package com.lol.sba.db.util;

import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;

import com.googlecode.flyway.core.Flyway;

public class DatabaseAsserter 
{

	private static AtomicBoolean EXECUTED = new AtomicBoolean(false);
	
	private static final Map<String, String> placeholders = new HashMap<>();
	
	
	public static void execute()
	{
		if(true)
		{
			boolean isExecuted = EXECUTED.getAndSet(true);
	
			if(!isExecuted)
			{
				doExecute();
			}
		}
		else
		{
			System.out.println("SKIPPING DATABASE MIGRATION");
		}
	}
	
	private static void doExecute()
	{
		Flyway flyway = new Flyway();
		
		flyway.setInitOnMigrate(true);
		
		flyway.setOutOfOrder(true);
		
		flyway.setDataSource(SbaDbUtil.getSource());
		
		flyway.setLocations("com/lol/sba/db/flyway/migration");
		
//		flyway.setPlaceholders(placeholders);
		
//		flyway.setSchemas(db.getDatabaseName());
		
		flyway.migrate();
	}
	

}

