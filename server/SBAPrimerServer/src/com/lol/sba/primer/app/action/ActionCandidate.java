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
import com.lol.sba.primer.app.db.value.Candidate;

public class ActionCandidate {

	public static final String ACTION_PUSHCANDIDATE ="pushcandidates";
	public static final String ACTION_PULLCANDIDATES = "pullcandidates"; 
	
	public static boolean handleAction(DefaultParams p, HttpServletResponse arg1) throws  SQLException, IOException
	{
		boolean handled = false;
		
		if(ACTION_PUSHCANDIDATE.equals(p.getAction()) && p.getData() !=null)
		{
			try
			{
				Gson gson = new Gson();

				Type arrayCcType = new TypeToken<ArrayList<Candidate>>(){}.getType();
				ArrayList<Candidate> candidates = gson.fromJson(p.getData(),arrayCcType);

//				for(Candidate candidate : candidates)
//				{
//					Candidate.addCandidate(candidate);
//				}
				DatabaseWriter.save(candidates);

			}
			catch(JsonSyntaxException ex)
			{
				ex.printStackTrace();

				arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
			}
			
			handled = true;
		}
		else if(ACTION_PULLCANDIDATES.equals(p.getAction()))
		{
			/*
			 * return all the candidates in the database added after the given time stamp
			 */
			try
			{
				Long lastClientUpdate = 0L;//Long.parseLong(arg0.getParameter(TIME));

//				ArrayList<Candidate> candidates = Candidate.getCandidates(lastClientUpdate);
				
				ArrayList<Candidate> candidates = DatabaseReader.readMulti(Candidate.getReadAfterModified(lastClientUpdate));
				
				Gson gson = new Gson();
				String result = gson.toJson(candidates);

				arg1.setCharacterEncoding("UTF-8");
				arg1.setContentType("application/json");

				PrintWriter pw = new PrintWriter(arg1.getOutputStream());

				pw.print(result);
				pw.flush();

			}
			catch(NumberFormatException ex)
			{
				ex.printStackTrace();
			}

			handled = true;
		}
		
		return handled;
	}
}
