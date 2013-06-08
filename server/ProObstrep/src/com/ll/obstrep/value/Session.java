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

public class Session {
	
	private int sessionid;
	private int cindex;
	
	protected Session(){}
	
	public static ArrayList<Session> getSessions() throws SQLException
	{
		ArrayList<Session> scs = new ArrayList<Session>();
		
		Connection con = null;
        PreparedStatement st = null;
        ResultSet rs = null;

        try {
            con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);
             
            st = con.prepareStatement("SELECT * FROM Session ORDER BY cindex");
            
            rs = st.executeQuery();

            while (rs.next()) {
                
            	Session sc = new Session();
            	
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
