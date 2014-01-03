package com.lol.sba.primer.app.action;

import java.io.IOException;
import java.io.PrintWriter;
import java.lang.reflect.Type;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import com.google.gson.JsonSyntaxException;
import com.google.gson.reflect.TypeToken;
import com.ll.obstrep.session.DeviceSession;
import com.ll.obstrep.value.CandidateCaseProcedure;
import com.ll.obstrep.value.CaseProcedure;
import com.ll.obstrep.value.ObstrepSession;

public class ActionCaseProcedure {

	public static final String ACTION_PULLCASEPROCEDURES = "pullcaseprocedures";			//done
	public static final String ACTION_PULLCCPROCEDURE = "pullccprocedure";					//done
	public static final String ACTION_PUSHCCPROCEDURE = "pushccprocedure";					//done

	public static boolean handleAction(DefaultParams p, HttpServletResponse arg1) throws  SQLException, IOException
	{
		boolean handled = false;

		if(ACTION_PUSHCCPROCEDURE.equals(p.getAction()))
		{
			try
			{
				Gson gson = new Gson();

				Type arrayCcType = new TypeToken<ArrayList<CandidateCaseProcedure>>(){}.getType();
				ArrayList<CandidateCaseProcedure> candidatecaseprocedures = gson.fromJson(p.getData(),arrayCcType);

				for(CandidateCaseProcedure ccp : candidatecaseprocedures)
				{
					CandidateCaseProcedure.addCandidateCaseProcedure(ccp, p.getSession());
				}
			}
			catch(JsonSyntaxException ex)
			{
				ex.printStackTrace();

				arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
			}

			handled = true;
		}
		else if(ACTION_PULLCCPROCEDURE.equals(p.getAction()))
		{
			ObstrepSession os = DeviceSession.instance.getSession(p.getSession());

			int operatorid = os.getRefId();

			ArrayList<CandidateCaseProcedure> cases = CandidateCaseProcedure.getCandidateCaseProcedures(operatorid,p.getSession(), p.getTime());

			Gson gson = new Gson();
			String result = gson.toJson(cases);

			arg1.setCharacterEncoding("UTF-8");
			arg1.setContentType("application/json");

			PrintWriter pw = new PrintWriter(arg1.getOutputStream());

			pw.print(result);
			pw.flush();

			handled = true;
		}
		else if(ACTION_PULLCASEPROCEDURES.equals(p.getAction()))
		{
			ArrayList<CaseProcedure> cases = CaseProcedure.getCaseProcedures();

			Gson gson = new Gson();
			String result = gson.toJson(cases);

			arg1.setCharacterEncoding("UTF-8");
			arg1.setContentType("application/json");

			PrintWriter pw = new PrintWriter(arg1.getOutputStream());

			pw.print(result);
			pw.flush();

			handled = true;
		}

		return handled;
	}
}
