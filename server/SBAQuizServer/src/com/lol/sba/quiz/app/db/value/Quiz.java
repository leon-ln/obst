package com.lol.sba.quiz.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import com.lol.sba.db.util.DatabaseReader;
import com.lol.sba.db.util.value.ValueKey;


public class Quiz extends ValueKey<Quiz>
{
	private static final String INSERT = "INSERT INTO Quiz(deployed,enabled,name, cindex, numquestions) values(?,?,?,?,?)";
	
	private static final String UPDATE = "UPDATE Quiz set deployed=?, enabled=?, name=?, numquestions=? WHERE quiz_id=?";
	
	
	private int quizid = 0;
	private int cindex;
	private int numquestions;
	private String name;
	private long modified;
	private boolean deployed = false;
	private boolean enabled = false;

	public Quiz(ResultSet rs) throws SQLException
	{
		this.deployed = rs.getBoolean("deployed");
		this.enabled = rs.getBoolean("enabled");
		this.modified = rs.getTimestamp("modified").getTime();
		this.name = rs.getString("name");
		this.quizid = rs.getInt("quiz_id");
		this.cindex = rs.getInt("cindex");
		this.numquestions = rs.getInt("numquestions");
	}
	
	public int getQuizid() {
		return quizid;
	}

	public String getName() {
		return name;
	}

	public long getModified() {
		return modified;
	}

	public boolean isDeployed() {
		return deployed;
	}

	public boolean isEnabled() {
		return enabled;
	}

	public void setQuizid(int quizid) {
		this.quizid = quizid;
	}

	public void setName(String name) {
		this.name = name;
	}

	public void setModified(long modified) {
		this.modified = modified;
	}

	public void setDeployed(boolean deployed) {
		this.deployed = deployed;
	}

	public void setEnabled(boolean enabled) {
		this.enabled = enabled;
	}

	public int getCindex() {
		return cindex;
	}

	public void setCindex(int cindex) {
		this.cindex = cindex;
	}

	public int getNumquestions() {
		return numquestions;
	}

	public void setNumquestions(int numquestions) {
		this.numquestions = numquestions;
	}

	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		this.cindex = DatabaseReader.readSingle(QuizNextIndex.getNext()).getIndex();
		
		PreparedStatement st = con.prepareStatement(INSERT);
		
		st = con.prepareStatement(INSERT, Statement.RETURN_GENERATED_KEYS);
		st.setBoolean(1, this.deployed);
		st.setBoolean(2, this.enabled);
		st.setString(3, this.name);
		st.setInt(4, this.cindex);
		st.setInt(5, this.numquestions);
		
		return st;
	}

	@Override
	public PreparedStatement createUpdate(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(UPDATE);
		st.setBoolean(1, this.deployed);
		st.setBoolean(2, this.enabled);
		st.setString(3, this.name);
		st.setInt(5, this.quizid);
		st.setInt(4, this.numquestions);
		
		return st;
	}

	@Override
	public PreparedStatement createDelete(Connection con) throws SQLException 
	{
		throw new SQLException("Not implemented");
	}
	
	
}
