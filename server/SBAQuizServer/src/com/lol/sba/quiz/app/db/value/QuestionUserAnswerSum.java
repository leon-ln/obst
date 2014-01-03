package com.lol.sba.quiz.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.lol.sba.db.util.Read;
import com.lol.sba.db.util.StatementFactory;
import com.lol.sba.db.util.value.ValueUniqueKey;


public class QuestionUserAnswerSum implements ValueUniqueKey<QuestionUserAnswerSum>{

	private static final String INSERT = "INSERT INTO QuestionUserAnswerSum(quizstate_guid, quiz_id, question_id, user_guid, correct, stamp, synced) VALUES(?,?,?,?,?,?,?) " +
			"ON DUPLICATE KEY UPDATE synced=synced, correct=VALUES(correct)";
	
	private static final String SELECT_BY_UNIQUE = "SELECT * FROM QuestionUserAnswerSum WHERE quiz_id = ? AND question_id = ? AND user_guid = ? AND stamp = ?";

	private String quizstateguid;
	private int quizid;
	private int questionid;
	private String userguid;
	private int answer;
	private long stamp;
	private long synced;



	public String getQuizstateguid() {
		return quizstateguid;
	}

	public void setQuizstateguid(String quizstateguid) {
		this.quizstateguid = quizstateguid;
	}

	public int getQuizid() {
		return quizid;
	}

	public void setQuizid(int quizid) {
		this.quizid = quizid;
	}

	public int getQuestionid() {
		return questionid;
	}

	public void setQuestionid(int questionid) {
		this.questionid = questionid;
	}

	public int getAnswer() {
		return answer;
	}

	public void setAnswer(int answer) {
		this.answer = answer;
	}

	public long getStamp() {
		return stamp;
	}

	public void setStamp(long stamp) {
		this.stamp = stamp;
	}

	public long getSynced() {
		return synced;
	}

	public void setSynced(long synced) {
		this.synced = synced;
	}

	public void setUserguid(String userguid) {
		this.userguid = userguid;
	}

	@Override
	public String toString() {
		return "QuestionUserAnswerSum [quizstateguid=" + quizstateguid
				+ ", quizid=" + quizid + ", questionid=" + questionid
				+ ", userguid=" + userguid + ", answer=" + answer + ", stamp="
				+ stamp + ", synced=" + synced + "]";
	}

	public String getUserguid() {
		return userguid;
	}

	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(INSERT);

		st.setString(1, this.quizstateguid);
		st.setInt(2, this.quizid);
		st.setInt(3, this.questionid);
		st.setString(4, this.userguid);
		st.setInt(5, this.answer);
		st.setLong(6, this.stamp);
		st.setLong(7, System.currentTimeMillis());
		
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

	@Override
	public Read<QuestionUserAnswerSum> getLoadByUnique() 
	{
		return StatementFactory.create(SELECT_BY_UNIQUE, QuestionUserAnswerSum.class, this.quizid, this.questionid, this.userguid, this.stamp);
	}

	@Override
	public void merge(QuestionUserAnswerSum v) 
	{
		this.answer = v.answer;
		this.questionid = v.questionid;
		this.quizid = v.quizid;
		this.quizstateguid = v.quizstateguid;
		this.stamp = v.stamp;
		this.synced = v.synced;
		this.userguid = v.userguid;

	}


}
