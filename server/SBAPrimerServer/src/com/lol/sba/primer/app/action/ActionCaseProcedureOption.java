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
import com.ll.obstrep.value.CandidateCaseProcedureOption;
import com.ll.obstrep.value.CaseProcedure;
import com.ll.obstrep.value.CaseProcedureOption;
import com.ll.obstrep.value.ObstrepSession;

public class ActionCaseProcedureOption {
	
	public static final String ACTION_PULLCASEPROCEDUREOPTIONS ="pullcaseprocedureoptions";	//done
	public static final String ACTION_PULLCCPROCEDUREOPTION = "pullccprocedureoption";		//done
	public static final String ACTION_PUSHCCPROCEDUREOPTION = "pushccprocedureoption";		//done

	public static boolean handleAction(DefaultParams p, HttpServletResponse arg1) throws  SQLException, IOException
	{
		boolean handled = false;
		
		if(ACTION_PUSHCCPROCEDUREOPTION.equals(p.getAction()))
		{
			try
			{
				Gson gson = new Gson();

				Type arrayCcType = new TypeToken<ArrayList<CandidateCaseProcedureOption>>(){}.getType();
				ArrayList<CandidateCaseProcedureOption> candidatecaseprocedureoptions = gson.fromJson(p.getData(),arrayCcType);

				for(CandidateCaseProcedureOption ccpo : candidatecaseprocedureoptions)
				{
					CandidateCaseProcedureOption.addCandidateCaseProcedureOption(ccpo);
				}
			}
			catch(JsonSyntaxException ex)
			{
				ex.printStackTrace();

				arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
			}
			
			handled = true;
		}
		else if(ACTION_PULLCCPROCEDUREOPTION.equals(p.getAction()))
		{
			ObstrepSession os = DeviceSession.instance.getSession(p.getSession());

			int operatorid = os.getRefId();
			
			ArrayList<CandidateCaseProcedureOption> cases = CandidateCaseProcedureOption.getCandidateCaseProcedureOptions(operatorid, p.getSession(), p.getTime());

			Gson gson = new Gson();
			String result = gson.toJson(cases);

			arg1.setCharacterEncoding("UTF-8");
			arg1.setContentType("application/json");

			PrintWriter pw = new PrintWriter(arg1.getOutputStream());

			pw.print(result);
			pw.flush();
			
			handled = true;
		}
		else if(ACTION_PULLCASEPROCEDUREOPTIONS.equals(p.getAction()))
		{
			ArrayList<CaseProcedureOption> cases = CaseProcedureOption.getCaseProcedureOptions();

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
