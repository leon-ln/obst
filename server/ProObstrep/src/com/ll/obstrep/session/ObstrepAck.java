package com.ll.obstrep.session;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.ll.obstrep.servlet.Obstrep;

public class ObstrepAck {

//	private String session;
//	private String lastcaseupdate;
//	private String lastcandidateupdate;
//	private String lastoperatorupdate;
//	
//	public String getSession() {
//		return session;
//	}
//	
//	public String getLastcaseupdate() {
//		return lastcaseupdate;
//	}
//	public String getLastcandidateupdate() {
//		return lastcandidateupdate;
//	}
//	public String getLastoperatorupdate() {
//		return lastoperatorupdate;
//	}
//	
//	public static ObstrepAck getAck(String session, int operatorId)
//	{
//		ObstrepAck oa = new ObstrepAck();
//		
//		oa.session = session;
//		
//		Connection con = null;
//		PreparedStatement st = null;
//		ResultSet rs = null;
//
//		try {
//			con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);
//
//			st = con.prepareStatement("SELECT max(modified) FROM CandidateCase WHERE operator_id = ?");
//		
//			rs = st.executeQuery();
//			
//			if(rs.next())
//			{
//				oa.upsynctime = rs.getDate(1).toString();
//			}
//
//		} catch (SQLException ex) {
//			Logger lgr = Logger.getLogger("");
//			lgr.log(Level.SEVERE, ex.getMessage(), ex);
//
//		} finally {
//			try {
//				if (rs != null)
//				{
//					rs.close();
//				}
//				if (st != null) {
//					st.close();
//				}
//				if (con != null) {
//					con.close();
//				}
//
//			} catch (SQLException ex) {
//				Logger lgr = Logger.getLogger("");
//				lgr.log(Level.WARNING, ex.getMessage(), ex);
//			}
//		}
//	}
}
