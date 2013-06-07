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

public class CaseProcedureOption {


	private int caseprocedureid;
	private int optionid;
	private String otext;
	
	protected CaseProcedureOption(){}
	
	public CaseProcedureOption(int caseprocedureid, int optionid, String otext) {
		super();
		this.caseprocedureid = caseprocedureid;
		this.optionid = optionid;
		this.otext = otext;
	}
	
	public int getId() {
		return caseprocedureid;
	}
	

	public static ArrayList<CaseProcedureOption> getCaseProcedureOptions() throws SQLException
	{
		ArrayList<CaseProcedureOption> testcases = new ArrayList<CaseProcedureOption>();
		
		Connection con = null;
        PreparedStatement st = null;
        ResultSet rs = null;

        try {
            con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);
             
            st = con.prepareStatement("SELECT * FROM CaseProcedureOption");
            
            rs = st.executeQuery();

            while (rs.next()) {
                
            	CaseProcedureOption testcase = new CaseProcedureOption();
            	
            	testcase.otext = rs.getString("otext");
            	testcase.caseprocedureid = rs.getInt("caseprocedure_id");
            	testcase.optionid = rs.getInt("option_id");
            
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
