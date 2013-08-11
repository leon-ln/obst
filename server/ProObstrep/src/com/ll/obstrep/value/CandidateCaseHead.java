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

public class CandidateCaseHead {

	private int sessionid;
	private String candidateguid;
	private int operatorid;
	private int caseheadid;
	private int ansposition;
	private int ansstation;
	private long modified;
	private int skipped = 0;


	public static void addCandidateCaseHead(CandidateCaseHead cc, String session) throws SQLException
	{
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);


			st = con.prepareStatement("INSERT INTO " +
					"CandidateCaseHead(session_id, candidate_guid, operator_id, casehead_id, ansposition, ansstation, modified, skipped, devicesession_guid) " +
					"VALUES(?,?,?,?,?,?,?,?,?) ON DUPLICATE KEY UPDATE " +
					"ansposition=VALUES(ansposition), ansstation=VALUES(ansstation), modified=VALUES(modified), skipped=VALUES(skipped), devicesession_guid=VALUES(devicesession_guid)");
	
			st.setInt(1, cc.sessionid);
			st.setString(2, cc.candidateguid);
			st.setInt(3, cc.operatorid);
			st.setInt(4, cc.caseheadid);
			st.setInt(5, cc.ansposition);
			st.setInt(6, cc.ansstation);
			st.setLong(7, cc.modified);
			st.setInt(8, cc.skipped);
			st.setString(9, session);
			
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
	
	public static ArrayList<CandidateCaseHead> getCandidateCases(int operatorid, String session, long lastupdated) throws SQLException
	{
		ArrayList<CandidateCaseHead> cchs = new ArrayList<CandidateCaseHead>();
		
		Connection con = null;
        PreparedStatement st = null;
        ResultSet rs = null;

        try {
            con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);
             
            st = con.prepareStatement("SELECT * FROM CandidateCaseHead WHERE operator_id = ? AND modified > ? AND devicesession_guid NOT LIKE ?");
            
            st.setInt(1, operatorid);
            //st.setLong(2, lastupdated);
            st.setString(2, ParseVal.longToDateString(lastupdated));
            st.setString(3, session);
            
            rs = st.executeQuery();

            while (rs.next()) {
                
            	CandidateCaseHead cch = new CandidateCaseHead();
            	
            	cch.ansposition = rs.getInt("ansposition");
            	cch.ansstation = rs.getInt("ansstation");
            	cch.candidateguid = rs.getString("candidate_guid");
            	cch.caseheadid = rs.getInt("casehead_id");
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
