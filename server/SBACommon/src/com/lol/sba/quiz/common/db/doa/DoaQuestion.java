package com.lol.sba.quiz.common.db.doa;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.lol.sba.quiz.app.db.doa.Question;
import com.lol.sba.quiz.common.util.ConnectionBuilder;
import com.lol.sba.quiz.common.util.ParseVal;

public class DoaQuestion {

	public static List<Question> getQuestions(long lastsync, int version, ConnectionBuilder cb) throws SQLException
	{
		ArrayList<Question> questions = new ArrayList<Question>();

		PreparedStatement st = null;
		ResultSet rs = null;


		st = cb.prepare("SELECT qu.* FROM Question as qu, Quiz as q WHERE qu.quiz_id = q.quiz_id AND q.deployed = 1 AND q.modified > ?");

		//			st.setInt(1, mazindex);
		st.setString(1, ParseVal.longToDateString(lastsync));

		rs = st.executeQuery();

		while (rs.next()) 
		{
			Question qo = new Question(rs, version);

			questions.add(qo);
		}


		return questions;    
	}

	/**
	 * To be used by ADMIN only
	 * @param quizid
	 * @param cb
	 * @return
	 * @throws SQLException
	 */
	public static ArrayList<Question> getQuizQuestions(int quizid, ConnectionBuilder cb) throws SQLException
	{
		ArrayList<Question> questions = new ArrayList<Question>();

		PreparedStatement st = null;
		ResultSet rs = null;

		st = cb.prepare("SELECT * FROM Question WHERE quiz_id =   ?");

		st.setInt(1, quizid);

		rs = st.executeQuery();

		while (rs.next()) 
		{
			Question qo = new Question(rs, 0);

			questions.add(qo);
		}

		return questions;    
	}



	/**
	 * To be used by ADMIN only
	 * @param quizid
	 * @param questionid
	 * @return
	 * @throws SQLException
	 */
	public static ArrayList<Question> getQuestion(int quizid, int questionid, ConnectionBuilder cb) throws SQLException
	{
		ArrayList<Question> questions = new ArrayList<Question>();

		PreparedStatement st = null;
		ResultSet rs = null;

		st = cb.prepare("SELECT * FROM Question WHERE quiz_id =  ? AND question_id = ?");

		st.setInt(1, quizid);
		st.setInt(2, questionid);

		rs = st.executeQuery();

		while (rs.next()) 
		{
			Question qo = new Question(rs, 0);

			questions.add(qo);
		}

		return questions;    
	}

	/**
	 * To be used by ADMIN only
	 * @param question
	 * @throws SQLException
	 */
	public static void save(Question question, ConnectionBuilder cb) throws SQLException
	{
		PreparedStatement st = null;
		ResultSet rs = null;

		if(question.getQuestionid() > 0)
		{
			st = cb.prepare("UPDATE Question set qtext=?, explanation=?, cindex=? WHERE question_id=?", Statement.RETURN_GENERATED_KEYS);	
			st.setString(1, question.getQtext());
			st.setString(2, question.getExplanation());
			st.setInt(3, question.getCindex());
			st.setInt(4, question.getQuestionid());

		}
		else
		{
			st = cb.prepare("INSERT INTO Question(quiz_id, qtext, explanation, cindex) values(?,?,?,?)", Statement.RETURN_GENERATED_KEYS);
			st.setInt(1, question.getQuizid());
			st.setString(2, question.getQtext());
			st.setString(3, question.getExplanation());
			st.setInt(4, question.getCindex());
		}


		st.execute();

		rs = st.getGeneratedKeys();
		if(rs.next())
		{
			question.setQuestionid(rs.getInt(1));
		}

	}


}
