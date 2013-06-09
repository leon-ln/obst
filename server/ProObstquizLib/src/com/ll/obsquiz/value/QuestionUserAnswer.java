package com.ll.obsquiz.value;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.ll.obstquiz.setting.DataBaseSettings;

public class QuestionUserAnswer {

	/*
	+-------------+-------------+------+-----+---------+-------+
	| Field       | Type        | Null | Key | Default | Extra |
	+-------------+-------------+------+-----+---------+-------+
	| quiz_id     | int(11)     | NO   | PRI | NULL    |       |
	| question_id | int(11)     | NO   | PRI | NULL    |       |
	| user_guid   | varchar(80) | NO   | PRI | NULL    |       |
	| answer      | bigint(20)  | NO   | PRI | NULL    |       |
	| stamp       | bigint(20)  | NO   | PRI | NULL    |       |
	| synced      | bigint(20)  | NO   |     | NULL    |       |
	+-------------+-------------+------+-----+---------+-------+
	*/
	
	private String quizstateguid;
	private int quizid;
	private int questionid;
	private String userguid;
	private long answer;
	private long stamp;
	private long synced;

	public static void addQuestionUserAnswer(String userGuid, QuestionUserAnswer qs) throws SQLException
	{
//		System.err.println("Got Quizstates");

		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);
			
			st = con.prepareStatement(	"INSERT INTO QuestionUserAnswer(quizstate_guid, quiz_id, question_id, user_guid, answer, stamp, synced) VALUES(?,?,?,?,?,?,?) " +
										"ON DUPLICATE KEY UPDATE synced=VALUES(synced)");
			st.setString(1, qs.quizstateguid);
			st.setInt(2, qs.quizid);
			st.setInt(3, qs.questionid);
			st.setString(4, userGuid);
			st.setLong(5, qs.answer);
			st.setLong(6, qs.stamp);
			st.setLong(7, System.currentTimeMillis());
			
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

	@Override
	public String toString() {
		return "QuestionUserAnswer [quizstateguid=" + quizstateguid
				+ ", quizid=" + quizid + ", questionid=" + questionid
				+ ", userguid=" + userguid + ", answer=" + answer + ", stamp="
				+ stamp + ", synced=" + synced + "]";
	}

	public String getUserguid() {
		return userguid;
	}
}
