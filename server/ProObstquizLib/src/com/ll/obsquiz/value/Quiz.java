package com.ll.obsquiz.value;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.ll.obstquiz.setting.DataBaseSettings;
import com.ll.obstquiz.tools.ParseVal;

public class Quiz {
	/*
	+----------+------------+------+-----+---------+----------------+
	| Field    | Type       | Null | Key | Default | Extra          |
	+----------+------------+------+-----+---------+----------------+
	| quiz_id  | int(11)    | NO   | PRI | NULL    | auto_increment |
	| deployed | tinyint(1) | YES  |     | 0       |                |
	| enabled  | tinyint(1) | YES  |     | 0       |                |
	+----------+------------+------+-----+---------+----------------+
	 */

	private int quizid = 0;
	private int cindex;
	private int numquestions;
	private String name;
	private long modified;
	private boolean deployed = false;
	private boolean enabled = false;


	public static void save(Quiz quiz) throws SQLException
	{
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);
			
			if(quiz.quizid > 0)
			{
				st = con.prepareStatement("UPDATE Quiz set deployed=?, enabled=?, name=?, numquestions=? WHERE quiz_id=?");
				st.setInt(5, quiz.quizid);
				st.setInt(4, quiz.numquestions);

			}
			else
			{
				quiz.cindex = getNextQuizIndex();
				
				st = con.prepareStatement("INSERT INTO Quiz(deployed,enabled,name, cindex, numquestions) values(?,?,?,?,?)", Statement.RETURN_GENERATED_KEYS);
				st.setInt(4, quiz.cindex);
				st.setInt(5, quiz.numquestions);
			}
			st.setBoolean(1, quiz.deployed);
			st.setBoolean(2, quiz.enabled);
			st.setString(3, quiz.name);
			
			st.execute();

			if(quiz.quizid < 1)
			{
				rs = st.getGeneratedKeys();
				if(rs.next())
				{
					quiz.quizid = rs.getInt(1);
//					st = con.prepareStatement("UPDATE Quiz set cindex=? WHERE quiz_id = ?");
//					st.setInt(1, quiz.quizid);
//					st.setInt(2, quiz.quizid);
				}
				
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
	}

	public static ArrayList<Quiz> getQuizes(boolean superuser, long lastSync) throws SQLException
	{
		ArrayList<Quiz> quizes = new ArrayList<Quiz>();

		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;


		try 
		{
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);

			if(superuser)
			{
				st = con.prepareStatement("SELECT * from Quiz");
//				st = con.prepareStatement("SELECT q.*, count(qu.quiz_id) as realnumquestions FROM Quiz as q, Question as qu WHERE q.quiz_id = qu.quiz_id group by qu.quiz_id");
				rs = st.executeQuery();

				System.err.println("Super users get quizes");
				
				while (rs.next()) 
				{
					Quiz q = new Quiz();
					q.deployed = rs.getBoolean("deployed");
					q.enabled = rs.getBoolean("enabled");
					q.modified = rs.getTimestamp("modified").getTime();
					q.name = rs.getString("name");
					q.quizid = rs.getInt("quiz_id");
					q.cindex = rs.getInt("cindex");
					q.numquestions = rs.getInt("numquestions");

					quizes.add(q);
				}
			}
			else
			{
				st = con.prepareStatement("SELECT q.*, count(qu.quiz_id) as realnumquestions FROM Quiz as q, Question as qu WHERE  q.deployed = ? AND q.modified > ? AND q.quiz_id = qu.quiz_id group by qu.quiz_id");
				st.setBoolean(1, true);
				st.setString(2, ParseVal.longToDateString(lastSync));
				
				rs = st.executeQuery();

				System.err.println("Regular users get quizes");

				
				while (rs.next()) 
				{
					Quiz q = new Quiz();
					q.deployed = rs.getBoolean("deployed");
					q.enabled = rs.getBoolean("enabled");
					q.modified = rs.getTimestamp("modified").getTime();
					q.name = rs.getString("name");
					q.quizid = rs.getInt("quiz_id");
					q.cindex = rs.getInt("cindex");
					q.numquestions = rs.getInt("realnumquestions");

					quizes.add(q);
				}
			}
			
		} 
		finally 
		{
			try 
			{
				if (rs != null) {  rs.close(); }
				if (st != null) {  st.close(); }
				if (con != null) { con.close();}

			} 
			catch (SQLException ex) {
				Logger lgr = Logger.getLogger("");
				lgr.log(Level.WARNING, ex.getMessage(), ex);
			}
		}

		return quizes;    
	}

	public static ArrayList<Quiz> getQuiz(int quizid) throws SQLException
	{
		ArrayList<Quiz> quizes = new ArrayList<Quiz>();

		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;



		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);

			st = con.prepareStatement("SELECT * FROM Quiz WHERE quiz_id = ?");

			st.setInt(1, quizid);

			rs = st.executeQuery();

			while (rs.next()) 
			{
				Quiz q = new Quiz();
				q.deployed = rs.getBoolean("deployed");
				q.enabled = rs.getBoolean("enabled");
				q.modified = rs.getTimestamp("modified").getTime();
				q.name = rs.getString("name");
				q.quizid = rs.getInt("quiz_id");

				quizes.add(q);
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

		return quizes;    
	}
	
	public static int getNextQuizIndex()
	{
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);

			st = con.prepareStatement("SELECT MAX(cindex) FROM Quiz");

			rs = st.executeQuery();

			if (rs.next()) 
			{
				return rs.getInt(1) + 1;
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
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

		return -1;    
	}

	public int getQuizid() {
		return quizid;
	}

	public String getName() {
		return name;
	}

	public long getModified() {
		return modified;
	}

	public boolean isDeployed() {
		return deployed;
	}

	public boolean isEnabled() {
		return enabled;
	}

	public void setQuizid(int quizid) {
		this.quizid = quizid;
	}

	public void setName(String name) {
		this.name = name;
	}

	public void setModified(long modified) {
		this.modified = modified;
	}

	public void setDeployed(boolean deployed) {
		this.deployed = deployed;
	}

	public void setEnabled(boolean enabled) {
		this.enabled = enabled;
	}

	public int getCindex() {
		return cindex;
	}

	public void setCindex(int cindex) {
		this.cindex = cindex;
	}

	public int getNumquestions() {
		return numquestions;
	}

	public void setNumquestions(int numquestions) {
		this.numquestions = numquestions;
	}
}
