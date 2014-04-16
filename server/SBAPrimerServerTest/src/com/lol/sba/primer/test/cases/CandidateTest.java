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

import com.lol.sba.primer.app.action.ActionCandidate;
import com.lol.sba.primer.app.action.ActionSession;
import com.lol.sba.primer.app.action.DefaultParams;
import com.lol.sba.primer.app.db.value.Candidate;
import com.lol.sba.primer.app.db.value.SessionState;
import com.lol.sba.primer.test.DefaultData;
import com.lol.sba.primer.test.JsonEquals;
import com.lol.sba.primer.test.JsonEquals.JsonEqualsResult;
import com.lol.sba.primer.test.JsonTestCase;
import com.lol.sba.primer.test.Messages;

public class CandidateTest extends JsonTestCase
{
	private static Set<String> IGNORE = null;
	
	static
	{
		IGNORE = new HashSet<>();
		
		IGNORE.add("devicesessionguid");
		IGNORE.add("modified");
		IGNORE.add("lastactive");

	}
	@Test
	public void pull() throws ServletException, IOException
	{
		String session = LoginTest.runLogin();
		
		List<Candidate> sss = DefaultData.getCandidate();
		
		Properties p = new Properties();
		p.put(DefaultParams.ACTION, ActionCandidate.ACTION_PUSHCANDIDATE);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.DATA, DefaultData.GSON.toJson(sss));
		
		resp = doRequest(p);
		
		p = new Properties();
		p.put(DefaultParams.ACTION, ActionCandidate.ACTION_PULLCANDIDATES);
		p.put(DefaultParams.SESSION,session);
		p.put(DefaultParams.TIME, ""+DefaultData.getBeforeCenter());
		
		resp = doRequest(p);

		JsonEqualsResult res = JsonEquals.equals(IGNORE, resp, Messages.getString("candidatePull"));
		
		assertTrue(res);

	}
	
	
	
	public static void main(String [] args) throws IllegalArgumentException, IllegalAccessException, InvocationTargetException, InstantiationException, ClassNotFoundException, IOException, SQLException
	{
		updateTests(new CandidateTest());
	}
}
