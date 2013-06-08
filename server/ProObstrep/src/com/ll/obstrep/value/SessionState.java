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

public class SessionState {

	private int sessionid;
	private String candidateguid;
	private int operatorid;
	private long started;
	private long lastactive;
	private long finished;

	public static void addSessionState(SessionState cc, String session) throws SQLException
	{
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);

			st = con.prepareStatement("INSERT INTO " +
					"SessionState(session_id, operator_id, candidate_guid, started, lastactive, finished, synced, devicesession_guid) " +
					"VALUES(?,?,?,?,?,?,?,?) ON DUPLICATE KEY UPDATE " +
					"started=VALUES(started), " +
					"lastactive=VALUES(lastactive), " +
					"finished=VALUES(finished), " +
					"synced=VALUES(synced)");
	
			st.setInt(1, cc.sessionid);
			st.setInt(2, cc.operatorid);
			st.setString(3, cc.candidateguid);
			st.setLong(4, cc.started);
			st.setLong(5, cc.lastactive);
			st.setLong(6, cc.finished);
			st.setLong(7, System.currentTimeMillis());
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
	
	public static ArrayList<SessionState> getSessionStates(int operatorid, String session, long lastupdated) throws SQLException
	{
		ArrayList<SessionState> cchs = new ArrayList<SessionState>();
		
		Connection con = null;
        PreparedStatement st = null;
        ResultSet rs = null;

        try {
            con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);
             
            st = con.prepareStatement("SELECT * FROM SessionState WHERE operator_id = ? AND lastactive > ? AND devicesession_guid NOT LIKE ?");
            
            st.setInt(1, operatorid);
            st.setLong(2, lastupdated);
            st.setString(3, session);
            
            rs = st.executeQuery();

            while (rs.next()) {
                
            	SessionState cch = new SessionState();
            	cch.candidateguid = rs.getString("candidate_guid");
            	cch.finished = rs.getLong("finished");
            	cch.lastactive = rs.getLong("lastactive");
            	cch.operatorid = rs.getInt("operator_id");
            	cch.sessionid = rs.getInt("session_id");
            	cch.started = rs.getLong("started");
          
            	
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
