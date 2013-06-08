package com.ll.obsquiz.value;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.ll.obstquiz.setting.DataBaseSettings;

public class CurrentUser {
	/*
	+-----------+--------------+------+-----+---------+-------+
	| Field     | Type         | Null | Key | Default | Extra |
	+-----------+--------------+------+-----+---------+-------+
	| user_guid | varchar(32)  | NO   |     | NULL    |       |
	| session   | varchar(120) | NO   |     | NULL    |       |
	| username  | text         | NO   |     | NULL    |       |
	| password  | varchar(40)  | NO   |     | NULL    |       |
	| salt      | varchar(25)  | NO   |     | NULL    |       |
	+-----------+--------------+------+-----+---------+-------+
	*/
	public enum UserRole
	{
		ADMIN("admin"),
		NORMAL("normal");
		
		String dbval;
		
		private UserRole(String dbval)
		{
			this.dbval = dbval;
		}
		
	}
	
	String session;
	String userguid;
	String username;
	String password;
	String salt;
	UserRole role;
	
	public boolean isSuper()
	{
		return role == UserRole.ADMIN;
	}
	
	
	
	public String getSession() {
		return session;
	}

	public String getUserguid() {
		return userguid;
	}

	public String getUsername() {
		return username;
	}

	public String getPassword() {
		return password;
	}

	public String getSalt() {
		return salt;
	}

	public UserRole getRole() {
		return role;
	}



	public static class SessionData
	{
		String session;
		String userguid;
		String username;
		
		public SessionData(String session, String userguid, String username) {
			super();
			this.session = session;
			this.userguid = userguid;
			this.username = username;
		}
		
		public String getSession()
		{
			return this.session;
		}
	}
	
	public SessionData getSessionData()
	{
		return new SessionData(session, userguid, username);
	}
	
	public static CurrentUser getCurrentUser(String username)
	{
		CurrentUser cu = null;
		
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);

			st = con.prepareStatement("SELECT * FROM CurrentUser WHERE username LIKE ?");
			
			st.setString(1, username);
			
			rs = st.executeQuery();

			if (rs.next()) 
			{
				cu = new CurrentUser();
				cu.password = rs.getString("password");
				cu.salt = rs.getString("salt");
				cu.session = rs.getString("session");
				cu.userguid = rs.getString("user_guid");
				cu.username = rs.getString("username");
				cu.role = UserRole.valueOf(rs.getString("role").toUpperCase());
			}

		} catch (SQLException ex) {
			Logger lgr = Logger.getLogger("");
			lgr.log(Level.SEVERE, ex.getMessage(), ex);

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
		
		return cu;
	}
	
	public static void save(CurrentUser cu) throws SQLException
	{
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);
			
			String session;
			String userguid;
			String username;
			String password;
			String salt;
			
			st = con.prepareStatement(	"INSERT INTO CurrentUser(username, user_guid, session, password, salt) VALUES(?,?,?,?,?) " +
										"ON DUPLICATE KEY UPDATE session=VALUES(session), user_guid=VALUES(user_guid), password=VALUES(password), salt=VALUES(salt)");
			st.setString(1, cu.username);
			st.setString(2, cu.userguid);
			st.setString(3, cu.session);
			st.setString(4, cu.password);
			st.setString(5, cu.salt);
			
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
}
