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
import com.ll.obsquiz.value.QuestionUserAnswer;
import com.ll.obstquiz.handler.Handler;

public class QuestionUserAnswerHandler implements Handler
{
	public static final String ACTION_PUSHUSERANSWERS = "pushuseranswer";

	@Override
	public boolean handle(String action, HttpServletRequest re,	HttpServletResponse resp) throws IOException, SQLException 
	{
		if(ACTION_PUSHUSERANSWERS.equals(action))
		{
			try
			{
				String data = re.getParameter(DATA);

				Gson gson = new Gson();

				Type arrayCcType = new TypeToken<ArrayList<QuestionUserAnswer>>(){}.getType();
				ArrayList<QuestionUserAnswer> questionuseranswers = gson.fromJson(data,arrayCcType);
				
				CurrentUser cu = DeviceSession.instance.getSession((String)re.getAttribute(SESSION));
				
				for(QuestionUserAnswer questionuseranswer : questionuseranswers)
				{
					if(cu.getUserguid().equals(questionuseranswer.getUserguid()))
					{
						QuestionUserAnswer.addQuestionUserAnswer(cu.getUserguid(), questionuseranswer);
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
	
		return new String []{ACTION_PUSHUSERANSWERS};
	}

}
