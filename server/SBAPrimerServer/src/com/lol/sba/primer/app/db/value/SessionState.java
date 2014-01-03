package com.lol.sba.primer.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.lol.sba.db.util.Read;
import com.lol.sba.db.util.StatementFactory;
import com.lol.sba.db.util.value.Value;

public class SessionState implements Value<SessionState>
{
	private static final String INSERT = "INSERT INTO " +
			"SessionState(session_id, operator_id, candidate_guid, started, lastactive, finished, synced, devicesession_guid) " +
			"VALUES(?,?,?,?,?,?,?,?) ON DUPLICATE KEY UPDATE " +
			"started=VALUES(started), " +
			"lastactive=VALUES(lastactive), " +
			"finished=VALUES(finished), " +
			"synced=VALUES(synced)";
	
	private static final String SELECT_BY_OPERATOR_EXCLUDE_DEVICE_AFTER_TIME = "SELECT * FROM SessionState WHERE operator_id = ? AND lastactive > ? AND devicesession_guid NOT LIKE ?";
	
	private int sessionid;
	private String candidateguid;
	private int operatorid;
	private long started;
	private long lastactive;
	private long finished;
	private String devicesessionguid;
	
	
	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(INSERT);
		
		st.setInt(1, this.sessionid);
		st.setInt(2, this.operatorid);
		st.setString(3, this.candidateguid);
		st.setLong(4, this.started);
		st.setLong(5, this.lastactive);
		st.setLong(6, this.finished);
		st.setLong(7, System.currentTimeMillis());
		st.setString(8, this.devicesessionguid);
		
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
	
	public static Read<SessionState> getByOperatorExcludeDeviceThenAfter(int operatorid, String devicesession, long lastupdated)
	{
		return StatementFactory.create(SELECT_BY_OPERATOR_EXCLUDE_DEVICE_AFTER_TIME, SessionState.class, operatorid, lastupdated, devicesession);
	}

}
