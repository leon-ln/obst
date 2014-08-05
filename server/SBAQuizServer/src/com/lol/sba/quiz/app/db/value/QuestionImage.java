package com.lol.sba.quiz.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.lol.sba.db.util.Read;
import com.lol.sba.db.util.StatementFactory;
import com.lol.sba.db.util.value.ValueUniqueKey;


public class QuestionImage implements ValueUniqueKey<QuestionImage>
{
	private static final String INSERT = "INSERT INTO QuestionImage(question_id, url, urlthumb, title, cindex) values(?,?,?,?,?) " +
			"ON DUPLICATE KEY UPDATE url=VALUES(url), urlthumb=VALUES(urlthumb), title=VALUES(title), cindex=VALUES(cindex)";
	
	private static final String DELETE = "DELETE FROM QuestionImage WHERE question_id = ? AND cindex = ?";
	
	private static final String SELECT_BY_UNIQUE = "SELECT * FROM QuestionImage WHERE question_id = ? AND cindex = ?";
	
	private int questionid;
	private String url;
	private String urlthumb;
	private String title;
	private int cindex;

	public QuestionImage(ResultSet rs) throws SQLException
	{
		this.cindex = rs.getInt("cindex");
		this.questionid = rs.getInt("question_id");
		this.url = rs.getString("url");
		this.urlthumb = rs.getString("urlthumb");
		this.title = rs.getString("title");
	}

	public int getQuestionid() {
		return questionid;
	}

	public void setQuestionid(int questionid) {
		this.questionid = questionid;
	}

	public String getUrl() {
		return url;
	}

	public void setUrl(String url) {
		this.url = url;
	}

	public String getUrlthumb() {
		return urlthumb;
	}

	public void setUrlthumb(String urlthumb) {
		this.urlthumb = urlthumb;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public int getCindex() {
		return cindex;
	}

	public void setCindex(int cindex) {
		this.cindex = cindex;
	}

	@Override
	public String toString() {
		return "QuestionImage [questionid=" + questionid + ", url=" + url
				+ ", urlthumb=" + urlthumb + ", title=" + title + ", cindex="
				+ cindex + "]";
	}

	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(INSERT);

		st.setInt(1, this.getQuestionid());
		st.setString(2, this.getUrl());
		st.setString(3, this.getUrlthumb());
		st.setString(4, this.getTitle());
		st.setInt(5, this.getCindex());
		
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
		st.setInt(2, this.cindex);
		
		return st;
	}

	@Override
	public Read<QuestionImage> getLoadByUnique() 
	{
		return StatementFactory.create(SELECT_BY_UNIQUE, QuestionImage.class, this.questionid, this.cindex);
	}

	@Override
	public void merge(QuestionImage v) 
	{
		this.cindex = v.cindex;
		this.questionid = v.questionid;
		this.title = v.title;
		this.url = v.url;
		this.urlthumb = v.urlthumb;

	}


}
