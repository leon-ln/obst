package com.ll.obsquiz.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.Enumeration;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.ll.obsquiz.tools.SaveHandler;
import com.ll.obsquiz.value.CurrentUser;
import com.ll.obsquiz.value.Quiz;

@WebFilter(filterName="jsps", urlPatterns={"*.jsp"})
public class AdminFilter implements Filter
{

	@Override
	public void destroy() {
		// TODO Auto-generated method stub

	}

	@Override
	public void doFilter(ServletRequest arg0, ServletResponse arg1, FilterChain arg2) throws IOException, ServletException 
	{
		HttpServletRequest req = (HttpServletRequest)arg0;
		
		
		
		
//		try
//		{
//			req.setAttribute("quizes", Quiz.getQuizes());
//		}
//		catch(SQLException ex)
//		{
//			throw new ServletException(ex);
//		}
		
		if(req.getParameter("action") != null)
		{
			req.getRequestDispatcher("/obstquiz.ap").forward(arg0, arg1);
			return;
		}
		
		Enumeration params = arg0.getParameterNames();

		System.err.println("\nCall");

		while(params.hasMoreElements())
		{
			String param = (String)params.nextElement();

			System.err.println("Param: " + param);
			System.err.println("Value: " + arg0.getParameter(param));

		}
		
		HttpSession session = req.getSession(true);
		
		CurrentUser cu = (CurrentUser)session.getAttribute("currentuser");
		
		if(cu == null)
		{
			session.setAttribute("auth_forward", "/admin.jsp");
			session.setAttribute("noauth_forward", "/login.jsp");

			req.getRequestDispatcher("/login.jsp").forward(arg0, arg1);
			return;
		}
		
		if(req.getMethod().equalsIgnoreCase("POST")){
			Enumeration<String> ps = req.getParameterNames();
			while(ps.hasMoreElements())
			{
				String param = (String)ps.nextElement();

				if(param.equals("quizname"))
				{
					try {
						String res = SaveHandler.save(req); 
						if(res != null)
						{
							((HttpServletResponse)arg1).setStatus(HttpServletResponse.SC_OK);
							arg1.setCharacterEncoding("UTF-8");
							arg1.setContentType("text/html");

							PrintWriter pw = new PrintWriter(arg1.getOutputStream());

							pw.print(res);
							pw.flush();
							
						}
					} catch (SQLException e) {
						throw new IOException(e);
					}
					return;
				}
			

			}
	    }
		
		
		
//		String quizid = req.getParameter("quizid");
//		String explanation = req.getParameter("explanation");
//		String question = req.getParameter("question");
//
//		if(explanation!=null)
//		{
//
//			ArrayList<String> answers = new ArrayList<String>();
//			ArrayList<String> options = new ArrayList<String>();
//
//			for(int i = 1; i <= 5; i++)
//			{
//				answers.add(req.getParameter("answer"+i));
//				options.add(req.getParameter("option"+i));
//			}
//
//			//Test
//			System.out.println("---------------------------------");
//			System.out.println("Explanation: " + explanation);
//			System.out.println("Question: " + question);
//
//			for(int i = 0; i < 5; i++)
//			{
//				String option = answers.get(i) + ": " + options.get(i);
//				System.out.println(option);
//			}
//			
////			HttpSession session = ((HttpServletRequest)arg0).getSession(true);
//			AdminValue av = (AdminValue)session.getAttribute("av");
//			if(av == null)
//			{
//				av = new AdminValue();
////				av.quiz
//			}
//		}
		
		
		//		arg0.getServletContext().getRequestDispatcher("/admin.jsp").forward(arg0, arg1);
		arg2.doFilter(arg0, arg1);
	}

	@Override
	public void init(FilterConfig arg0) throws ServletException {
		// TODO Auto-generated method stub

	}

}
