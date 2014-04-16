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
import com.lol.sba.primer.app.db.value.CandidateCaseHead;
import com.lol.sba.primer.app.db.value.CaseHead;
import com.lol.sba.primer.app.db.value.ObstrepSession;
import com.lol.sba.primer.app.misc.DeviceSession;

public class ActionCaseHead {

	public static final String ACTION_PULLCASEHEADS = "pullcaseheads"; //pullcases"; 		//done
	public static final String ACTION_PULLCCHEAD = "pullcchead";							//done
	public static final String ACTION_PUSHCCHEAD = "pushcchead";// "pushcc";  				//done
	
	public static boolean handleAction(DefaultParams p, HttpServletResponse arg1) throws  SQLException, IOException
	{
		boolean handled = false;
		
		if(ACTION_PUSHCCHEAD.equals(p.getAction()) && p.getData() != null)
		{	
			try
			{
				Gson gson = new Gson();

				Type arrayCcType = new TypeToken<ArrayList<CandidateCaseHead>>(){}.getType();
				ArrayList<CandidateCaseHead> ccases = gson.fromJson(p.getData(),arrayCcType);
				
				for(CandidateCaseHead cc : ccases)
				{
//					CandidateCaseHead.addCandidateCaseHead(cc, p.getSession());
					cc.setDevicesessionguid(p.getSession());
				}
				
				DatabaseWriter.save(ccases);
			}
			catch(JsonSyntaxException ex)
			{
				ex.printStackTrace();

				arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
			}
			handled = true;
		}
		else if(ACTION_PULLCCHEAD.equals(p.getAction()))
		{
			ObstrepSession os = DeviceSession.instance.getSession(p.getSession());
			
			int operatorid = os.getRefId();
			
//			ArrayList<CandidateCaseHead> cases = CandidateCaseHead.getCandidateCases(operatorid, p.getSession(), p.getTime());
			
			ArrayList<CandidateCaseHead> cases = DatabaseReader.readMulti(CandidateCaseHead.getByOperatorExcludeDeviceThenAfter(operatorid, p.getSession(), p.getTime()));

			Gson gson = new Gson();
			String result = gson.toJson(cases);

			arg1.setCharacterEncoding("UTF-8");
			arg1.setContentType("application/json");

			PrintWriter pw = new PrintWriter(arg1.getOutputStream());

			pw.print(result);
			pw.flush();

			handled = true;
		}
		else if(ACTION_PULLCASEHEADS.equals(p.getAction()))
		{
//			ArrayList<CaseHead> cases = CaseHead.getCaseHeads();
			
			ArrayList<CaseHead> cases = DatabaseReader.readMulti(CaseHead.getReadAll());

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
