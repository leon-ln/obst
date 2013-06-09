package com.ll.obsquiz.value;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;

import org.apache.commons.lang.StringEscapeUtils;

import com.ll.obstquiz.setting.DataBaseSettings;
import com.ll.obstquiz.tools.ParseVal;

public class Question {

	/*
	+-------------+---------+------+-----+---------+-------+
	| Field       | Type    | Null | Key | Default | Extra |
	+-------------+---------+------+-----+---------+-------+
	| question_id | int(11) | NO   | PRI | NULL    |       |
	| quiz_id     | int(11) | NO   | MUL | NULL    |       |
	| qtext       | text    | NO   |     | NULL    |       |
	| explanation | text    | NO   |     | NULL    |       |
	| cindex      | int(11) | NO   |     | NULL    |       |
	+-------------+---------+------+-----+---------+-------+
	 */

	private int questionid;
	private int quizid;
	private String qtext;
	private String explanation;
	private int cindex;

	public static ArrayList<Question> getQuestions(long lastsync, int version) throws SQLException
	{
		ArrayList<Question> questions = new ArrayList<Question>();

		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;



		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);

			st = con.prepareStatement("SELECT qu.* FROM Question as qu, Quiz as q WHERE qu.quiz_id = q.quiz_id AND q.deployed = 1 AND q.modified > ?");

//			st.setInt(1, mazindex);
			st.setString(1, ParseVal.longToDateString(lastsync));

			rs = st.executeQuery();

			while (rs.next()) 
			{
				Question qo = new Question();
				qo.questionid = rs.getInt("question_id");
				qo.quizid = rs.getInt("quiz_id");
				qo.qtext = rs.getString("qtext");
				qo.explanation = rs.getString("explanation");
				qo.cindex = rs.getInt("cindex");
				
				boolean html = rs.getBoolean("html");
				
				if(!html && version == 1)
				{
					qo.explanation = StringEscapeUtils.escapeHtml(qo.explanation).replaceAll("\\n", "\n<br>");
					qo.qtext = StringEscapeUtils.escapeHtml(qo.qtext).replaceAll("\\n", "\n<br>");
				}
				
				questions.add(qo);
			}
		} finally {
			try {
				if (rs != null) {
					rs.close();
				}
				if (st != null) {
					st.close();
				}
				if (con != null) {
					con.close();
				}

			} catch (SQLException ex) {
				Logger lgr = Logger.getLogger("");
				lgr.log(Level.WARNING, ex.getMessage(), ex);
			}
		}

		return questions;    
	}

	public static ArrayList<Question> getQuizQuestions(int quizid) throws SQLException
	{
		ArrayList<Question> questions = new ArrayList<Question>();

		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;



		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);

			st = con.prepareStatement("SELECT * FROM Question WHERE quiz_id =   ?");

			st.setInt(1, quizid);

			rs = st.executeQuery();

			while (rs.next()) 
			{
				Question qo = new Question();
				qo.questionid = rs.getInt("question_id");
				qo.quizid = rs.getInt("quiz_id");
				qo.qtext = rs.getString("qtext");
				qo.explanation = rs.getString("explanation");
				qo.cindex = rs.getInt("cindex");
				questions.add(qo);
			}
		} finally {
			try {
				if (rs != null) {
					rs.close();
				}
				if (st != null) {
					st.close();
				}
				if (con != null) {
					con.close();
				}

			} catch (SQLException ex) {
				Logger lgr = Logger.getLogger("");
				lgr.log(Level.WARNING, ex.getMessage(), ex);
			}
		}

		return questions;    
	}



	public static ArrayList<Question> getQuestion(int quizid, int questionid) throws SQLException
	{
		ArrayList<Question> questions = new ArrayList<Question>();

		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;



		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);

			st = con.prepareStatement("SELECT * FROM Question WHERE quiz_id =  ? AND question_id = ?");

			st.setInt(1, quizid);
			st.setInt(2, questionid);

			rs = st.executeQuery();

			while (rs.next()) 
			{
				Question qo = new Question();
				qo.questionid = rs.getInt("question_id");
				qo.quizid = rs.getInt("quiz_id");
				qo.qtext = rs.getString("qtext");
				qo.explanation = rs.getString("explanation");
				qo.cindex = rs.getInt("cindex");
				questions.add(qo);
			}
		} finally {
			try {
				if (rs != null) {
					rs.close();
				}
				if (st != null) {
					st.close();
				}
				if (con != null) {
					con.close();
				}

			} catch (SQLException ex) {
				Logger lgr = Logger.getLogger("");
				lgr.log(Level.WARNING, ex.getMessage(), ex);
			}
		}

		return questions;    
	}

	public static void save(Question question) throws SQLException
	{
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);

			if(question.questionid > 0)
			{
				st = con.prepareStatement("UPDATE Question set qtext=?, explanation=?, cindex=? WHERE question_id=?", Statement.RETURN_GENERATED_KEYS);	
				st.setString(1, question.getQtext());
				st.setString(2, question.getExplanation());
				st.setInt(3, question.getCindex());
				st.setInt(4, question.questionid);

			}
			else
			{
				st = con.prepareStatement("INSERT INTO Question(quiz_id, qtext, explanation, cindex) values(?,?,?,?)", Statement.RETURN_GENERATED_KEYS);
				st.setInt(1, question.getQuizid());
				st.setString(2, question.getQtext());
				st.setString(3, question.getExplanation());
				st.setInt(4, question.getCindex());
			}


			st.execute();

			rs = st.getGeneratedKeys();
			if(rs.next())
			{
//				java.sql.ResultSetMetaData rsmd = rs.getMetaData();
//				for(int i = 1; i <= rsmd.getColumnCount(); i++)
//				{
//					System.err.println(rsmd.getColumnName(i));
//				}
//				String name = rsmd.getColumnName(1);
				question.questionid = rs.getInt(1);
				System.err.println("Setting questionid: " + rs.getInt(1));
				System.err.println("Sat questionid: " + question.questionid);
			}
			


		} 
		finally {
			try {
				if (rs != null)
				{
					rs.close();
				}
				if (st != null) {
					st.close();
				}
				if (con != null) {
					con.close();
				}

			} catch (SQLException ex) {
				Logger lgr = Logger.getLogger("");
				lgr.log(Level.WARNING, ex.getMessage(), ex);
			}
		}
	}

	public int getQuestionid() {
		return questionid;
	}

	public void setQuestionid(int questionid) {
		this.questionid = questionid;
	}

	public int getQuizid() {
		return quizid;
	}

	public void setQuizid(int quizid) {
		this.quizid = quizid;
	}

	public String getQtext() {
		return qtext;
	}

	public void setQtext(String qtext) {
		this.qtext = qtext;
	}

	public String getExplanation() {
		return explanation;
	}

	public void setExplanation(String explanation) {
		this.explanation = explanation;
	}

	public int getCindex() {
		return cindex;
	}

	public void setCindex(int cindex) {
		this.cindex = cindex;
	}

}
