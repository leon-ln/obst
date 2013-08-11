package com.ll.obstrep.value;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.ll.obstrep.servlet.Obstrep;
import com.ll.obstrep.tools.ParseVal;

public class CandidateCaseProcedureOption {

	private int sessionid;
	private String candidateguid;
	private int operatorid;
	private int caseprocedureid;
	private int optionid;
	private int answer;
	
	protected CandidateCaseProcedureOption(){}
	
	public CandidateCaseProcedureOption(int sessionid, String candidateguid, int operatorid, int caseprocedureid, int optionid, int answer) {
		
		super();
		this.sessionid = sessionid;
		this.candidateguid = candidateguid;
		this.operatorid = operatorid;
		this.caseprocedureid = caseprocedureid;
		this.optionid = optionid;
		this.answer = answer;
	}

	public static void addCandidateCaseProcedureOption(CandidateCaseProcedureOption cc) throws SQLException
	{
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);
		
			st = con.prepareStatement("INSERT INTO " +
					"CandidateCaseProcedureOption(session_id, candidate_guid, operator_id, caseprocedure_id, option_id, answer, synced) " +
					"VALUES(?,?,?,?,?,?,?) ON DUPLICATE KEY UPDATE " +
					"synced=VALUES(synced), answer=VALUES(answer)");
	
			st.setInt(1, cc.sessionid);
			st.setString(2, cc.candidateguid);
			st.setInt(3, cc.operatorid);
			st.setInt(4, cc.caseprocedureid);
			st.setInt(5, cc.optionid);
			st.setInt(6, cc.answer);
			st.setLong(7, System.currentTimeMillis());
			
			st.execute();

		} 
		finally {
			try {
				if (rs != null)
				{
					rs.close();
				}
				if (st != null) {
					st.close();
				}
				if (con != null) {
					con.close();
				}

			} catch (SQLException ex) {
				Logger lgr = Logger.getLogger("");
				lgr.log(Level.WARNING, ex.getMessage(), ex);
			}
		}
	}
	
	public static ArrayList<CandidateCaseProcedureOption> getCandidateCaseProcedureOptions(int operatorid, String session, long lastupdated)throws SQLException
	{
		ArrayList<CandidateCaseProcedureOption> cchs = new ArrayList<CandidateCaseProcedureOption>();

		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);

			st = con.prepareStatement("SELECT o.* FROM CandidateCaseProcedureOption as o, CandidateCaseProcedure as p " +
					"WHERE p.operator_id = ? AND p.modified > ? AND p.devicesession_guid NOT LIKE ? AND " +
					"o.session_id LIKE p.session_id AND o.operator_id = p.operator_id AND " +
					"o.candidate_guid LIKE p.candidate_guid AND o.caseprocedure_id = p.caseprocedure_id");

			st.setInt(1, operatorid);
//			st.setLong(2, lastupdated);
			st.setString(2, ParseVal.longToDateString(lastupdated));
			st.setString(3, session);

			rs = st.executeQuery();

			while (rs.next()) {

				CandidateCaseProcedureOption cch = new CandidateCaseProcedureOption();

				cch.answer = rs.getInt("answer");
				cch.candidateguid = rs.getString("candidate_guid");
				cch.caseprocedureid = rs.getInt("caseprocedure_id");
				cch.operatorid = rs.getInt("operator_id");
				cch.optionid = rs.getInt("option_id");
				cch.sessionid = rs.getInt("session_id");
				
				
				cchs.add(cch);
			}

		}
		finally {
			try {
				if (rs != null) {
					rs.close();
				}
				if (st != null) {
					st.close();
				}
				if (con != null) {
					con.close();
				}

			} catch (SQLException ex) {
				Logger lgr = Logger.getLogger("");
				lgr.log(Level.WARNING, ex.getMessage(), ex);
			}
		}

		return cchs;    
	}
}
