package com.lol.sba.primer.app.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import com.lol.sba.primer.app.action.ActionCandidate;
import com.lol.sba.primer.app.action.ActionCaseHead;
import com.lol.sba.primer.app.action.ActionCaseProcedure;
import com.lol.sba.primer.app.action.ActionCaseProcedureGlobal;
import com.lol.sba.primer.app.action.ActionCaseProcedureOption;
import com.lol.sba.primer.app.action.ActionOperator;
import com.lol.sba.primer.app.action.ActionSession;
import com.lol.sba.primer.app.action.DefaultParams;
import com.lol.sba.primer.app.db.value.SessionData;
import com.lol.sba.primer.app.misc.DeviceSession;

@WebServlet(name="primer", urlPatterns={"/obstrep.ap", "/primer.ap"})
public class PrimerServlet extends HttpServlet
{
	public static final String ACTION_LOGIN = "login";

	public static final String ACTIOI_PULLBLACKLIST = "pullblackl";	
	
	public static final String ACTION_VALIDATESESSION = "validatesession";

	protected void service(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException 
	{
		try
		{
			DefaultParams p = new DefaultParams(req);
			
			System.out.println(p);
			
			if(ACTION_LOGIN.equals(p.getAction()))
			{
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

						res.setCharacterEncoding("UTF-8");
						res.setContentType("application/json");

						PrintWriter pw = new PrintWriter(res.getOutputStream());

						pw.print(result);
						pw.flush();
					}
					else
					{
						res.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing or wrong params in login");
					}
				}

				return;
			}
			else if(p.getSession()!=null && DeviceSession.instance.isAuthenticated(p.getSession()))
			{

				if(ActionCaseHead.handleAction(p, res))return;
				else if(ActionCandidate.handleAction(p, res))return;
				else if(ActionSession.handleAction(p, res))return;
				else if(ActionCaseProcedure.handleAction(p, res)) return;
				else if(ActionCaseProcedureOption.handleAction(p, res))return;
				else if(ActionCaseProcedureGlobal.handleAction(p, res))return;
				else if(ActionOperator.handleAction(p, res))return;
				else if(ACTIOI_PULLBLACKLIST.equals(p.getAction()))
				{
//					ArrayList<Integer> blacklist = BlackedListCase.getBlackList();
//
//					Gson gson = new Gson();
//					String result = gson.toJson(blacklist);
//
//					res.setCharacterEncoding("UTF-8");
//					res.setContentType("application/json");
//
//					PrintWriter pw = new PrintWriter(res.getOutputStream());
//
//					pw.print(result);
//					pw.flush();
				}
				else
				{
					res.sendError(HttpServletResponse.SC_BAD_REQUEST, "No such action");
					assert false;
				}
			}
			else
			{
				res.sendError(HttpServletResponse.SC_BAD_REQUEST, "You are not logged in");
				assert false;

			}

		}
		catch(Exception ex)
		{
			ex.printStackTrace();
			res.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error in server");
			assert false;

		}
	}
}
