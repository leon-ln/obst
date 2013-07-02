package com.ll.obstrep.value;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.ll.obstrep.servlet.Obstrep;
import com.ll.obstrep.tools.ParseVal;




public class Candidate {

	private String guid;
	private String firstname;
	private String lastname;
	private int hospitalid;
	private long modified;
	private long lastactive;
	
	public String getGuid() {
		return guid;
	}
	public String getFirstname() {
		return firstname;
	}
	public String getLastname() {
		return lastname;
	}
	public int getHospitalId() {
		return hospitalid;
	}
	
	public long getModified(){
		return modified;
	}
	
	public long getLastactive()
	{
		return lastactive;
	}
	
	public static ArrayList<Candidate> getCandidates(long time) throws SQLException
	{
		ArrayList<Candidate> candidates = new ArrayList<Candidate>();
		
		Connection con = null;
        PreparedStatement st = null;
        ResultSet rs = null;

        

        try {
            con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);
             
            st = con.prepareStatement("SELECT * FROM Candidate WHERE modified >  ?");
           
            st.setString(1, ParseVal.longToDateString(time));
            
            rs = st.executeQuery();

            while (rs.next()) {
                Candidate candidate = new Candidate();
                candidate.firstname = rs.getString("firstname");
                candidate.guid = rs.getString("candidate_guid");
                candidate.hospitalid = rs.getInt("hospital_id");
                candidate.lastname = rs.getString("lastname");
                candidate.modified = rs.getTimestamp("modified").getTime();
                candidate.lastactive = rs.getTimestamp("lastactive").getTime();
                
                candidates.add(candidate);
            }
        } finally {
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
        
        return candidates;    
	}
	
	public static void addCandidate(Candidate candidate) throws SQLException
	{
		Connection con = null;
        PreparedStatement st = null;

        try {
            con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);
             
            st = con.prepareStatement("INSERT INTO Candidate(candidate_guid, firstname, lastname, hospital_id, lastactive) VALUES (?,?,?,?,?) ON DUPLICATE KEY UPDATE hospital_id = hospital_id");
           
            st.setString(1, candidate.getGuid());
            st.setString(2, candidate.getFirstname());
            st.setString(3, candidate.getLastname());
            st.setInt(4, candidate.getHospitalId());
            st.setTimestamp(5, new Timestamp(candidate.getLastactive()));
            
            st.execute();

        } 
        finally {
            try {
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
}
