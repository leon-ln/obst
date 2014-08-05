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
	private long synced;

	public static void addQuizstates(String userGuid, Quizstate qs, int version) throws SQLException
	{
//		System.err.println("Got Quizstates");

		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);
			
//			System.err.println("SCORE: " + qs.score);
			
			st = con.prepareStatement(	"INSERT INTO QuizState(quizstate_guid, quiz_id, user_guid, currentquestion_id, started, lastactive, finished, score, numquestions, synced, version) values(?,?,?,?,?,?,?,?,?,?,?) " +
										"ON DUPLICATE KEY UPDATE " +
										"currentquestion_id=VALUES(currentquestion_id), " +
										"lastactive=VALUES(lastactive), " +
										"finished=VALUES(finished), " +
										"score=VALUES(score), " +
										"numquestions=VALUES(numquestions)," +
										"version=VALUES(version), " +
										"synced=?");
			
			st.setString(1, qs.quizstateguid);
			st.setInt(2, qs.quizid);
			st.setString(3, userGuid);
			st.setInt(4, qs.currentquestionid);
			st.setLong(5, qs.started);
			st.setLong(6, qs.lastactive);
			st.setLong(7, qs.finished);
			st.setInt(8, qs.score);
			st.setInt(9, qs.numquestions);
			st.setLong(10, System.currentTimeMillis());
			st.setInt(11, version);
			st.setLong(12, System.currentTimeMillis());
			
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
	
	public static ArrayList<Quizstate> getQuizstates(String userguid, long lastsync, int reqVersion) throws SQLException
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
			st.setString(2, ParseVal.longToDateString(lastsync));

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
				qs.synced = rs.getLong("synced");
				
				/* Check version requested, new version has currentquestionid from 1 to 11 and does not allow
				 * 0 valued (11 means quiz is finished). Old version had from 0 to 9 and allowed for -1 values.
				 */
				int dbVersion = rs.getInt("version");
				
				if(dbVersion != reqVersion)
				{
					if(reqVersion == 1)
					{
						if(qs.currentquestionid < 0)
						{
							continue;
						}
						
						qs.currentquestionid += 1;
						
						if(qs.currentquestionid == qs.numquestions)
						{
							//  New client advances the current question id beyond the
							// number of questions and uses it to check it a new state should
							// be created.
							qs.currentquestionid = qs.numquestions + 1;
						}
					}
					else
					{
						qs.currentquestionid -= 1;
					}
				}
				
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

	@Override
	public String toString() {
		return "Quizstate [quizstateguid=" + quizstateguid + ", quizid="
				+ quizid + ", userguid=" + userguid + ", currentquestionid="
				+ currentquestionid + ", started=" + started + ", lastactive="
				+ lastactive + ", finished=" + finished + ", score=" + score
				+ ", numquestions=" + numquestions + ", synced=" + synced + "]";
	}

	public String getUserguid() {
		return userguid;
	}
}
