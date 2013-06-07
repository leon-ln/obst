package com.ll.obstrep.value;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.ll.obstrep.servlet.Obstrep;

public class Hospital {

	private int id;
	private String name;
	
	public int getId() {
		return id;
	}
	public String getName() {
		return name;
	}
	
	
	public static Hospital getHospital(int hospitalId)throws SQLException
	{
		Hospital hospital = null;
		
		Connection con = null;
        PreparedStatement st = null;
        ResultSet rs = null;

        try {
            con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);
             
            st = con.prepareStatement("SELECT * FROM Hospital WHERE hospital_id = ?");
           
            st.setInt(1, hospitalId);
            
            rs = st.executeQuery();

            if (rs.next()) {
                
            	hospital = new Hospital();
            	
            	hospital.id = rs.getInt("hospital_id");
            	hospital.name = rs.getString("name");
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
        
        return hospital;    
	}
}
