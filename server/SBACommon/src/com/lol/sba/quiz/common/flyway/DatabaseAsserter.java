package kikora.flyway;

import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;

import kikora.config.Config;
import kikora.db.util.KikoraDBUtil;

import com.googlecode.flyway.core.Flyway;

public class DatabaseAsserter 
{

	private static AtomicBoolean EXECUTED = new AtomicBoolean(false);
	
	private static final Map<String, String> placeholders = new HashMap<>();
	
	private enum DB
	{
		CONTENT("kikora/flyway/migration/content", Config.getContentDatabaseName(), "dbContent"),
		USER("kikora/flyway/migration/user", Config.getUserDatabaseName(), "dbUser");

		private String changelog;

		private String defaultSchema;

		private DB(String changelog, String defaultSchema, String placeholder)
		{
			this.changelog = changelog;

			this.defaultSchema = defaultSchema;
			
			placeholders.put(placeholder, defaultSchema);
		}

		public String getMigrationPath()
		{
			return this.changelog;
		}

		public String getDatabaseName()
		{
			return this.defaultSchema;
		}
	}

	public static void execute()
	{
		if(Config.shouldMigrateDatabase())
		{
			boolean isExecuted = EXECUTED.getAndSet(true);
	
			if(!isExecuted)
			{
				execute(DB.USER);
				execute(DB.CONTENT);
			}
		}
		else
		{
			System.out.println("SKIPPING DATABASE MIGRATION");
		}
	}
	
	private static void execute(DB db)
	{
		Flyway flyway = new Flyway();
		
		flyway.setInitOnMigrate(true);
		
		flyway.setOutOfOrder(true);
		
		flyway.setDataSource(SbaDbUtil.getSource());
		
		flyway.setLocations(db.getMigrationPath());
		
		flyway.setPlaceholders(placeholders);
		
		flyway.setSchemas(db.getDatabaseName());
		
		flyway.migrate();
	}
	

}
