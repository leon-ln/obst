package com.lol.sba.quiz.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.lol.sba.db.util.Read;
import com.lol.sba.db.util.value.Value;
import com.lol.sba.db.util.value.ValueUniqueKey;


public class QuestionAnswer implements Value<QuestionAnswer>{

	private static final String INSERT = "INSERT INTO QuestionAnswer(question_id, answer_id) values(?,?) " +
			  								"ON DUPLICATE KEY UPDATE answer_id=answer_id";
	
	private int questionid;
	private int answerid;

	public QuestionAnswer(ResultSet rs) throws SQLException
	{
		this.answerid = rs.getInt("answer_id");
    	this.questionid = rs.getInt("question_id");
	}
	
	public int getQuestionid() {
		return questionid;
	}

	public void setQuestionid(int questionid) {
		this.questionid = questionid;
	}

	public int getAnswerid() {
		return answerid;
	}

	public void setAnswerid(int answerid) {
		this.answerid = answerid;
	}

	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(INSERT);

		st.setInt(1, this.getQuestionid());
		st.setInt(2, this.getAnswerid());
		
		return st;
	}

	@Override
	public PreparedStatement createUpdate(Connection con) throws SQLException 
	{
		return createInsert(con);
	}

	@Override
	public PreparedStatement createDelete(Connection con) throws SQLException 
	{
		throw new SQLException("Not implemented");
	}
	
}
