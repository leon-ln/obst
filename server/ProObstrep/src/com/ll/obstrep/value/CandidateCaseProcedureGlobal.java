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

public class CandidateCaseProcedureGlobal {


	
	private int sessionid;
	private String candidateguid;
	private int operatorid;
	private int caseprocedureid;
	private int ratingindex;
	private int answer;


	public static void addCandidateCaseProcedure(CandidateCaseProcedureGlobal cc) throws SQLException
	{
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);
			
			st = con.prepareStatement("INSERT INTO " +
					"CandidateCaseProcedureGlobal(session_id, candidate_guid, operator_id, caseprocedure_id, ratingindex, answer, synced) " +
					"VALUES(?,?,?,?,?,?,?) ON DUPLICATE KEY UPDATE " +
					"synced=VALUES(synced), answer=VALUES(answer)");
	
			st.setInt(1, cc.sessionid);
			st.setString(2, cc.candidateguid);
			st.setInt(3, cc.operatorid);
			st.setInt(4, cc.caseprocedureid);
			st.setInt(5, cc.ratingindex);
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
	
	public static ArrayList<CandidateCaseProcedureGlobal> getCandidateCaseProcedureGlobals(int operatorid, String session, long lastupdated)throws SQLException
	{
		ArrayList<CandidateCaseProcedureGlobal> cchs = new ArrayList<CandidateCaseProcedureGlobal>();

		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);

			st = con.prepareStatement("SELECT o.* FROM CandidateCaseProcedureGlobal as o, CandidateCaseProcedure as p " +
					"WHERE p.operator_id = ? AND p.modified > ? AND p.devicesession_guid NOT LIKE ? AND " +
					"o.session_id LIKE p.session_id AND o.operator_id = p.operator_id AND " +
					"o.candidate_guid LIKE p.candidate_guid AND o.caseprocedure_id = p.caseprocedure_id");

			st.setInt(1, operatorid);
//			st.setLong(2, lastupdated);
			st.setString(2, ParseVal.longToDateString(lastupdated));
			st.setString(3, session);

			rs = st.executeQuery();

			while (rs.next()) {

				CandidateCaseProcedureGlobal cch = new CandidateCaseProcedureGlobal();

				cch.answer = rs.getInt("answer");
				cch.candidateguid = rs.getString("candidate_guid");
				cch.caseprocedureid = rs.getInt("caseprocedure_id");
				cch.operatorid = rs.getInt("operator_id");
				cch.ratingindex = rs.getInt("ratingindex");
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
