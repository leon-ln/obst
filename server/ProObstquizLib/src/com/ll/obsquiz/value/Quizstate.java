package com.ll.obsquiz.value;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.ll.obstquiz.setting.DataBaseSettings;

public class Quizstate {

	/*
	 *  [dict setValue:[NSNumber numberWithInt:cand.quizId] forKey:@"quizid"];
        [dict setValue:cand.userGuid forKey:@"userguid"];
        [dict setValue:[NSNumber numberWithInt:cand.currentQuestionId] forKey:@"currentquestionid"];
        [dict setValue:[NSNumber numberWithLongLong:cand.started] forKey:@"started"];
        [dict setValue:[NSNumber numberWithLongLong:cand.lastacive] forKey:@"lastactive"];
        [dict setValue:[NSNumber numberWithLongLong:cand.finished] forKey:@"finished"];
        [dict setValue:[NSNumber numberWithInt:cand.score] forKey:@"score"];
        [dict setValue:[NSNumber numberWithInt:cand.numQuestions] forKey:@"numquestions"];
	 */

	private String quizstateguid;
	private int quizid;
	private String userguid;
	private int currentquestionid;
	private long started;
	private long lastactive;
	private long finished;
	private int score;
	private int numquestions;

	public static void addQuizstates(Quizstate qs) throws SQLException
	{
//		System.err.println("Got Quizstates");

		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);
			
//			System.err.println("SCORE: " + qs.score);
			
			st = con.prepareStatement(	"INSERT INTO QuizState(quizstate_guid, quiz_id, user_guid, currentquestion_id, started, lastactive, finished, score, numquestions, synced) values(?,?,?,?,?,?,?,?,?,?) " +
										"ON DUPLICATE KEY UPDATE " +
										"currentquestion_id=VALUES(currentquestion_id), " +
										"lastactive=VALUES(lastactive), " +
										"finished=VALUES(finished), " +
										"score=VALUES(score), " +
										"numquestions=VALUES(numquestions), " +
										"synced=?");
			
			st.setString(1, qs.quizstateguid);
			st.setInt(2, qs.quizid);
			st.setString(3, qs.userguid);
			st.setInt(4, qs.currentquestionid);
			st.setLong(5, qs.started);
			st.setLong(6, qs.lastactive);
			st.setLong(7, qs.finished);
			st.setInt(8, qs.score);
			st.setInt(9, qs.numquestions);
			st.setLong(10, System.currentTimeMillis());
			st.setLong(11, System.currentTimeMillis());
			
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
	
	public static ArrayList<Quizstate> getQuizstates(String userguid, long lastsync) throws SQLException
	{
		ArrayList<Quizstate> qss = new ArrayList<Quizstate>();
		
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);
			/*
			quiz_id int(11) NOT NULL,
			user_guid varchar(80) NOT NULL,
			currentquestion_id int(11) NOT NULL,
			started bigint NOT NULL,
			lastactive bigint NOT NULL,
			finished bigint NOT NULL,
			score int(11) NOT NULL,
			numquestions int(11) NOT NULL,
			synced bigint NOT NULL,
			 */

			st = con.prepareStatement("SELECT * FROM QuizState WHERE user_guid = ? AND lastactive > ? ORDER BY started");
			
			st.setString(1, userguid);
			st.setLong(2, lastsync);

			rs = st.executeQuery();
			
			while(rs.next())
			{
				Quizstate qs = new Quizstate();
				qs.currentquestionid = rs.getInt("currentquestion_id");
				qs.finished = rs.getLong("finished");
				qs.lastactive = rs.getLong("lastactive");
				qs.numquestions = rs.getInt("numquestions");
				qs.quizid = rs.getInt("quiz_id");
				qs.quizstateguid = rs.getString("quizstate_guid");
				qs.score = rs.getInt("score");
				qs.started = rs.getLong("started");
				qs.userguid = rs.getString("user_guid");
				
				qss.add(qs);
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

		return qss;
	}
	
	public static void main(String [] args) throws Exception
	{
		Quizstate qs = new Quizstate();
		qs.currentquestionid=1;
		qs.finished=0;
		qs.lastactive=System.currentTimeMillis();
		qs.numquestions=1;
		qs.quizid=2;
		qs.score=5;
		qs.started=1000;
		qs.userguid="BJARNE";
	
		Quizstate.addQuizstates(qs);
	}
}
