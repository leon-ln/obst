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

public class CandidateCaseProcedureGlobal implements Value<CandidateCaseProcedureGlobal> 
{
	private static final String INSERT = "INSERT INTO " +
			"CandidateCaseProcedureGlobal(session_id, candidate_guid, operator_id, caseprocedure_id, ratingindex, answer, synced) " +
			"VALUES(?,?,?,?,?,?,?) ON DUPLICATE KEY UPDATE " +
			"synced=VALUES(synced), answer=VALUES(answer)";
	
	private static final String SELECT_BY_OPERATOR_EXCLUDE_DEVICE_AFTER_TIME = "SELECT o.* FROM CandidateCaseProcedureGlobal as o, CandidateCaseProcedure as p " +
			"WHERE p.operator_id = ? AND p.modified > ? AND p.devicesession_guid NOT LIKE ? AND " +
			"o.session_id LIKE p.session_id AND o.operator_id = p.operator_id AND " +
			"o.candidate_guid LIKE p.candidate_guid AND o.caseprocedure_id = p.caseprocedure_id";

	private int sessionid;
	private String candidateguid;
	private int operatorid;
	private int caseprocedureid;
	private int ratingindex;
	private int answer;

	public CandidateCaseProcedureGlobal(ResultSet rs) throws SQLException
	{
		this.answer = rs.getInt("answer");
		this.candidateguid = rs.getString("candidate_guid");
		this.caseprocedureid = rs.getInt("caseprocedure_id");
		this.operatorid = rs.getInt("operator_id");
		this.ratingindex = rs.getInt("ratingindex");
		this.sessionid = rs.getInt("session_id");
	}
	
	
	
	
	
	public CandidateCaseProcedureGlobal(int sessionid, String candidateguid,
			int operatorid, int caseprocedureid, int ratingindex, int answer) {
		super();
		this.sessionid = sessionid;
		this.candidateguid = candidateguid;
		this.operatorid = operatorid;
		this.caseprocedureid = caseprocedureid;
		this.ratingindex = ratingindex;
		this.answer = answer;
	}





	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(INSERT);

		st.setInt(1, this.sessionid);
		st.setString(2, this.candidateguid);
		st.setInt(3, this.operatorid);
		st.setInt(4, this.caseprocedureid);
		st.setInt(5, this.ratingindex);
		st.setInt(6, this.answer);
		st.setLong(7, System.currentTimeMillis());
		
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


	public static Read<CandidateCaseProcedureGlobal> getByOperatorExcludeDeviceThenAfter(int operatorid, String devicesession, long lastupdated)
	{
		return StatementFactory.create(SELECT_BY_OPERATOR_EXCLUDE_DEVICE_AFTER_TIME, CandidateCaseProcedureGlobal.class, operatorid, lastupdated, devicesession);
	}

}
