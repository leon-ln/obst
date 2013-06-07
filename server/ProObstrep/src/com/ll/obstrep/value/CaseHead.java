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

public class CaseHead {

	private int id;
	private int fixPosition;
	private int fixStation;
	private String description;
	
	protected CaseHead(){}
	
	public CaseHead(int id, int fixPosition, int fixStation, String description) {
		super();
		this.id = id;
		this.fixPosition = fixPosition;
		this.fixStation = fixStation;
		this.description = description;
	}
	
	public int getId() {
		return id;
	}
	public int getFixPosition() {
		return fixPosition;
	}
	public int getFixStation() {
		return fixStation;
	}
	public String getDescription() {
		return description;
	}

	public static ArrayList<CaseHead> getCaseHeads() throws SQLException
	{
		ArrayList<CaseHead> testcases = new ArrayList<CaseHead>();
		
		Connection con = null;
        PreparedStatement st = null;
        ResultSet rs = null;

        try {
            con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);
             
            st = con.prepareStatement("SELECT * FROM CaseHead");
            
            rs = st.executeQuery();

            while (rs.next()) {
                
            	CaseHead testcase = new CaseHead();
            	
            	testcase.description = rs.getString("description");
            	testcase.fixPosition = rs.getInt("fixposition");
            	testcase.fixStation = rs.getInt("fixStation");
            	testcase.id = rs.getInt("casehead_id");
            
            	testcases.add(testcase);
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
        
        return testcases;    
	}
}
