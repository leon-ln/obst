package com.lol.sba.quiz.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import com.lol.sba.db.util.value.ValueKey;


public class Question extends ValueKey<Question>{

	private int questionid;
	private int quizid;
	private String qtext;
	private String explanation;
	private int cindex;
	private boolean html;

	public Question(ResultSet rs) throws SQLException
	{
		this.questionid = rs.getInt("question_id");
		this.quizid = rs.getInt("quiz_id");
		this.qtext = rs.getString("qtext");
		this.explanation = rs.getString("explanation");
		this.cindex = rs.getInt("cindex");
		this.html = rs.getBoolean("html");
		
//		boolean html = rs.getBoolean("html");
//		
//		if(!html && version == 1)
//		{
//			this.explanation = StringEscapeUtils.escapeHtml(this.explanation).replaceAll("\\n", "\n<br>");
//			this.qtext = StringEscapeUtils.escapeHtml(this.qtext).replaceAll("\\n", "\n<br>");
//		}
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

	public boolean isHtml() {
		return html;
	}

	public void setHtml(boolean html) {
		this.html = html;
	}

	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement("INSERT INTO Question(quiz_id, qtext, explanation, cindex, html) values(?,?,?,?,?)", Statement.RETURN_GENERATED_KEYS);
		
		st.setInt(1, this.getQuizid());
		st.setString(2, this.getQtext());
		st.setString(3, this.getExplanation());
		st.setInt(4, this.getCindex());
		st.setBoolean(5, this.isHtml());
		
		return st;
	}

	@Override
	public PreparedStatement createUpdate(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement("UPDATE Question set qtext=?, explanation=?, cindex=?, html=? WHERE question_id=?", Statement.RETURN_GENERATED_KEYS);	
		
		st.setString(1, this.getQtext());
		st.setString(2, this.getExplanation());
		st.setInt(3, this.getCindex());
		st.setBoolean(4, this.isHtml());
		st.setInt(5, this.questionid);
		
		return st;
	}

	@Override
	public PreparedStatement createDelete(Connection con) throws SQLException 
	{
		throw new SQLException("Not implemented");
	}
	
	

}
