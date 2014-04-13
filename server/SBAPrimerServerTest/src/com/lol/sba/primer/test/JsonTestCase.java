package com.lol.sba.primer.test;

import static org.junit.Assert.fail;

import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.sql.SQLException;
import java.util.Map.Entry;
import java.util.Properties;
import java.util.TreeMap;
import java.util.TreeSet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpSession;

import org.apache.commons.lang.StringEscapeUtils;
import org.junit.Before;
import org.junit.Test;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonElement;
import com.google.gson.JsonParser;
import com.lol.sba.db.util.DatabaseWriter;
import com.lol.sba.primer.app.db.value.Candidate;
import com.lol.sba.primer.app.db.value.CaseHead;
import com.lol.sba.primer.app.db.value.CaseProcedure;
import com.lol.sba.primer.app.db.value.Hospital;
import com.lol.sba.primer.app.db.value.Operator;
import com.lol.sba.primer.app.db.value.Session;
import com.lol.sba.primer.app.db.value.SessionCase;
import com.lol.sba.primer.test.JsonEquals.JsonEqualsResult;
import com.lol.sba.quiz.common.util.PasswordHasher;
import com.lol.sba.quiz.common.util.PasswordHasher.PasswordHash;
import com.lol.sba.test.tool.TestDatabaseManager;
import com.lol.sba.test.util.HttpTestSession;
import com.lol.sba.test.util.Request;
import com.lol.sba.test.util.Response;

public abstract class JsonTestCase
{
	private static Gson gson = new GsonBuilder().setPrettyPrinting().disableHtmlEscaping().create();
	
	@Before
	public void setUp() throws IOException, InstantiationException, IllegalAccessException, ClassNotFoundException, SQLException
	{
		/*
		 * Have to  touch the SerbiceAdapter first to make sure that it is built.
		 */
//		@SuppressWarnings("unused")
//		ServiceAdapter l = ServiceAdapter.instance;

		TestDatabaseManager.clearDatabase();
//		DefaultData.addBasic();

		DefaultData.build();
		
		preClearSetup();
		
//		ServiceAdapter.instance.resetAll();
	}

	/**
	 * Can be overridden by the testcases to add additional data before the 
	 */
	public void preClearSetup()
	{
		
	}
	
	private static String prettifyJson(String uglyJson)
	{
		JsonParser jp = new JsonParser();
		JsonElement je = jp.parse(uglyJson);
		
		return gson.toJson(je);
	}
	
	protected static void assertTrue(JsonEqualsResult res)
	{
		if(!res.isEquals())
		{
			System.out.println("Response: \n" + prettifyJson(res.getResponse()));
			System.out.println("Expected: \n" + prettifyJson(res.getExpected()));
			System.out.println("Message: \n" + res.getMessage());
		}
		
		org.junit.Assert.assertTrue(res.getMessage(),res.isEquals());
	}
	
	protected static void assertTrue(String message, boolean isEqual)
	{
		org.junit.Assert.assertTrue(message,isEqual);
	}
	
	
	protected static String doRequest(Properties params) throws ServletException, IOException
	{
//		String requestString = JsonFactory.toJson(req);

		//		System.out.println(requestString);
		HttpSession session = new HttpTestSession();

		Request httpRequest = new Request(session);

		for(Entry<Object, Object> kp : params.entrySet())
		{
			httpRequest.setParamater((String)kp.getKey(), (String)kp.getValue());
		}

		Response resp = new Response();

		ServiceAdapter.instance.getServlet().service(httpRequest, resp);
		

		return resp.getResponseBody();
	}
//
//	protected static void resetCaches()
//	{
//		ServiceAdapter.instance.resetAll();
//	}
	
	protected void sleep(long ms)
	{
		try
		{
			Thread.sleep(ms);
		}
		catch(InterruptedException e)
		{
			e.printStackTrace();
		}
	}

	/**
	 * Prints info after the possible loop in loopThroughEveryInvocation method in subclasses.
	 * @param invocationsByResponses
	 * @param kwasErrorCalls
	 */
	public void feedbackAfterLoop(
			TreeMap<String, String> invocationsByResponses,
			TreeSet<String> kwasErrorCalls) {
		feedbackAfterLoop(invocationsByResponses, kwasErrorCalls, "[ =:\"]");
	}
	
	/**
	 * Prints info after the possible loop in loopThroughEveryInvocation method in subclasses.
	 * @param invocationsByResponses
	 * @param kwasErrorCalls
	 * @param replaceChars Characters to avoid in the index string in the messages.proper file.
	 */
	public void feedbackAfterLoop(
			TreeMap<String, String> invocationsByResponses,
			TreeSet<String> kwasErrorCalls, String replaceChars) {
		System.out.println("Calls creating distinguished responses:");

		//This loop is for building code to add to generated test files.
		StringBuilder sb1 = new StringBuilder(), sb2 = new StringBuilder();
		sb1.append("messages.properties code:\n");
		sb2.append("JUnit test (incomplete) code:\n");

		for ( String response : invocationsByResponses.keySet())
		{
			String invocation = invocationsByResponses.get(response);

			sb1.append(invocation.replaceAll(replaceChars, "") + "=" + response+"\n");

			sb2.append("resp = " + invocation+";\n");
			sb2.append("res = JsonEquals.equals(resp, Messages.getString(\"" + invocation.replaceAll(replaceChars, "") + "\"));\n");
			sb2.append("assertTrue(res.getMessage(),res.isEquals());\n");
		}

		System.out.println(sb1.toString() + sb2.toString());

		if(kwasErrorCalls.size()>0) {
			System.err.println("Calls creating KWAS errors:\n");
			for ( String response : kwasErrorCalls)
			{
				System.err.println("resp = " + response + ";\n" + "res = JsonEquals.equals(resp, Messages.getString(\"FAIL\"));\n" + 
						"assertTrue(\"KWAS error to fix\",!res.isEquals());");
			}
			fail("KWAS errors happened. See error output.");
		}
		
		
	}
	
	public String resp;

	/**
	 * Runs all tests, and replaces the responses of the first assert that fails within each test with the actual response
	 * DO NOT RUN UNLESS YOU ARE CERTAIN THAT ALL FAILING API CALLS GIVE OFF THE CORRECT JSON RESPONSE (in a given test class)
	 */
	public static void updateTests(JsonTestCase obj) throws IOException, IllegalArgumentException, IllegalAccessException, InvocationTargetException, InstantiationException, ClassNotFoundException, SQLException
	{
		Method [] methods;
		methods = obj.getClass().getMethods();
		for (Method test : methods)
		{
			if(test.getAnnotation(Test.class) != null)// && counter++ ==0)
			{
				System.out.println("EXECUTING: " + test.getName());

				obj.setUp();
				try
				{
					test.invoke(obj);

				}
				catch (InvocationTargetException e)
				{
					if (e.getCause() instanceof AssertionError)
					{
						if(Messages.getLastKey() != "FAIL" && Messages.getLastKey() != null && obj.resp != null)
						{
							System.out.println("REPLACING: " + test.getName());

							Messages.setString(Messages.getLastKey(), StringEscapeUtils.escapeJava(obj.resp));
						}
					}
					else
					{
						throw e;
					}
				}
				
				
			}
		}
		
	}
	
}
