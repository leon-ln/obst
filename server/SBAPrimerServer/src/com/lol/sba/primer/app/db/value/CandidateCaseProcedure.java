package com.lol.sba.primer.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.lol.sba.db.util.Read;
import com.lol.sba.db.util.StatementFactory;
import com.lol.sba.db.util.value.Value;
import com.lol.sba.quiz.common.util.ParseVal;

public class CandidateCaseProcedure implements Value<CandidateCaseProcedure>
{

	private static final String INSERT = "INSERT INTO " +
			"CandidateCaseProcedure(session_id, candidate_guid, operator_id, caseprocedure_id, synced, modified, skipped, devicesession_guid) " +
			"VALUES(?,?,?,?,?,?,?,?) ON DUPLICATE KEY UPDATE " +
			"synced=VALUES(synced), modified=VALUES(modified), skipped=VALUES(skipped), devicesession_guid=VALUES(devicesession_guid)";
	
	private static final String SELECT_BY_OPERATOR_EXCLUDE_DEVICE_AFTER_TIME = "SELECT * FROM CandidateCaseProcedure WHERE operator_id = ? AND modified > ? AND devicesession_guid NOT LIKE ?";
	
	private int sessionid;
	private String candidateguid;
	private int operatorid;
	private int caseprocedureid;
	private long modified;
	private int skipped = 0;
	private String devicesessionguid;

	public CandidateCaseProcedure(ResultSet rs) throws SQLException
	{
		this.candidateguid = rs.getString("candidate_guid");
		this.caseprocedureid = rs.getInt("caseprocedure_id");
		this.modified = rs.getLong("modified");
		this.operatorid = rs.getInt("operator_id");
		this.sessionid = rs.getInt("session_id");
		this.skipped = rs.getInt("skipped");
		this.devicesessionguid = rs.getString("devicesession_guid");
	}
	
	
	/**
	 * 
	 * @param sessionid 		-	from client
	 * @param candidateguid		-	from client
	 * @param operatorid		-	from client
	 * @param caseprocedureid	- 	from client
	 * @param modified			-	from client
	 * @param skipped			-	from client
	 * @param devicesessionguid	-	from server
	 */
	public CandidateCaseProcedure(int sessionid, String candidateguid,
			int operatorid, int caseprocedureid, long modified, int skipped,
			String devicesessionguid) {
		super();
		this.sessionid = sessionid;
		this.candidateguid = candidateguid;
		this.operatorid = operatorid;
		this.caseprocedureid = caseprocedureid;
		this.modified = modified;
		this.skipped = skipped;
		this.devicesessionguid = devicesessionguid;
	}



	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(INSERT);

		st.setInt(1, this.sessionid);
		st.setString(2, this.candidateguid);
		st.setInt(3, this.operatorid);
		st.setInt(4, this.caseprocedureid);
		st.setLong(5, System.currentTimeMillis());
		st.setLong(6, this.modified);
		st.setInt(7, this.skipped);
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


	public static Read<CandidateCaseProcedure> getByOperatorExcludeDeviceThenAfter(int operatorid, String devicesession, long lastupdated)
	{
		System.out.println("CadidateCaseProcedure: oid:" + operatorid + "se:" + devicesession + "lu:" + lastupdated);
		return StatementFactory.create(SELECT_BY_OPERATOR_EXCLUDE_DEVICE_AFTER_TIME, CandidateCaseProcedure.class, operatorid, lastupdated, devicesession);
	}

	
	public long getModified() {
		return modified;
	}


	public void setDevicesessionguid(String devicesessionguid) {
		this.devicesessionguid = devicesessionguid;
	}
	
	

}
