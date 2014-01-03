package com.lol.sba.quiz.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.lol.sba.db.util.value.Value;


public class QuizAvailable implements Value<QuizAvailable>
{
	private static final String INSERT = "INSERT INTO QuizAvailable(quiz_id, user_guid, dateavailable, synced) VALUES(?,?,?,?) " +
			"ON DUPLICATE KEY UPDATE " +
			"dateavailable=VALUES(dateavailable), " +
			"synced=VALUES(synced)";
	
	private int quizid;
	private String userguid;
	private long dateavailable;
	private long synced;


	@Override
	public String toString() {
		return "QuizAvailable [quizid=" + quizid + ", userguid=" + userguid
				+ ", dateavailable=" + dateavailable + ", synced=" + synced
				+ "]";
	}

	public String getUserguid() {
		return userguid;
	}

	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(INSERT);

		st.setInt(1, this.quizid);
		st.setString(2, this.userguid);
		st.setLong(3, this.dateavailable);
		st.setLong(4, System.currentTimeMillis());
		
		return st;
	}

	@Override
	public PreparedStatement createUpdate(Connection con) throws SQLException 
	{
		return this.createInsert(con);
	}

	@Override
	public PreparedStatement createDelete(Connection con) throws SQLException 
	{
		throw new SQLException("Not implemented");
	}


}
