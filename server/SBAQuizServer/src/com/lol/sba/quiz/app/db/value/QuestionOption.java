package com.lol.sba.quiz.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.lol.sba.db.util.Read;
import com.lol.sba.db.util.StatementFactory;
import com.lol.sba.db.util.value.ValueUniqueKey;


public class QuestionOption implements ValueUniqueKey<QuestionOption>{

	private static final String INSERT = "INSERT INTO QuestionOption(question_id, option_id, otext, html) values(?,?,?,?) " +
			  "ON DUPLICATE KEY UPDATE otext=VALUES(otext), html=VALUES(html)";
	
	private static final String DELETE = "DELETE FROM QuestionOption WHERE question_id = ? AND option_id = ?";
	
	private static final String SELECT_BY_UNIQUE = "SELECT * FROM QuestionOption WHERE question_id = ? AND option_ID = ?";
	
	private int questionid;
	private int optionid;
	private String otext;
	private boolean html;

	public QuestionOption(ResultSet rs) throws SQLException
	{
		this.optionid = rs.getInt("option_id");
		this.questionid = rs.getInt("question_id");
		this.otext = rs.getString("otext");
		this.html = rs.getBoolean("html");

		//        boolean html = rs.getBoolean("html");
		//        
		//        if(!html && version == 1)
		//        {
		//        	this.otext = StringEscapeUtils.escapeHtml(this.otext).replaceAll("\\n", "\n<br>");
		//        }
	}

	public int getQuestionid() {
		return questionid;
	}

	public void setQuestionid(int questionid) {
		this.questionid = questionid;
	}

	public int getOptionid() {
		return optionid;
	}

	public void setOptionid(int optionid) {
		this.optionid = optionid;
	}

	public String getOtext() {
		return otext;
	}

	public void setOtext(String otext) {
		this.otext = otext;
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
		PreparedStatement st = con.prepareStatement(INSERT);

		st.setInt(1, this.getQuestionid());
		st.setInt(2, this.getOptionid());
		st.setString(3, this.getOtext());
		st.setBoolean(4, this.isHtml());
		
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
		PreparedStatement st = con.prepareStatement(DELETE);
		
		st.setInt(1, this.questionid);
		st.setInt(2, this.optionid);
		
		return st;
	}

	@Override
	public Read<QuestionOption> getLoadByUnique() 
	{
		return StatementFactory.create(SELECT_BY_UNIQUE, QuestionOption.class, this.questionid, this.optionid);
	}

	@Override
	public void merge(QuestionOption v) 
	{
		this.html = v.html;
		this.optionid = v.optionid;
		this.otext = v.otext;
		this.questionid = v.questionid;

	}



}
