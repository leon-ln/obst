package com.ll.obstrep.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.lang.reflect.Type;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Enumeration;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.xml.ws.ServiceMode;

import com.google.gson.Gson;
import com.google.gson.JsonSyntaxException;
import com.google.gson.reflect.TypeToken;
import com.ll.obstrep.action.ActionCandidate;
import com.ll.obstrep.action.ActionCaseHead;
import com.ll.obstrep.action.ActionCaseProcedure;
import com.ll.obstrep.action.ActionCaseProcedureGlobal;
import com.ll.obstrep.action.ActionCaseProcedureOption;
import com.ll.obstrep.action.ActionOperator;
import com.ll.obstrep.action.ActionSession;
import com.ll.obstrep.action.DefaultParams;
import com.ll.obstrep.session.BlackedListCase;
import com.ll.obstrep.session.DeviceSession;
import com.ll.obstrep.value.Candidate;
import com.ll.obstrep.value.CandidateCaseHead;
import com.ll.obstrep.value.CandidateCaseProcedure;
import com.ll.obstrep.value.CandidateCaseProcedureGlobal;
import com.ll.obstrep.value.CandidateCaseProcedureOption;
import com.ll.obstrep.value.CaseHead;
import com.ll.obstrep.value.CaseProcedure;
import com.ll.obstrep.value.CaseProcedureOption;
import com.ll.obstrep.value.ObstrepSession;
import com.ll.obstrep.value.ObstrepSession.SessionType;
import com.ll.obstrep.value.Operator;
import com.ll.obstrep.value.SessionCase;
import com.ll.obstrep.value.SessionData;
import com.ll.obstrep.value.SessionState;

/*
 * 	<description>Obstrep access point</description>
 		<display-name>Obstrep access point</display-name>
		<servlet-name>obstrep</servlet-name>
		<servlet-class>com.ll.obstrep.servlet.Obstrep</servlet-class>
	</servlet>

	
	<servlet-mapping>
 		<servlet-name>obstrep</servlet-name>
 		<url-pattern>/obstrep.ap</url-pattern>
	</servlet-mapping>

 */
@WebServlet(name="obstrep", urlPatterns={"/obstrep.ap"})
public class Obstrep extends HttpServlet
{
	public static final String url = "jdbc:mysql://localhost:3306/obstrep";
	public static final String user = "obstrep";
	public static final String pwd = "obstetricsrule";

	static
	{
		try 
		{
			Class.forName ("com.mysql.jdbc.Driver").newInstance ();
		} 
		catch (InstantiationException e) 
		{
			e.printStackTrace();
		} 
		catch (IllegalAccessException e) 
		{
			e.printStackTrace();
		} 
		catch (ClassNotFoundException e) 
		{
			e.printStackTrace();
		}
	}
	/*
	 * 
	 */

	/*
	 * Actions
	 */
	public static final String ACTION_LOGIN = "login";

	public static final String ACTIOI_PULLBLACKLIST = "pullblackl";	
	






	/*
	 * Non json parameters
	 */
//	public static final String USERNAME = "username";
//	public static final String PASSWORD = "password";
//	public static final String HOSPITALID = "hospitalid";
//	public static final String TIME = "time";
//	public static final String DATA = "data";

	public static final String ACTION_VALIDATESESSION = "validatesession";

	@Override
	protected void service(HttpServletRequest arg0, HttpServletResponse arg1) throws ServletException, IOException {

//		String action = arg0.getParameter(ACTION);
//		String session = arg0.getParameter(SESSION);
//		String data = arg0.getParameter(DATA);
		

////		this.getServletContext().log(arg0, arg1)
//		if(data != null)
//		{
//			/*
//			 * Tomcat belives it is ISO 8859-1 even though it is UTF8,
//			 * so correcting it back to UTF8
//			 */
//			data = new String(data.getBytes("ISO-8859-1"), "UTF-8");
//		}

		Enumeration params = arg0.getParameterNames();

		System.err.println("\nCall");

		while(params.hasMoreElements())
		{
			String param = (String)params.nextElement();

			System.err.println("Param: " + param);
			System.err.println("Value: " + arg0.getParameter(param));

		}

		try
		{

			DefaultParams p = new DefaultParams(arg0);

			
			if(ACTION_LOGIN.equals(p.getAction()))
			{
//				String username = arg0.getParameter(USERNAME);
//				String password = arg0.getParameter(PASSWORD);
//				String hospitalid = arg0.getParameter(HOSPITALID);

				if(p.getPassword() != null)
				{
					SessionData sessiondata = null;

					if(p.getUsername() != null)
					{
						sessiondata = DeviceSession.instance.authenticate(p.getUsername(), p.getPassword());	
					}
					else if(p.getHospitalid() > 0)
					{
							sessiondata = DeviceSession.instance.authenticate(p.getHospitalid(), p.getPassword());	
					}

					if(sessiondata != null)
					{
						Gson gson = new Gson();
						String result = gson.toJson(sessiondata);

						arg1.setCharacterEncoding("UTF-8");
						arg1.setContentType("application/json");

						PrintWriter pw = new PrintWriter(arg1.getOutputStream());

						pw.print(result);
						pw.flush();
					}
					else
					{
						arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
					}
				}

				return;
			}
			else if(p.getSession()!=null && ACTION_VALIDATESESSION.equals(p.getAction()))
			{
				if(!DeviceSession.instance.isAuthenticated(p.getSession()))
				{
					arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
				}
				else
				{
					arg1.setCharacterEncoding("UTF-8");
					arg1.setContentType("text/html");

					PrintWriter pw = new PrintWriter(arg1.getOutputStream());

					pw.print("ok");
					pw.flush();
				}
			}
			else if(p.getSession()!=null && DeviceSession.instance.isAuthenticated(p.getSession()))
			{

				if(ActionCaseHead.handleAction(p, arg1))return;
				else if(ActionCandidate.handleAction(p, arg1))return;
				else if(ActionSession.handleAction(p, arg1))return;
				else if(ActionCaseProcedure.handleAction(p, arg1)) return;
				else if(ActionCaseProcedureOption.handleAction(p, arg1))return;
				else if(ActionCaseProcedureGlobal.handleAction(p, arg1))return;
				else if(ActionOperator.handleAction(p, arg1))return;
				else if(ACTIOI_PULLBLACKLIST.equals(p.getAction()))
				{
					ArrayList<Integer> blacklist = BlackedListCase.getBlackList();

					Gson gson = new Gson();
					String result = gson.toJson(blacklist);

					arg1.setCharacterEncoding("UTF-8");
					arg1.setContentType("application/json");

					PrintWriter pw = new PrintWriter(arg1.getOutputStream());

					pw.print(result);
					pw.flush();
				}
				else
				{
					arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
				}
			}
			else
			{
				arg1.sendError(HttpServletResponse.SC_BAD_REQUEST, "You are not logged in");
			}

		}
		catch(SQLException ex)
		{
			ex.printStackTrace();
			arg1.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
		}
	}

	public static void main(String [] args) throws Exception
	{

		String st = " ÃÃ¤Ã¶Ã¥Ã¤Ã¶";

		String st2 = new String(st.getBytes("ISO-8859-1"), "UTF-8");

		String st3 = "æøå";

		String st4 = new String(st3.getBytes("ISO-8859-1"), "UTF-8");

		System.err.println(st2 + st4);
	}


}


