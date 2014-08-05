package com.lol.sba.quiz.common.db.doa;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.lol.sba.quiz.app.db.doa.QuestionAnswer;
import com.lol.sba.quiz.common.util.ConnectionBuilder;
import com.lol.sba.quiz.common.util.DataBaseSettings;
import com.lol.sba.quiz.common.util.ParseVal;

public class DoaQuestionAnswer {

	public static ArrayList<QuestionAnswer> getQuestionAnswers(long lastsync, ConnectionBuilder cb) throws SQLException
	{
		ArrayList<QuestionAnswer> questionanswers = new ArrayList<QuestionAnswer>();

		PreparedStatement st = null;
		ResultSet rs = null;


		st = cb.prepare("SELECT qa.* FROM QuestionAnswer as qa, Question as qu, Quiz as q " +
				"WHERE qa.question_id = qu.question_id AND qu.quiz_id = q.quiz_id " +
				"AND q.deployed = 1 AND q.modified > ?");

		//            st.setInt(1, mazindex);
		st.setString(1, ParseVal.longToDateString(lastsync));

		rs = st.executeQuery();

		while (rs.next()) 
		{
			QuestionAnswer qo = new QuestionAnswer(rs);

			questionanswers.add(qo);
		}

		return questionanswers;    
	}

	/**
	 * To be used by ADMIN only
	 * @param questionid
	 * @return
	 * @throws SQLException
	 */
	public static ArrayList<QuestionAnswer> getQuestionAnswersByQuestion(int questionid, ConnectionBuilder cb) throws SQLException
	{
		ArrayList<QuestionAnswer> questionanswers = new ArrayList<QuestionAnswer>();

		PreparedStatement st = null;
		ResultSet rs = null;

		st = cb.prepare("SELECT * FROM QuestionAnswer WHERE question_id =  ?");

		st.setInt(1, questionid);

		rs = st.executeQuery();

		while (rs.next()) 
		{
			QuestionAnswer qo = new QuestionAnswer(rs);

			questionanswers.add(qo);
		}

		return questionanswers;    
	}

	/**
	 * To be used by ADMIN only
	 * @param qa
	 * @throws SQLException
	 */
	public static void save(QuestionAnswer qa, ConnectionBuilder cb) throws SQLException
	{
		PreparedStatement st = null;

		st = cb.prepare("INSERT INTO QuestionAnswer(question_id, answer_id) values(?,?) " +
				"ON DUPLICATE KEY UPDATE answer_id=answer_id");

		st.setInt(1, qa.getQuestionid());
		st.setInt(2, qa.getAnswerid());

		st.execute();

	}

	/**
	 * To be used by ADMIN only
	 * @param qa
	 * @throws SQLException
	 */
	public static void remove(QuestionAnswer qa, ConnectionBuilder cb) throws SQLException
	{
		PreparedStatement st = null;
		ResultSet rs = null;

		st = cb.prepare("DELETE FROM QuestionAnswer WHERE question_id = ? AND answer_id = ?");

		st.setInt(1, qa.getQuestionid());
		st.setInt(2, qa.getAnswerid());


		st.execute();
	}



}
