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

public class CaseProcedure {

	private int caseprocedureid;
	private String description;
	
	protected CaseProcedure(){}
	
	public CaseProcedure(int id,  String description) {
		super();
		this.caseprocedureid = id;
		this.description = description;
	}
	
	public int getId() {
		return caseprocedureid;
	}
	
	public String getDescription() {
		return description;
	}

	public static ArrayList<CaseProcedure> getCaseProcedures() throws SQLException
	{
		ArrayList<CaseProcedure> testcases = new ArrayList<CaseProcedure>();
		
		Connection con = null;
        PreparedStatement st = null;
        ResultSet rs = null;

        try {
            con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);
             
            st = con.prepareStatement("SELECT * FROM CaseProcedure");
            
            rs = st.executeQuery();

            while (rs.next()) {
                
            	CaseProcedure testcase = new CaseProcedure();
            	
            	testcase.description = rs.getString("description");
            	testcase.caseprocedureid = rs.getInt("caseprocedure_id");
            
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
