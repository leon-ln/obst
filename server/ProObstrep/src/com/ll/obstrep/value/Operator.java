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

public class Operator {

	private int id;
	private String firstname;
	private String lastname;
	private String username;
	private String pwdhash;
	private String pwdsalt;
	private int hospitalid;
	
	public int getId() {
		return id;
	}
	public String getFirstname() {
		return firstname;
	}
	public String getLastname() {
		return lastname;
	}
	public String getUsername() {
		return username;
	}
	public String getPwdhash() {
		return pwdhash;
	}
	public String getPwdsalt() {
		return pwdsalt;
	}
	public int getHospitalId() {
		return hospitalid;
	}
	
	public static ArrayList<Operator> getOperators(int hospitalId) throws SQLException
	{
		ArrayList<Operator> operators = new ArrayList<Operator>();
		
		Connection con = null;
        PreparedStatement st = null;
        ResultSet rs = null;

        try {
            con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);
             
            st = con.prepareStatement("SELECT * FROM Operator WHERE hospital_id = ?");
           
            st.setInt(1, hospitalId);
            
            rs = st.executeQuery();

            while (rs.next()) {
                
            	Operator operator = new Operator();
                
            	operator.firstname = rs.getString("firstname");
            	operator.hospitalid = rs.getInt("hospital_id");
            	operator.id = rs.getInt("operator_id");
            	operator.lastname = rs.getString("lastname");
            	operator.pwdhash = rs.getString("pwdhash");
            	operator.pwdsalt = rs.getString("pwdsalt");
            	operator.username = rs.getString("username");
                
                operators.add(operator);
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
        
        return operators;    
	}
	
	public static Operator getOperator(String username) throws SQLException
	{
		Operator operator = null;
		
		Connection con = null;
        PreparedStatement st = null;
        ResultSet rs = null;

        try {
            con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);
             
            st = con.prepareStatement("SELECT * FROM Operator WHERE username LIKE ?");
           
            st.setString(1, username);
            
            rs = st.executeQuery();

            if (rs.next()) {
                
            	operator = new Operator();
                
            	operator.firstname = rs.getString("firstname");
            	operator.hospitalid = rs.getInt("hospital_id");
            	operator.id = rs.getInt("operator_id");
            	operator.lastname = rs.getString("lastname");
            	operator.pwdhash = rs.getString("pwdhash");
            	operator.pwdsalt = rs.getString("pwdsalt");
            	operator.username = rs.getString("username");
         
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
        
        return operator;    
	}
	
	public static int getHospitalId(int operatorId) throws SQLException
	{		
		int hospitalid = -1;
		
		Connection con = null;
        PreparedStatement st = null;
        ResultSet rs = null;

        try {
            con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);
             
            st = con.prepareStatement("SELECT hospital_id FROM Operator WHERE operator_id = ?");
           
            st.setInt(1, operatorId);
            
            rs = st.executeQuery();

            while (rs.next()) {
                
            	hospitalid = rs.getInt("hospital_id");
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
        
        return hospitalid;  
	}
	
	
}
