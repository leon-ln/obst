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

public class SessionCase {
	
	private int sessionid;
	private int caseid;
	private int casetype;
	private int cindex;
	
	protected SessionCase(){}
	
	public static ArrayList<SessionCase> getSessionCases() throws SQLException
	{
		ArrayList<SessionCase> scs = new ArrayList<SessionCase>();
		
		Connection con = null;
        PreparedStatement st = null;
        ResultSet rs = null;

        try {
            con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);
             
            st = con.prepareStatement("SELECT * FROM SessionCase");
            
            rs = st.executeQuery();

            while (rs.next()) {
                
            	SessionCase sc = new SessionCase();
            	
            	sc.caseid = rs.getInt("case_id");
            	sc.casetype = rs.getInt("casetype");
            	sc.cindex = rs.getInt("cindex");
            	sc.sessionid = rs.getInt("session_id");
            	
            
            	scs.add(sc);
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
        
        return scs;    
	}
}
