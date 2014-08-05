package com.lol.sba.primer.app.db.value;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.lol.sba.db.util.Read;
import com.lol.sba.db.util.StatementFactory;
import com.lol.sba.db.util.value.Value;
import com.lol.sba.quiz.common.util.ParseVal;

public class CandidateCaseHead implements Value<CandidateCaseHead>
{

	private static final String INSERT = "INSERT INTO " +
			"CandidateCaseHead(session_id, candidate_guid, operator_id, casehead_id, ansposition, ansstation, modified, skipped, devicesession_guid,synced) " +
			"VALUES(?,?,?,?,?,?,?,?,?,?) ON DUPLICATE KEY UPDATE " +
			"ansposition=VALUES(ansposition), ansstation=VALUES(ansstation), modified=VALUES(modified), skipped=VALUES(skipped), devicesession_guid=VALUES(devicesession_guid), synced=VALUES(synced)";
	
	private static final String SELECT_BY_OPERATOR_EXCLUDE_DEVICE_AFTER_TIME = "SELECT * FROM CandidateCaseHead WHERE operator_id = ? AND modified > ? AND devicesession_guid NOT LIKE ?";
	
	private int sessionid;
	private String candidateguid;
	private int operatorid;
	private int caseheadid;
	private int ansposition;
	private int ansstation;
	private long modified;
	private int skipped = 0;
	private String devicesessionguid;

	public CandidateCaseHead(ResultSet rs) throws SQLException
	{
		this.ansposition = rs.getInt("ansposition");
    	this.ansstation = rs.getInt("ansstation");
    	this.candidateguid = rs.getString("candidate_guid");
    	this.caseheadid = rs.getInt("casehead_id");
    	this.modified = rs.getLong("modified");
    	this.operatorid = rs.getInt("operator_id");
    	this.sessionid = rs.getInt("session_id");
    	this.skipped = rs.getInt("skipped");
    	this.devicesessionguid = rs.getString("devicesession_guid");
	}

	
	
	public CandidateCaseHead(int sessionid, String candidateguid,
			int operatorid, int caseheadid, int ansposition, int ansstation,
			long modified, int skipped, String devicesessionguid) {
		super();
		this.sessionid = sessionid;
		this.candidateguid = candidateguid;
		this.operatorid = operatorid;
		this.caseheadid = caseheadid;
		this.ansposition = ansposition;
		this.ansstation = ansstation;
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
		st.setInt(4, this.caseheadid);
		st.setInt(5, this.ansposition);
		st.setInt(6, this.ansstation);
		st.setLong(7, this.modified);
		st.setInt(8, this.skipped);
		st.setString(9, this.devicesessionguid);
		st.setLong(10, System.currentTimeMillis());
		
		return st;
	}
	
	
	
	public int getSessionid() {
		return sessionid;
	}



	public void setSessionid(int sessionid) {
		this.sessionid = sessionid;
	}



	public String getCandidateguid() {
		return candidateguid;
	}



	public void setCandidateguid(String candidateguid) {
		this.candidateguid = candidateguid;
	}



	public int getOperatorid() {
		return operatorid;
	}



	public void setOperatorid(int operatorid) {
		this.operatorid = operatorid;
	}



	public int getCaseheadid() {
		return caseheadid;
	}



	public void setCaseheadid(int caseheadid) {
		this.caseheadid = caseheadid;
	}



	public int getAnsposition() {
		return ansposition;
	}



	public void setAnsposition(int ansposition) {
		this.ansposition = ansposition;
	}



	public int getAnsstation() {
		return ansstation;
	}



	public void setAnsstation(int ansstation) {
		this.ansstation = ansstation;
	}



	public int getSkipped() {
		return skipped;
	}



	public void setSkipped(int skipped) {
		this.skipped = skipped;
	}



	public String getDevicesessionguid() {
		return devicesessionguid;
	}



	public void setDevicesessionguid(String devicesessionguid) {
		this.devicesessionguid = devicesessionguid;
	}



	public void setModified(long modified) {
		this.modified = modified;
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


	public static Read<CandidateCaseHead> getByOperatorExcludeDeviceThenAfter(int operatorid, String devicesession, long lastupdated)
	{
		return StatementFactory.create(SELECT_BY_OPERATOR_EXCLUDE_DEVICE_AFTER_TIME, CandidateCaseHead.class, operatorid, lastupdated, devicesession);
	}

	
	public int getAnsPosition() {
		return ansposition;
	}




	public int getAnsStation() {
		return ansstation;
	}




	public long getModified() {
		return modified;
	}

}
