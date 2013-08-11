package com.ll.obsquiz.tools;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

import com.ll.obsquiz.value.Question;
import com.ll.obsquiz.value.QuestionAnswer;
import com.ll.obsquiz.value.QuestionOption;
import com.ll.obsquiz.value.Quiz;

public class SaveHandler {

	/*
	 * Param: option1-3
Value: Kjenner etter ører
Param: option1-0
Value: Følge sømmene ut fra fontanellen
Param: option1-1
Value: Følge pilsømmen posteriort for å finne den andre fontanellen
Param: answer1-1
Value: true
Param: option1-2
Value: Kjenner etter øyne
Param: deploygroup
Value: on

Param: explanation
Value: Det er (nesten) alltid lettest å vurdere baktil, fordi det er mer plass. Det er i tillegg som regel mindre ubehagelig for kvinnen. Det beste er derfor å ha som hovedregel at man etter å ha identifisert pilsøm (eller konkludert med at man ikke finner pilsømmen), går baktil og leter etter landemerker der.
Param: question
Value: P0, grav adipositas. Det er full åpning, og du tilkalles for å vurdere fosterhodets stilling. Du klarer ikke å kjenne hvor ryggen ligger ved abdominal palpasjon. Det er også vanskelig å vurdere 5/5, men du synes du kjenner ⅗ av hodet. Du palperer en fontanelle kl 1, vanskelig å kjenne om det er store eller lille.
 Hva er det første du bør gjøre her for å øke treffsikkerheten palpatorisk?
Param: enablegroup
Value: on

	 */

	public static String save(HttpServletRequest req) throws IOException, SQLException
	{
		Quiz quiz = new Quiz();
		Question question = null;
		List<QuestionOption> opts = null;
		List<QuestionAnswer> ans = null;

		//		Enumeration<String> params = req.getParameterNames();
		Map<String, String[]> params = req.getParameterMap();

		/*
		 * Quiz part
		 */
		assertParams(params, "quizid", "quizname", "enablegroup" );
		quiz.setQuizid(Integer.parseInt(params.get("quizid")[0]));
		quiz.setName(params.get("quizname")[0]);
		quiz.setDeployed(false);//we do this because this we check this later
		quiz.setEnabled(params.get("enablegroup")[0].equals("enable"));

		if(params.size()>6)
		{
			/*
			 * Question part
			 */
			assertParams(params, "questionid","question","explanation");
			question = new Question();
			question.setQuestionid(Integer.parseInt(params.get("questionid")[0]));
			question.setQuizid(Integer.parseInt(params.get("quizid")[0]));
			question.setCindex(0);
			question.setExplanation(params.get("explanation")[0]);
			question.setQtext(params.get("question")[0]);


			Object [] optans = resolveOptions(params);
			opts = (List<QuestionOption>)optans[0];
			for(QuestionOption qo : opts)
			{
				System.err.println(qo.getOptionid() + ": " + qo.getOtext());
			}
			ans = (List<QuestionAnswer>)optans[1]; 

		}

		ArrayList<Quiz> qsFromDb = Quiz.getQuiz(quiz.getQuizid());
		if(qsFromDb.size()>0)
		{
			//We are gonne do an update
			Quiz qFromDb = qsFromDb.get(0);
			//If deployed then just update enable and return. 
			if(qFromDb.isDeployed())
			{
				qFromDb.setEnabled(quiz.isEnabled());
				Quiz.save(qFromDb);
				return "quizid:" + quiz.getQuizid();
			}
			else
			{
				assertParams(params,  "deploygroup");
				qFromDb.setDeployed(params.get("deploygroup")[0].equals("deploy"));
				qFromDb.setName(quiz.getName());
				qFromDb.setEnabled(quiz.isEnabled());
				Quiz.save(qFromDb);
				quiz = qFromDb;
			}	
		}
		else
		{
			assertParams(params,  "deploygroup");
			//We are creating a new one
			quiz.setQuizid(-1);
			if(opts==null || opts.size() == 0)
			{
				//If this is the case then we won't allow to deploy it-- whats the point?
				quiz.setDeployed(false);
			}
			Quiz.save(quiz);
		}

		//We now have an updated Quiz in the database,
		//Lets add the Question if any
		if(question != null)
		{
			int newCindex = 1;
			ArrayList<Question> qusFromDb = Question.getQuizQuestions(quiz.getQuizid());
			for(Question quFromDb : qusFromDb)
			{
				if(quFromDb.getQuestionid() == question.getQuestionid())
				{
					newCindex = quFromDb.getCindex();
					break;
				}
				else if(quFromDb.getCindex()>=newCindex)
				{
					newCindex = quFromDb.getCindex() +1;
				}
			}

			question.setQuizid(quiz.getQuizid());
			question.setCindex(newCindex);
//			System.err.println("Saving question: " + question.getQuestionid());
			Question.save(question);
//			System.err.println("Saved: " + question.getQuestionid());

			/*
			 * Setting the correcy amount of Questions for a quiz
			 */
			quiz.setNumquestions(Question.getQuizQuestions(quiz.getQuizid()).size());
			Quiz.save(quiz);
			
			ArrayList<QuestionOption> qosFromDb = QuestionOption.getQuestionOptionsByQuestion(question.getQuestionid());
			HashMap<Integer, QuestionOption> qosMap = new HashMap<Integer, QuestionOption>();
			ArrayList<QuestionAnswer> qasFromDb = QuestionAnswer.getQuestionAnswersByQuestion(question.getQuestionid());
			

			int nextOptionId = 0;

		
			
			/**
			 * todo: In the future when deleting an option, 
			 * we must run through every answer an update answer_id
			 * with the correct option_id, this is because answer_id in 
			 * reality is the index of the option
			 */
			
			/*
			 * Doing two things here:
			 * Finding the next optio id, and
			 * Mapping the QuestionOptions from db.
			 */
			for(QuestionOption qoFromDb : qosFromDb)
			{
				if(qoFromDb.getOptionid()>=nextOptionId)
				{
					nextOptionId = qoFromDb.getOptionid() + 1;
				}
				qosMap.put(qoFromDb.getOptionid(), qoFromDb);
			}


			//This map will hold the provided Answers, if there are Answers in
			//the database not found in this map we will remove them.
			HashMap<Integer, QuestionAnswer> qasMap = new HashMap<Integer, QuestionAnswer>();

			//Saving the options
			for(QuestionOption qo : opts)
			{
				qo.setQuestionid(question.getQuestionid());

				if(!qosMap.containsKey(qo.getOptionid()))
				{
					//This is a new option

					//Is this a answer
					for(QuestionAnswer qa: ans)
					{
						if(qa.getAnswerid() == qo.getOptionid())
						{
							qa.setQuestionid(question.getQuestionid());
							qa.setAnswerid(nextOptionId);
							qasMap.put(qa.getAnswerid(), qa);
							QuestionAnswer.save(qa);
							break;
						}
					}

					qo.setOptionid(nextOptionId);

					nextOptionId++;
				}
				else
				{
					//Is this a answer
					for(QuestionAnswer qa: ans)
					{
						if(qa.getAnswerid() == qo.getOptionid())
						{
							qa.setQuestionid(question.getQuestionid());
							qasMap.put(qa.getAnswerid(), qa);
							QuestionAnswer.save(qa);
							break;
						}
					}
				}

				QuestionOption.save(qo);
			}
			
			//Removing answer that no longer is regarded as answer
			for(QuestionAnswer qa : qasFromDb)
			{
				if(!qasMap.containsKey(qa.getAnswerid()))
				{
					QuestionAnswer.remove(qa);
				}
			}
		}

		String res = "quizid:" + quiz.getQuizid();

		if(question!=null)
		{
			res+="ZZZquestionid:" + question.getQuestionid();
		}

		return res;
	}

	private static void assertParams(Map<String, String []> params, String ... expected) throws IOException
	{
		for(String expect : expected)
		{
			if(!params.containsKey(expect))
			{
				throw new IOException("Missing param: " + expect);
			}
		}
	}
	private static Object [] resolveOptions(Map<String, String []> params)
	{
		Map<Integer, QuestionOption> optionid = new HashMap<Integer, QuestionOption>();

		ArrayList<QuestionOption> o = new ArrayList<QuestionOption>();
		ArrayList<QuestionAnswer> a = new ArrayList<QuestionAnswer>();

		for(String key : params.keySet())
		{
			if(key.startsWith("option"))
			{
				QuestionOption qo = new QuestionOption();
				int [] ids = resolveKey("option", key);
				qo.setQuestionid(ids[0]);
				qo.setOptionid(ids[1]);
				qo.setOtext(params.get(key)[0]);
				optionid.put(qo.getOptionid(), qo);
				o.add(qo);
			}
		}

		for(String key : params.keySet())
		{
			if(key.startsWith("answer"))
			{
				QuestionAnswer qa = new QuestionAnswer();
				int [] ids = resolveKey("answer", key);
				qa.setQuestionid(ids[0]);
				qa.setAnswerid(ids[1]);
				if(!optionid.containsKey(qa.getAnswerid()))
				{
					System.err.println("SaveHandler: No such optionid " + qa.getAnswerid());
				}
				else
				{
					a.add(qa);
				}
			}
		}
		
		Collections.sort(o, new Comparator<QuestionOption>() {

			@Override
			public int compare(QuestionOption o1, QuestionOption o2) {

				return Math.abs(o1.getOptionid()) - Math.abs(o2.getOptionid());
			}
		
			
		});

		return new Object[]{o,a};
	}

	private static int[] resolveKey(String type, String value)
	{
		int [] ids = new int[2];
		String strip = value.replaceFirst(type, "");
		String []vals = strip.split("ZZZ");
		ids[0] = Integer.parseInt(vals[0]);
		ids[1] = Integer.parseInt(vals[1]);
		return ids;
	}
	
	public static void main(String [] args)
	{
		ArrayList<QuestionOption> qos = new ArrayList<QuestionOption>();
		
		QuestionOption qo;
		
		int optionid = -5;
		
		for(int i = optionid; i<=0; i++)
		{
			qo = new QuestionOption();
			qo.setOptionid(i);
			qo.setOtext("" + i);
			System.err.println("Adding: " + i);
			qos.add(qo);
		}
		
		Collections.sort(qos, new Comparator<QuestionOption>() {

			@Override
			public int compare(QuestionOption o1, QuestionOption o2) {

				return Math.abs(o1.getOptionid()) - Math.abs(o2.getOptionid());
			}
		
			
		});
		
		for(QuestionOption q: qos)
		{
			System.err.println(q.getOptionid());
		}
	}
}
