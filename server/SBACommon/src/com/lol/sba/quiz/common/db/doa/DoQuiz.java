package com.lol.sba.quiz.common.db.doa;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import com.lol.sba.quiz.app.db.doa.Quiz;
import com.lol.sba.quiz.common.util.ConnectionBuilder;
import com.lol.sba.quiz.common.util.ParseVal;

public class DoQuiz {

	/**
	 * To be used by ADMIN only
	 * @param quiz
	 * @throws SQLException
	 */
	public static void save(Quiz quiz, ConnectionBuilder cb) throws SQLException
	{
		PreparedStatement st = null;
		ResultSet rs = null;

		if(quiz.getQuizid() > 0)
		{
			st = cb.prepare("UPDATE Quiz set deployed=?, enabled=?, name=?, numquestions=? WHERE quiz_id=?");
			st.setInt(5, quiz.getQuizid());
			st.setInt(4, quiz.getNumquestions());

		}
		else
		{
			quiz.setCindex(getNextQuizIndex(cb));

			st = cb.prepare("INSERT INTO Quiz(deployed,enabled,name, cindex, numquestions) values(?,?,?,?,?)", Statement.RETURN_GENERATED_KEYS);
			st.setInt(4, quiz.getCindex());
			st.setInt(5, quiz.getNumquestions());
		}

		st.setBoolean(1, quiz.isDeployed());
		st.setBoolean(2, quiz.isEnabled());
		st.setString(3, quiz.getName());

		st.execute();

		if(quiz.getQuizid() < 1)
		{
			rs = cb.getGeneratedKeys();
			if(rs.next())
			{
				quiz.setQuizid(rs.getInt(1));
			}

		}
	}

	public static ArrayList<Quiz> getQuizes(boolean superuser, long lastSync, ConnectionBuilder cb) throws SQLException
	{
		ArrayList<Quiz> quizes = new ArrayList<Quiz>();

		PreparedStatement st = null;
		ResultSet rs = null;

		if(superuser)
		{
			st = cb.prepare("SELECT * from Quiz");
			rs = cb.executeQuery();

			System.err.println("Super users get quizes");

			while (rs.next()) 
			{
				Quiz q = new Quiz(rs);

				quizes.add(q);
			}
		}
		else
		{
			st = cb.prepare("SELECT q.*, count(qu.quiz_id) as realnumquestions FROM Quiz as q, Question as qu WHERE  q.deployed = ? AND q.modified > ? AND q.quiz_id = qu.quiz_id group by qu.quiz_id");
			st.setBoolean(1, true);
			st.setString(2, ParseVal.longToDateString(lastSync));

			rs = cb.executeQuery();

			System.err.println("Regular users get quizes");


			while (rs.next()) 
			{
				Quiz q = new Quiz(rs);

				quizes.add(q);
			}
		}

		return quizes;    
	}

	/**
	 * To be used by ADMIN only
	 * @param quizid
	 * @return
	 * @throws SQLException
	 */
	public static ArrayList<Quiz> getQuiz(int quizid, ConnectionBuilder cb) throws SQLException
	{
		ArrayList<Quiz> quizes = new ArrayList<Quiz>();

		PreparedStatement st = null;
		ResultSet rs = null;

		st = cb.prepare("SELECT * FROM Quiz WHERE quiz_id = ?");

		st.setInt(1, quizid);

		rs = cb.executeQuery();

		while (rs.next()) 
		{
			Quiz q = new Quiz(rs);

			quizes.add(q);
		}

		return quizes;    
	}

	public static int getNextQuizIndex(ConnectionBuilder cb) throws SQLException
	{
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;


		st = cb.prepare("SELECT MAX(cindex) FROM Quiz");

		rs = st.executeQuery();

		if (rs.next()) 
		{
			return rs.getInt(1) + 1;
		}

		return -1;    
	}

}
