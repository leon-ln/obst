package com.lol.sba.primer.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.lol.sba.db.util.Read;
import com.lol.sba.db.util.StatementFactory;
import com.lol.sba.db.util.value.ValueKey;

public class Session extends ValueKey<Session>{
	
	private static final String INSERT = "INSERT INTO Session(cindex) VALUES (?)";
	
	private static final String UPDATE = "UPDATE Session SET cindex = ? WHERE session_ID = ?";
	
	private static final String SELECT_ALL = "SELECT * FROM Session";
	
	private int cindex;
	
	public Session(ResultSet rs) throws SQLException
	{
		this(rs.getInt("session_id"), rs.getInt("cindex"));
	}
	

	
	public Session(int sessionid, int cindex) {
		super(sessionid);
		this.cindex = cindex;
	}




	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(INSERT, PreparedStatement.RETURN_GENERATED_KEYS);
		
		st.setInt(1, cindex);
		
		return st;
	}

	@Override
	public PreparedStatement createUpdate(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(UPDATE);
		
		st.setInt(1, getId());
		st.setInt(2, cindex);
		
		return st;
	}



	@Override
	public PreparedStatement createDelete(Connection con) throws SQLException 
	{
		throw new SQLException("Not implemented");
	}

	public static Read<Session> getReadAll()
	{
		return StatementFactory.create(SELECT_ALL, Session.class);
	}

}
