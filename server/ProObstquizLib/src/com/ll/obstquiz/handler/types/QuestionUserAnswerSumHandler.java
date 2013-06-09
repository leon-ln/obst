package com.ll.obstquiz.handler.types;

import java.io.IOException;
import java.lang.reflect.Type;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import com.google.gson.JsonSyntaxException;
import com.google.gson.reflect.TypeToken;
import com.ll.obsquiz.value.CurrentUser;
import com.ll.obsquiz.value.DeviceSession;
import com.ll.obsquiz.value.QuestionUserAnswerSum;
import com.ll.obstquiz.handler.Handler;

public class QuestionUserAnswerSumHandler implements Handler
{
	public static final String ACTION_PUSHUSERANSWERSUMS = "pushuseranswersums";


	@Override
	public boolean handle(String action, HttpServletRequest re,	HttpServletResponse resp) throws IOException, SQLException 
	{
		if(ACTION_PUSHUSERANSWERSUMS.equals(action))
		{
			try
			{
				String data = re.getParameter(DATA);

				Gson gson = new Gson();

				Type arrayCcType = new TypeToken<ArrayList<QuestionUserAnswerSum>>(){}.getType();
				ArrayList<QuestionUserAnswerSum> questionuseranswers = gson.fromJson(data,arrayCcType);
				
				CurrentUser cu = DeviceSession.instance.getSession((String)re.getAttribute(SESSION));
				
				for(QuestionUserAnswerSum questionuseranswer : questionuseranswers)
				{
					if(cu.getUserguid().equals(questionuseranswer.getUserguid()))
					{
						QuestionUserAnswerSum.addQuestionUserAnswer(cu.getUserguid(), questionuseranswer);
					}
					else
					{
						System.err.println("Tried to set data with userguid = " + questionuseranswer.getUserguid() + " when userguid on session = " + cu.getUserguid());
						throw new IOException("Bad boy!");
					}
				}
			}
			catch(JsonSyntaxException ex)
			{
				ex.printStackTrace();

				resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
			}
		}
		
		return true;
	}

	@Override
	public String[] actions() 
	{
	
		return new String [] {ACTION_PUSHUSERANSWERSUMS};
	}

}
