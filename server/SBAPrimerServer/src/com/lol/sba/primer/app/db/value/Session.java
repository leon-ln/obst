package com.lol.sba.primer.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.lol.sba.db.util.Read;
import com.lol.sba.db.util.StatementFactory;
import com.lol.sba.db.util.value.Value;

public class Session implements Value<Session>{
	
	private static final String INSERT = "INSERT INTO Session(session_id, cindex) VALUES (?,?) ON DUPLICATE KEY UPDATE cindex = VALUES(cindex)";
	
	private static final String SELECT_ALL = "SELECT * FROM Session";
	
	private int sessionid;
	private int cindex;
	
	public Session(ResultSet rs) throws SQLException
	{
		this.sessionid = rs.getInt("session_id");
		this.cindex = rs.getInt("cindex");
	}

	
	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(INSERT);
		
		st.setInt(1, sessionid);
		st.setInt(2, cindex);
		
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

	public static Read<Session> getReadAll()
	{
		return StatementFactory.create(SELECT_ALL, Session.class);
	}

}
