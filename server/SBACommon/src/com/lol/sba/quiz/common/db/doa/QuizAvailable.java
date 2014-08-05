package com.lol.sba.quiz.common.db.doa;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.ll.obstquiz.setting.DataBaseSettings;
import com.ll.obstquiz.tools.ParseVal;

public class QuizAvailable {
/*
	+---------------+-------------+------+-----+---------+-------+
	| Field         | Type        | Null | Key | Default | Extra |
	+---------------+-------------+------+-----+---------+-------+
	| quiz_id       | int(11)     | NO   | PRI | NULL    |       |
	| user_guid     | varchar(80) | NO   | PRI | NULL    |       |
	| dateavailable | bigint(20)  | NO   |     | NULL    |       |
	| synced        | bigint(20)  | NO   |     | NULL    |       |
	+---------------+-------------+------+-----+---------+-------+
*/
	private int quizid;
	private String userguid;
	private long dateavailable;
	private long synced;
	
	public static void addQuizAvailable(String userGuid, QuizAvailable qa) throws SQLException
	{
//		System.err.println("Got Quizstates");

		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);
			

			st = con.prepareStatement(	"INSERT INTO QuizAvailable(quiz_id, user_guid, dateavailable, synced) VALUES(?,?,?,?) " +
										"ON DUPLICATE KEY UPDATE " +
										"dateavailable=VALUES(dateavailable), " +
										"synced=VALUES(synced)");
		
			st.setInt(1, qa.quizid);
			st.setString(2, userGuid);
			st.setLong(3, qa.dateavailable);
			st.setLong(4, System.currentTimeMillis());
			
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
	
	public static ArrayList<QuizAvailable> getQuizAvailables(String userguid, long lastsync) throws SQLException
	{
		ArrayList<QuizAvailable> qas = new ArrayList<QuizAvailable>();
		
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);

			st = con.prepareStatement("SELECT * FROM QuizAvailable WHERE user_guid = ? AND dateavailable > ? ORDER BY dateavailable");
			
			st.setString(1, userguid);
			st.setString(2, ParseVal.longToDateString(lastsync));
			
			rs = st.executeQuery();
			
			while(rs.next())
			{
				QuizAvailable qa = new QuizAvailable();
				qa.dateavailable = rs.getLong("dateavailable");
				qa.quizid = rs.getInt("quiz_id");
				qa.synced = rs.getLong("synced");
				qa.userguid = rs.getString("user_guid");
				
				qas.add(qa);
			}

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

		return qas;
	}

	@Override
	public String toString() {
		return "QuizAvailable [quizid=" + quizid + ", userguid=" + userguid
				+ ", dateavailable=" + dateavailable + ", synced=" + synced
				+ "]";
	}

	public String getUserguid() {
		return userguid;
	}
}
