package com.lol.sba.quiz.common.db.doa;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;

import org.apache.commons.lang.StringEscapeUtils;

import com.lol.sba.quiz.app.db.doa.QuestionOption;
import com.lol.sba.quiz.common.util.ConnectionBuilder;
import com.lol.sba.quiz.common.util.DataBaseSettings;
import com.lol.sba.quiz.common.util.ParseVal;

public class DoaQuestionOption {

	public static ArrayList<QuestionOption> getQuestionOptions(long lastsync, int version, ConnectionBuilder cb) throws SQLException
	{
		ArrayList<QuestionOption> questionoptions = new ArrayList<QuestionOption>();

		PreparedStatement st = null;
		ResultSet rs = null;

		st = cb.prepare("SELECT qo.* FROM QuestionOption as qo, Question as qu, Quiz as q " +
				"WHERE qo.question_id = qu.question_id AND qu.quiz_id = q.quiz_id " +
				"AND q.deployed = 1 AND q.modified > ?" +
				" ORDER BY option_id");

		//            st.setInt(1, mazindex);
		st.setString(1, ParseVal.longToDateString(lastsync));

		rs = st.executeQuery();

		while (rs.next()) 
		{
			QuestionOption qo = new QuestionOption(rs, version);

			questionoptions.add(qo);
		}

		return questionoptions;    
	}

	/**
	 * To be used by ADMIN only
	 * @param questionid
	 * @param cb
	 * @return
	 * @throws SQLException
	 */
	public static ArrayList<QuestionOption> getQuestionOptionsByQuestion(int questionid, ConnectionBuilder cb) throws SQLException
	{
		ArrayList<QuestionOption> questionoptions = new ArrayList<QuestionOption>();

		PreparedStatement st = null;
		ResultSet rs = null;

		st = cb.prepare("SELECT * FROM QuestionOption WHERE question_id =  ?  ORDER BY option_id");

		st.setInt(1, questionid);

		rs = st.executeQuery();

		while (rs.next()) 
		{
			QuestionOption qo = new QuestionOption(rs, 0);

			questionoptions.add(qo);
		}

		return questionoptions;    
	}

	/**
	 * To be used by ADMIN only
	 * @param qo
	 * @param cb
	 * @throws SQLException
	 */
	public static void save(QuestionOption qo, ConnectionBuilder cb) throws SQLException
	{
		PreparedStatement st = null;

		st = cb.prepare("INSERT INTO QuestionOption(question_id, option_id, otext) values(?,?,?) " +
				"ON DUPLICATE KEY UPDATE otext=VALUES(otext)");

		st.setInt(1, qo.getQuestionid());
		st.setInt(2, qo.getOptionid());
		st.setString(3, qo.getOtext());


		st.execute();


	}

}
