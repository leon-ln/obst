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

				for(QuestionUserAnswer questionuseranswer : questionuseranswers)
				{
					QuestionUserAnswer.addQuestionUserAnswer(questionuseranswer);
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
