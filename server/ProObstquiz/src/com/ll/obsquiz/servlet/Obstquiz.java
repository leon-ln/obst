//package com.ll.obsquiz.servlet;
//
//import java.io.IOException;
//import java.io.PrintWriter;
//import java.lang.reflect.Type;
//import java.sql.SQLException;
//import java.util.ArrayList;
//
//import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.HttpServlet;
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.http.HttpServletResponse;
//import javax.servlet.http.HttpSession;
//
//import com.google.gson.Gson;
//import com.google.gson.JsonSyntaxException;
//import com.google.gson.reflect.TypeToken;
//import com.ll.obsquiz.value.CurrentUser;
//import com.ll.obsquiz.value.DeviceSession;
//import com.ll.obsquiz.value.Question;
//import com.ll.obsquiz.value.QuestionAnswer;
//import com.ll.obsquiz.value.QuestionOption;
//import com.ll.obsquiz.value.QuestionUserAnswer;
//import com.ll.obsquiz.value.QuestionUserAnswerSum;
//import com.ll.obsquiz.value.Quiz;
//import com.ll.obsquiz.value.Quizstate;
//import com.ll.obstquiz.tools.ParseVal;
//
////@WebServlet(name="obsquiz", urlPatterns={"/obstquiz.ap"}, loadOnStartup=1)
//public class Obstquiz extends HttpServlet
//{
//	static
//	{
//		try 
//		{
//			Class.forName ("com.mysql.jdbc.Driver").newInstance ();
//		} 
//		catch (InstantiationException e) 
//		{
//			e.printStackTrace();
//		} 
//		catch (IllegalAccessException e) 
//		{
//			e.printStackTrace();
//		} 
//		catch (ClassNotFoundException e) 
//		{
//			e.printStackTrace();
//		}
//	}
//
//	public static final String ACTION = "action";
//
//	public static final String ACTION_LOGIN = "login";
//
//	public static final String ACTION_PUSHQUIZSTATE = "pushquizstate";
//
//	public static final String ACTION_PULLQUIZ = "pullquiz";
//	public static final String ACTION_PULLQUIZES = "pullquizes";
//
//	public static final String ACTION_PUSHUSERANSWERS = "pushuseranswer";
//
//	public static final String ACTION_PUSHUSERANSWERSUMS = "pushuseranswersums";
//
//	public static final String ACTION_PULLQUESTIONOPTIONS="pullquestionoptions";
//	public static final String ACTION_PULLQUESTIONOPTIONSBYQUESTION="pullquestionoptionsbyquestion";
//
//	public static final String ACTION_PULLQUESTIONANSWERS="pullquestionanswers";
//	public static final String ACTION_PULLQUESTIONANSWERSBYQUESTION="pullquestionanswersbyquestion";
//
//	public static final String ACTION_PULLQUESTIONS="pullquestions";
//	public static final String ACTION_PULLQUESTION="pullquestion";
//
//	public static final String ACTION_PULLQUESTIONSBYQUIZ="pullquestionsbyquiz";
//
//
//	public static final String DATA = "data";
//	public static final String MAXINDEX = "maxindex";
//	public static final String SESSION = "session";
//	public static final String USERNAME = "username";
//	public static final String PASSWORD = "password";
//
//	public static final String ACTION_VALIDATESESSION = "validatesession";
//
//
//	@Override
//	protected void service(HttpServletRequest arg0, HttpServletResponse arg1) throws ServletException, IOException 
//	{
//
//		String action = arg0.getParameter(ACTION);
//		String session = arg0.getParameter(SESSION);
//
//		if(session == null)
//		{
//			HttpSession hses = arg0.getSession(false);
//			if(hses!=null)
//			{
//				CurrentUser cu = (CurrentUser)hses.getAttribute("currentuser");
//				if(cu != null)
//				{
//					session = cu.getSessionData().getSession();
//					
//				}
//			}
//		}
//		arg0.setAttribute(SESSION, session);
//		
//		try
//		{
//			if(ACTION_LOGIN.equals(action))
//			{
//				String username = arg0.getParameter(USERNAME);
//				String password = arg0.getParameter(PASSWORD);
//
//				if(password != null)
//				{
//					CurrentUser currentuser = null;
//
//					if(username != null)
//					{
//						currentuser = DeviceSession.instance.authenticate(username, password);	
//					}
//
//					if(currentuser != null)
//					{
//						HttpSession hses = arg0.getSession(true);
//						hses.setAttribute("currentuser", currentuser);
//						String forward = (String)hses.getAttribute("auth_forward");
//						if(forward != null)
//						{
//							arg0.getRequestDispatcher(forward).forward(arg0, arg1);
//						}
//						else
//						{
//							Gson gson = new Gson();
//							String result = gson.toJson(currentuser.getSessionData());
//
//							arg1.setCharacterEncoding("UTF-8");
//							arg1.setContentType("application/json");
//
//							PrintWriter pw = new PrintWriter(arg1.getOutputStream());
//
//							pw.print(result);
//							pw.flush();
//						}
//					}
//					else
//					{
//						HttpSession hses = arg0.getSession(true);
//						String forward = (String)hses.getAttribute("noauth_forward");
//						if(forward != null)
//						{
//							arg0.getRequestDispatcher(forward).forward(arg0, arg1);
//						}
//						else
//						{
//							arg1.sendError(HttpServletResponse.SC_UNAUTHORIZED);
//						}
//					}
//				}
//				else
//				{
//					arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
//				}
//			}
//			else if(session!=null && ACTION_VALIDATESESSION.equals(action))
//			{
//				if(!DeviceSession.instance.isAuthenticated(session))
//				{
//					arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
//				}
//				else
//				{
//					arg1.setCharacterEncoding("UTF-8");
//					arg1.setContentType("text/html");
//
//					PrintWriter pw = new PrintWriter(arg1.getOutputStream());
//
//					pw.print("ok");
//					pw.flush();
//				}
//			}
//			else if(session!=null && DeviceSession.instance.isAuthenticated(session))
//			{
//				if(ACTION_PULLQUESTIONOPTIONS.equals(action))
//				{
//					int maxindex = resolveMaxIndex(arg0);
//
//					ArrayList<QuestionOption> questionoptions = QuestionOption.getQuestionOptions(maxindex);
//
//					Gson gson = new Gson();
//					String result = gson.toJson(questionoptions);
//
//					arg1.setCharacterEncoding("UTF-8");
//					arg1.setContentType("application/json");
//
//					PrintWriter pw = new PrintWriter(arg1.getOutputStream());
//
//					pw.print(result);
//					pw.flush();
//				}
//				else if(ACTION_PULLQUESTIONOPTIONSBYQUESTION.equals(action))
//				{
//					int questionid = resolveQuestionid(arg0);
//
//					ArrayList<QuestionOption> questionoptions = QuestionOption.getQuestionOptionsByQuestion(questionid);
//
//					Gson gson = new Gson();
//					String result = gson.toJson(questionoptions);
//
//					arg1.setCharacterEncoding("UTF-8");
//					arg1.setContentType("application/json");
//
//					PrintWriter pw = new PrintWriter(arg1.getOutputStream());
//
//					pw.print(result);
//					pw.flush();
//				}
//				else if(ACTION_PULLQUESTIONANSWERS.equals(action))
//				{
//					int maxindex = resolveMaxIndex(arg0);
//
//					ArrayList<QuestionAnswer> questionanswers = QuestionAnswer.getQuestionAnswers(maxindex);
//
//					Gson gson = new Gson();
//					String result = gson.toJson(questionanswers);
//
//					arg1.setCharacterEncoding("UTF-8");
//					arg1.setContentType("application/json");
//
//					PrintWriter pw = new PrintWriter(arg1.getOutputStream());
//
//					pw.print(result);
//					pw.flush();
//				}
//				else if(ACTION_PULLQUESTIONANSWERSBYQUESTION.equals(action))
//				{
//					int questionid = resolveQuestionid(arg0);
//
//					ArrayList<QuestionAnswer> questionanswers = QuestionAnswer.getQuestionAnswersByQuestion(questionid);
//
//					Gson gson = new Gson();
//					String result = gson.toJson(questionanswers);
//
//					arg1.setCharacterEncoding("UTF-8");
//					arg1.setContentType("application/json");
//
//					PrintWriter pw = new PrintWriter(arg1.getOutputStream());
//
//					pw.print(result);
//					pw.flush();
//				}
//				else if(ACTION_PULLQUESTIONS.equals(action))
//				{
//					int maxindex = resolveMaxIndex(arg0);
//
//					ArrayList<Question> questions = Question.getQuestions(maxindex);
//
//					Gson gson = new Gson();
//					String result = gson.toJson(questions);
//
//					arg1.setCharacterEncoding("UTF-8");
//					arg1.setContentType("application/json");
//
//					PrintWriter pw = new PrintWriter(arg1.getOutputStream());
//
//					pw.print(result);
//					pw.flush();
//				}
//				else if(ACTION_PULLQUESTION.equals(action))
//				{
//					int quizid = resolveQuizid(arg0);
//					int questionid = resolveQuestionid(arg0);
//
//					ArrayList<Question> questions = Question.getQuestion(quizid, questionid);
//
//					Gson gson = new Gson();
//					String result = gson.toJson(questions);
//
//					arg1.setCharacterEncoding("UTF-8");
//					arg1.setContentType("application/json");
//
//					PrintWriter pw = new PrintWriter(arg1.getOutputStream());
//
//					pw.print(result);
//					pw.flush();
//				}
//				else if(ACTION_PULLQUESTIONS.equals(action))
//				{
//					int maxindex = resolveMaxIndex(arg0);
//
//					ArrayList<Question> questions = Question.getQuestions(maxindex);
//
//					Gson gson = new Gson();
//					String result = gson.toJson(questions);
//
//					arg1.setCharacterEncoding("UTF-8");
//					arg1.setContentType("application/json");
//
//					PrintWriter pw = new PrintWriter(arg1.getOutputStream());
//
//					pw.print(result);
//					pw.flush();
//				}
//				else if(ACTION_PULLQUESTIONSBYQUIZ.equals(action))
//				{
//					int quizid = resolveQuizid(arg0);
//
//					ArrayList<Question> questions = Question.getQuizQuestions(quizid);
//
//					Gson gson = new Gson();
//					String result = gson.toJson(questions);
//
//					arg1.setCharacterEncoding("UTF-8");
//					arg1.setContentType("application/json");
//
//					PrintWriter pw = new PrintWriter(arg1.getOutputStream());
//
//					pw.print(result);
//					pw.flush();
//				}
//				else if(ACTION_PULLQUIZ.equals(action))
//				{
//					int quizid = resolveQuizid(arg0);
//
//					ArrayList<Quiz> questions = Quiz.getQuiz(quizid);
//
//					Gson gson = new Gson();
//					String result = gson.toJson(questions);
//
//					arg1.setCharacterEncoding("UTF-8");
//					arg1.setContentType("application/json");
//
//					PrintWriter pw = new PrintWriter(arg1.getOutputStream());
//
//					pw.print(result);
//					pw.flush();
//				}
//				else if(ACTION_PULLQUIZES.equals(action))
//				{
//					HttpSession hses = arg0.getSession(false);
//
//					CurrentUser cu = (CurrentUser)hses.getAttribute("currentuser");
//
//					ArrayList<Quiz> questions = Quiz.getQuizes(cu.isSuper(),0);
//
//					Gson gson = new Gson();
//					String result = gson.toJson(questions);
//
//					arg1.setCharacterEncoding("UTF-8");
//					arg1.setContentType("application/json");
//
//					PrintWriter pw = new PrintWriter(arg1.getOutputStream());
//
//					pw.print(result);
//					pw.flush();
//				}
//				else if(ACTION_PUSHQUIZSTATE.equals(action))
//				{
//					try
//					{
//						String data = arg0.getParameter(DATA);
//
//						Gson gson = new Gson();
//
//						Type arrayCcType = new TypeToken<ArrayList<Quizstate>>(){}.getType();
//						ArrayList<Quizstate> quizstates = gson.fromJson(data,arrayCcType);
//
//						for(Quizstate quizstate : quizstates)
//						{
//							Quizstate.addQuizstates(quizstate);
//						}
//					}
//					catch(JsonSyntaxException ex)
//					{
//						ex.printStackTrace();
//
//						arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
//					}
//				}
//				else if(ACTION_PUSHUSERANSWERS.equals(action))
//				{
//					try
//					{
//						String data = arg0.getParameter(DATA);
//
//						Gson gson = new Gson();
//
//						Type arrayCcType = new TypeToken<ArrayList<QuestionUserAnswer>>(){}.getType();
//						ArrayList<QuestionUserAnswer> questionuseranswers = gson.fromJson(data,arrayCcType);
//
//						for(QuestionUserAnswer questionuseranswer : questionuseranswers)
//						{
//							QuestionUserAnswer.addQuestionUserAnswer(questionuseranswer);
//						}
//					}
//					catch(JsonSyntaxException ex)
//					{
//						ex.printStackTrace();
//
//						arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
//					}
//				}
//				else if(ACTION_PUSHUSERANSWERSUMS.equals(action))
//				{
//					try
//					{
//						String data = arg0.getParameter(DATA);
//
//						Gson gson = new Gson();
//
//						Type arrayCcType = new TypeToken<ArrayList<QuestionUserAnswerSum>>(){}.getType();
//						ArrayList<QuestionUserAnswerSum> questionuseranswers = gson.fromJson(data,arrayCcType);
//
//						for(QuestionUserAnswerSum questionuseranswer : questionuseranswers)
//						{
//							QuestionUserAnswerSum.addQuestionUserAnswer(questionuseranswer);
//						}
//					}
//					catch(JsonSyntaxException ex)
//					{
//						ex.printStackTrace();
//
//						arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
//					}
//				}
//				else
//				{
//					arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
//				}
//			}
//			else
//			{
//				arg1.sendError(HttpServletResponse.SC_UNAUTHORIZED);
//			}
//		}
//		catch(SQLException ex)
//		{
//			ex.printStackTrace();
//			arg1.sendError(HttpServletResponse.SC_BAD_REQUEST);
//		}
//
//		//		Enumeration params = arg0.getParameterNames();
//		//
//		//		while(params.hasMoreElements())
//		//		{
//		//			String param = (String)params.nextElement();
//		//
//		//			System.err.println("\nParam: " + param);
//		//			System.err.println("Value: " + arg0.getParameter(param));
//		//
//		//		}
//	}
//
//
//
//	private static int resolveMaxIndex(HttpServletRequest req) throws SQLException, ServletException
//	{
//		return ParseVal.resolveInt(req, MAXINDEX);
//	}
//	private static int resolveQuizid(HttpServletRequest req) throws SQLException, ServletException
//	{
//		return ParseVal.resolveInt(req, "quizid");
//	}
//	private static int resolveQuestionid(HttpServletRequest req) throws SQLException, ServletException
//	{
//		return ParseVal.resolveInt(req, "questionid");
//	}
//
//
//}
