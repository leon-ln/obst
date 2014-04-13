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
import com.lol.sba.db.util.DatabaseReader;
import com.lol.sba.db.util.DatabaseWriter;
import com.lol.sba.primer.app.db.value.CandidateCaseProcedureGlobal;
import com.lol.sba.primer.app.db.value.ObstrepSession;
import com.lol.sba.primer.app.misc.DeviceSession;

public class ActionCaseProcedureGlobal {
	
	public static final String ACTION_PUSHCCPROCEDUREGLOBAL = "pushccprocedureglobal";		//done
	public static final String ACTION_PULLCCPROCEDUREGLOBAL = "pullccprocedureglobal";		//done

	public static boolean handleAction(DefaultParams p, HttpServletResponse arg1) throws  SQLException, IOException
	{
		boolean handled = false;
		
		if(ACTION_PUSHCCPROCEDUREGLOBAL.equals(p.getAction()))
		{
			try
			{
				Gson gson = new Gson();

				Type arrayCcType = new TypeToken<ArrayList<CandidateCaseProcedureGlobal>>(){}.getType();
				ArrayList<CandidateCaseProcedureGlobal> candidatecaseprocedureglobals = gson.fromJson(p.getData(),arrayCcType);

//				for(CandidateCaseProcedureGlobal ccpg : candidatecaseprocedureglobals)
//				{
//					CandidateCaseProcedureGlobal.addCandidateCaseProcedure(ccpg);
//				}
				
				DatabaseWriter.save(candidatecaseprocedureglobals);
			}
			catch(JsonSyntaxException ex)
			{
				ex.printStackTrace();

				arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
			}
			
			handled = true;
		}
		else if(ACTION_PULLCCPROCEDUREGLOBAL.equals(p.getAction()))
		{
			ObstrepSession os = DeviceSession.instance.getSession(p.getSession());

			int operatorid = os.getRefId();
			
//			ArrayList<CandidateCaseProcedureGlobal> cases = CandidateCaseProcedureGlobal.getCandidateCaseProcedureGlobals(operatorid, p.getSession(), p.getTime());

			ArrayList<CandidateCaseProcedureGlobal> cases = DatabaseReader.readMulti(CandidateCaseProcedureGlobal.getByOperatorExcludeDeviceThenAfter(operatorid, p.getSession(), p.getTime()));
			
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
