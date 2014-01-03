package com.lol.sba.quiz.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.lol.sba.db.util.value.Value;


public class Quizstate implements Value<Quizstate>{


	private String quizstateguid;
	private int quizid;
	private String userguid;
	private int currentquestionid;
	private long started;
	private long lastactive;
	private long finished;
	private int score;
	private int numquestions;
	private long synced;
	private int version;

	@Override
	public String toString() {
		return "Quizstate [quizstateguid=" + quizstateguid + ", quizid="
				+ quizid + ", userguid=" + userguid + ", currentquestionid="
				+ currentquestionid + ", started=" + started + ", lastactive="
				+ lastactive + ", finished=" + finished + ", score=" + score
				+ ", numquestions=" + numquestions + ", synced=" + synced + "]";
	}

	public String getUserguid() {
		return userguid;
	}

	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(	"INSERT INTO QuizState(quizstate_guid, quiz_id, user_guid, currentquestion_id, started, lastactive, finished, score, numquestions, synced, version) values(?,?,?,?,?,?,?,?,?,?,?) " +
				"ON DUPLICATE KEY UPDATE " +
				"currentquestion_id=VALUES(currentquestion_id), " +
				"lastactive=VALUES(lastactive), " +
				"finished=VALUES(finished), " +
				"score=VALUES(score), " +
				"numquestions=VALUES(numquestions)," +
				"version=VALUES(version), " +
				"synced=?");

		st.setString(1, this.quizstateguid);
		st.setInt(2, this.quizid);
		st.setString(3, this.userguid);
		st.setInt(4, this.currentquestionid);
		st.setLong(5, this.started);
		st.setLong(6, this.lastactive);
		st.setLong(7, this.finished);
		st.setInt(8, this.score);
		st.setInt(9, this.numquestions);
		st.setLong(10, System.currentTimeMillis());
		st.setInt(11, this.version);
		st.setLong(12, System.currentTimeMillis());
		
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
