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

public class CandidateCaseProcedure {

	private int sessionid;
	private String candidateguid;
	private int operatorid;
	private int caseprocedureid;
	private long modified;
	private int skipped = 0;


	public static void addCandidateCaseProcedure(CandidateCaseProcedure cc, String session) throws SQLException
	{
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);

			st = con.prepareStatement("INSERT INTO " +
					"CandidateCaseProcedure(session_id, candidate_guid, operator_id, caseprocedure_id, synced, modified, skipped, devicesession_guid) " +
					"VALUES(?,?,?,?,?,?,?,?) ON DUPLICATE KEY UPDATE " +
					"synced=VALUES(synced), modified=VALUES(modified), skipped=VALUES(skipped), devicesession_guid=VALUES(devicesession_guid)");

			st.setInt(1, cc.sessionid);
			st.setString(2, cc.candidateguid);
			st.setInt(3, cc.operatorid);
			st.setInt(4, cc.caseprocedureid);
			st.setLong(5, System.currentTimeMillis());
			st.setLong(6, cc.modified);
			st.setInt(7, cc.skipped);
			st.setString(8, session);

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

	public static ArrayList<CandidateCaseProcedure> getCandidateCaseProcedures(int operatorid, String session, long lastupdated)throws SQLException
	{
		ArrayList<CandidateCaseProcedure> cchs = new ArrayList<CandidateCaseProcedure>();

		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);

			st = con.prepareStatement("SELECT * FROM CandidateCaseProcedure WHERE operator_id = ? AND modified > ? AND devicesession_guid NOT LIKE ?");

			st.setInt(1, operatorid);
//			st.setLong(2, lastupdated);
			st.setString(2, ParseVal.longToDateString(lastupdated));
			st.setString(3, session);

			rs = st.executeQuery();

			while (rs.next()) {

				CandidateCaseProcedure cch = new CandidateCaseProcedure();

				cch.candidateguid = rs.getString("candidate_guid");
				cch.caseprocedureid = rs.getInt("caseprocedure_id");
				cch.modified = rs.getLong("modified");
				cch.operatorid = rs.getInt("operator_id");
				cch.sessionid = rs.getInt("session_id");
				cch.skipped = rs.getInt("skipped");
				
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




	public long getModified() {
		return modified;
	}

}
