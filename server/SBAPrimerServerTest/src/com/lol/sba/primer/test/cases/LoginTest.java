package com.lol.sba.primer.test.cases;

import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.sql.SQLException;
import java.util.HashSet;
import java.util.Properties;
import java.util.Set;

import javax.servlet.ServletException;

import org.junit.Test;

import com.lol.sba.primer.app.action.DefaultParams;
import com.lol.sba.primer.app.db.value.SessionData;
import com.lol.sba.primer.app.servlet.PrimerServlet;
import com.lol.sba.primer.test.DefaultData;
import com.lol.sba.primer.test.JsonEquals;
import com.lol.sba.primer.test.JsonEquals.JsonEqualsResult;
import com.lol.sba.primer.test.JsonTestCase;
import com.lol.sba.primer.test.Messages;

public class LoginTest extends JsonTestCase
{	
	public static String runLogin() throws ServletException, IOException
	{
		Properties p = new Properties();
		p.put(DefaultParams.ACTION, PrimerServlet.ACTION_LOGIN);
		p.put(DefaultParams.USERNAME,"op1");
		p.put(DefaultParams.PASSWORD,"password");
		
		SessionData sd = DefaultData.GSON.fromJson(doRequest(p), SessionData.class);
		
		return sd.getSession();
	}
	
	@Test
	public void success()throws ServletException, IOException
	{
		Properties p = new Properties();
		p.put(DefaultParams.ACTION, PrimerServlet.ACTION_LOGIN);
		p.put(DefaultParams.USERNAME,"op1");
		p.put(DefaultParams.PASSWORD,"password");
				
		resp = doRequest(p);
		
		Set<String> ignore = new HashSet<>();
		ignore.add("session");
		
		JsonEqualsResult res = JsonEquals.equals(ignore, resp, Messages.getString("loginSuccess"));
		
		assertTrue(res);
	}
	
	public static void main(String ... args) throws IllegalArgumentException, IOException, IllegalAccessException, InvocationTargetException, InstantiationException, ClassNotFoundException, SQLException
	{
		updateTests(new LoginTest());
	}
}
