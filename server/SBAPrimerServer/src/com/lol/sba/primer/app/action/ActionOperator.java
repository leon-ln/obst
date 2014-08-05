package com.lol.sba.primer.app.action;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import com.lol.sba.db.util.DatabaseReader;
import com.lol.sba.primer.app.db.value.ObstrepSession;
import com.lol.sba.primer.app.db.value.ObstrepSession.SessionType;
import com.lol.sba.primer.app.db.value.Operator;
import com.lol.sba.primer.app.misc.DeviceSession;

public class ActionOperator {

	public static final String ACTION_PULLOPERATORS = "pulloperators"; 
	
	public static boolean handleAction(DefaultParams p, HttpServletResponse arg1) throws  SQLException, IOException
	{
		boolean handled = false;
		
		if(ACTION_PULLOPERATORS.equals(p.getAction()))
		{
			ObstrepSession osession = DeviceSession.instance.getSession(p.getSession());

			ArrayList<Operator> operators = null;

			if(osession.getSessionType() == SessionType.HOSPITAL)
			{
//				operators = Operator.getOperators(osession.getRefId());
				operators = DatabaseReader.readMulti(Operator.getReadByHospital(osession.getRefId()));
			}
			else
			{
//				operators = Operator.getOperators(Operator.getHospitalId(osession.getRefId()));
				operators = DatabaseReader.readMulti(Operator.getReadById(osession.getRefId()));
			}


			Gson gson = new Gson();
			String result = gson.toJson(operators);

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
