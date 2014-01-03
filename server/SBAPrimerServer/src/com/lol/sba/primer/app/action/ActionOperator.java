package com.lol.sba.primer.app.action;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import com.ll.obstrep.session.DeviceSession;
import com.ll.obstrep.value.ObstrepSession;
import com.ll.obstrep.value.Operator;
import com.ll.obstrep.value.ObstrepSession.SessionType;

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
				operators = Operator.getOperators(osession.getRefId());
			}
			else
			{
				operators = Operator.getOperators(Operator.getHospitalId(osession.getRefId()));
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
