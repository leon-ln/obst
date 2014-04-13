package com.lol.sba.primer.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.lol.sba.db.util.Read;
import com.lol.sba.db.util.StatementFactory;
import com.lol.sba.db.util.value.Value;

public class SessionCase implements Value<SessionCase>
{

	private static final String INSERT = "INSERT INTO SessionCase(session_id, case_id, casetype, cindex)VALUES(?,?,?,?) ON DUPLICATE KEY UPDATE cindex = VALUES(cindex)";
	
	private static final String SELECT_ALL = "SELECT * FROM SessionCase";
	
	private int sessionid;
	private int caseid;
	private int casetype;
	private int cindex;
	
	public SessionCase(ResultSet rs) throws SQLException
	{
		this.sessionid = rs.getInt("session_id");
		this.caseid = rs.getInt("case_id");
		this.casetype = rs.getInt("casetype");
		this.cindex = rs.getInt("cindex");
	}
	
	
	
	
	public SessionCase(int sessionid, int caseid, int casetype, int cindex) {
		super();
		this.sessionid = sessionid;
		this.caseid = caseid;
		this.casetype = casetype;
		this.cindex = cindex;
	}




	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(INSERT);
		
		st.setInt(1, sessionid);
		st.setInt(2, caseid);
		st.setInt(3, casetype);
		st.setInt(4, cindex);
		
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

	public static Read<SessionCase> getReadAll()
	{
		return StatementFactory.create(SELECT_ALL, SessionCase.class);
	}


}
