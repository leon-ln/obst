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

import com.lol.sba.primer.app.action.ActionCaseHead;
import com.lol.sba.primer.app.action.DefaultParams;
import com.lol.sba.primer.app.db.value.CandidateCaseHead;
import com.lol.sba.primer.app.db.value.CandidateCaseProcedure;
import com.lol.sba.primer.test.DefaultData;
import com.lol.sba.primer.test.JsonEquals;
import com.lol.sba.primer.test.JsonEquals.JsonEqualsResult;
import com.lol.sba.primer.test.JsonTestCase;
import com.lol.sba.primer.test.Messages;

public class CaseHeadTest extends JsonTestCase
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
		p.put(DefaultParams.ACTION, ActionCaseHead.ACTION_PULLCASEHEADS);
		p.put(DefaultParams.SESSION,session);
		
		resp = doRequest(p);

		JsonEqualsResult res = JsonEquals.equals(resp, Messages.getString("caseHeadPull"));
				
		assertTrue(res);
	}
	
	@Test
	public void pullCandidateCases() throws ServletException, IOException
	{
		String session = LoginTest.runLogin();
		
		// First pushing to catch error it this fails as well.
		// Hard to test other ways because only http 200 is returned if ok
		List<CandidateCaseHead> cchs = DefaultData.getCandidateCaseHeads();

		Properties p = new Properties();
		p.put(DefaultParams.ACTION, ActionCaseHead.ACTION_PUSHCCHEAD);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.DATA, DefaultData.GSON.toJson(cchs));
		
		//This will be an empty string so no test can be done
		resp = doRequest(p);
		
		//Now doing a pull
		
		p = new Properties();
		p.put(DefaultParams.ACTION, ActionCaseHead.ACTION_PULLCCHEAD);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.TIME, ""+DefaultData.getAtCenter());
		
		resp = doRequest(p);

		JsonEqualsResult res = JsonEquals.equals(resp, Messages.getString("caseCandidateHeadPullExpectEmpty"));
				
		assertTrue(res);
	}
	
	@Test
	public void pullCandidateCasesExpectFew() throws ServletException, IOException
	{
		String session = LoginTest.runLogin();
		
		// First pushing to catch error it this fails as well.
		// Hard to test other ways because only http 200 is returned if ok
		List<CandidateCaseHead> cchs = DefaultData.getCandidateCaseHeads();

		Properties p = new Properties();
		p.put(DefaultParams.ACTION, ActionCaseHead.ACTION_PUSHCCHEAD);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.DATA, DefaultData.GSON.toJson(cchs));
		
		//This will be an empty string so no test can be done
		resp = doRequest(p);
		
		//Now doing a pull
		session = LoginTest.runLogin();
		
		p = new Properties();
		p.put(DefaultParams.ACTION, ActionCaseHead.ACTION_PULLCCHEAD);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.TIME, ""+DefaultData.getAtCenter());
		
		resp = doRequest(p);

		JsonEqualsResult res = JsonEquals.equals(IGNORE, resp, Messages.getString("caseCandidateHeadPullExpectFew"));
				
		assertTrue(res);
	}
	
	@Test
	public void pullCandidateCasesExpectAll() throws ServletException, IOException
	{
		String session = LoginTest.runLogin();
		
		// First pushing to catch error it this fails as well.
		// Hard to test other ways because only http 200 is returned if ok
		List<CandidateCaseHead> cchs = DefaultData.getCandidateCaseHeads();

		Properties p = new Properties();
		p.put(DefaultParams.ACTION, ActionCaseHead.ACTION_PUSHCCHEAD);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.DATA, DefaultData.GSON.toJson(cchs));
		
		//This will be an empty string so no test can be done
		resp = doRequest(p);
		
		//Now doing a pull
		session = LoginTest.runLogin();
		
		p = new Properties();
		p.put(DefaultParams.ACTION, ActionCaseHead.ACTION_PULLCCHEAD);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.TIME, ""+(DefaultData.getBeforeCenter()-1000000000));
		
		resp = doRequest(p);

		JsonEqualsResult res = JsonEquals.equals(IGNORE, resp, Messages.getString("caseCandidateHeadPullExpectAll"));
				
		assertTrue(res);
	}
	
	

	public static void main(String ... args) throws IllegalArgumentException, IOException, IllegalAccessException, InvocationTargetException, InstantiationException, ClassNotFoundException, SQLException
	{
		updateTests(new CaseHeadTest());
	}
}
