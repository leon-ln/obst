package com.lol.sba.quiz.common.db.doa;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Calendar;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.ll.obstquiz.setting.DataBaseSettings;
import com.ll.obstquiz.tools.ParseVal;

public class QuizStart 
{
	private long startdate = System.currentTimeMillis();

	public static QuizStart getQuizStart() throws SQLException
	{
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;
		QuizStart q = new QuizStart();
		
		try 
		{
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);

			st = con.prepareStatement("SELECT * FROM QuizStart");

			rs = st.executeQuery();

			if (rs.next()) 
			{
				q.startdate = rs.getLong("startdate");
			}
		} 
		finally 
		{
			try 
			{
				if (rs != null) {  rs.close(); }
				if (st != null) {  st.close(); }
				if (con != null) { con.close(); }

			} 
			catch (SQLException ex) {
				Logger lgr = Logger.getLogger("");
				lgr.log(Level.WARNING, ex.getMessage(), ex);
			}
		}

		return q;    
	}

	@Override
	public String toString() {
		return "QuizStart [startdate=" + startdate + "]";
	}
	
	public static void main(String [] args)
	{
		Calendar cal = Calendar.getInstance();
		
		cal.set(Calendar.MONTH, Calendar.MARCH);
		cal.set(Calendar.DAY_OF_MONTH, 18);
		cal.set(Calendar.HOUR_OF_DAY, 12);
		cal.set(Calendar.MINUTE, 0);
		cal.set(Calendar.SECOND, 1);
		
		System.out.println("Startdate: " + cal.getTimeInMillis());
		System.out.println("Startdate: " + ParseVal.longToDateString(cal.getTimeInMillis()));
	}
}
