package com.lol.sba.primer.test.cases;

import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.sql.SQLException;
import java.util.HashSet;
import java.util.List;
import java.util.Properties;
import java.util.Set;

import javax.servlet.ServletException;

import org.junit.Test;

import com.lol.sba.primer.app.action.ActionCaseProcedure;
import com.lol.sba.primer.app.action.DefaultParams;
import com.lol.sba.primer.app.db.value.CandidateCaseProcedure;
import com.lol.sba.primer.test.DefaultData;
import com.lol.sba.primer.test.JsonEquals;
import com.lol.sba.primer.test.JsonEquals.JsonEqualsResult;
import com.lol.sba.primer.test.JsonTestCase;
import com.lol.sba.primer.test.Messages;

public class CaseProcedureTest extends JsonTestCase
{
	private static Set<String> IGNORE = null;
	
	static
	{
		IGNORE = new HashSet<>();
		
		IGNORE.add("devicesessionguid");
	}
	
	@Test
	public void pull() throws ServletException, IOException
	{
		
		String session = LoginTest.runLogin();
		
		Properties p = new Properties();
		p.put(DefaultParams.ACTION, ActionCaseProcedure.ACTION_PULLCASEPROCEDURES);
		p.put(DefaultParams.SESSION,session);
		
		resp = doRequest(p);

		JsonEqualsResult res = JsonEquals.equals(resp, Messages.getString("caseProcedurePull"));
				
		assertTrue(res);
	}
	
	@Test
	public void pullCandidateCases() throws ServletException, IOException
	{
		String session = LoginTest.runLogin();
		
		// First pushing to catch error it this fails as well.
		// Hard to test other ways because only http 200 is returned if ok
		List<CandidateCaseProcedure> ccps = DefaultData.getCandidateCaseProcedures();

		Properties p = new Properties();
		p.put(DefaultParams.ACTION, ActionCaseProcedure.ACTION_PUSHCCPROCEDURE);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.DATA, DefaultData.GSON.toJson(ccps));
		
		//This will be an empty string so no test can be done
		resp = doRequest(p);
		
		//Now doing a pull
		
		p = new Properties();
		p.put(DefaultParams.ACTION, ActionCaseProcedure.ACTION_PULLCCPROCEDURE);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.TIME, ""+DefaultData.getAtCenter());
		
		resp = doRequest(p);

		JsonEqualsResult res = JsonEquals.equals(resp, Messages.getString("caseCandidateProcedurePullExpectEmpty"));
				
		assertTrue(res);
	}
	
	@Test
	public void pullCandidateCasesExpectFew() throws ServletException, IOException
	{
		String session = LoginTest.runLogin();
		
		// First pushing to catch error it this fails as well.
		// Hard to test other ways because only http 200 is returned if ok
		List<CandidateCaseProcedure> ccps = DefaultData.getCandidateCaseProcedures();

		Properties p = new Properties();
		p.put(DefaultParams.ACTION, ActionCaseProcedure.ACTION_PUSHCCPROCEDURE);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.DATA, DefaultData.GSON.toJson(ccps));
		
		//This will be an empty string so no test can be done
		resp = doRequest(p);
		
		//Now doing a pull
		session = LoginTest.runLogin();
		
		p = new Properties();
		p.put(DefaultParams.ACTION, ActionCaseProcedure.ACTION_PULLCCPROCEDURE);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.TIME, ""+DefaultData.getAtCenter());
		
		resp = doRequest(p);

		JsonEqualsResult res = JsonEquals.equals(IGNORE, resp, Messages.getString("caseCandidateProcedurePullExpectFew"));
				
		assertTrue(res);
	}
	
	@Test
	public void pullCandidateCasesExpectAll() throws ServletException, IOException
	{
		String session = LoginTest.runLogin();
		
		// First pushing to catch error it this fails as well.
		// Hard to test other ways because only http 200 is returned if ok
		List<CandidateCaseProcedure> ccps = DefaultData.getCandidateCaseProcedures();

		Properties p = new Properties();
		p.put(DefaultParams.ACTION, ActionCaseProcedure.ACTION_PUSHCCPROCEDURE);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.DATA, DefaultData.GSON.toJson(ccps));
		
		//This will be an empty string so no test can be done
		resp = doRequest(p);
		
		//Now doing a pull
		session = LoginTest.runLogin();
		
		p = new Properties();
		p.put(DefaultParams.ACTION, ActionCaseProcedure.ACTION_PULLCCPROCEDURE);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.TIME, ""+(DefaultData.getBeforeCenter()-1000000000));
		
		resp = doRequest(p);

		JsonEqualsResult res = JsonEquals.equals(IGNORE, resp, Messages.getString("caseCandidateProcedurePullExpectAll"));
				
		assertTrue(res);
	}
	
	

	public static void main(String ... args) throws IllegalArgumentException, IOException, IllegalAccessException, InvocationTargetException, InstantiationException, ClassNotFoundException, SQLException
	{
		updateTests(new CaseProcedureTest());
	}
}
