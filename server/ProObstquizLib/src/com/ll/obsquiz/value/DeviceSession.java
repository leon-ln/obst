package com.ll.obsquiz.value;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.ll.obstquiz.setting.DataBaseSettings;

public class DeviceSession {
	
	public static final DeviceSession instance = new DeviceSession();

	private ConcurrentHashMap<String, CurrentUser> sessions = new ConcurrentHashMap<String, CurrentUser>();

	private DeviceSession()
	{
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);

			st = con.prepareStatement("SELECT * FROM CurrentUser");
			
			rs = st.executeQuery();

			while (rs.next()) 
			{
				CurrentUser cu = new CurrentUser();
				cu.password = rs.getString("password");
				cu.salt = rs.getString("salt");
				cu.session = rs.getString("session");
				cu.userguid = rs.getString("user_guid");
				cu.username = rs.getString("username");
				
				if(!cu.session.equals(""))
				{
					sessions.put(cu.session, cu);
				}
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
	}

	/**
	 * Checks if there is a session with the given guid.
	 * If there is then it is checked if the given operator is logged in for the given session guid.
	 * @param sessionGuid
	 * @param operatorId
	 * @return true if operator has a session
	 */
	public boolean isAuthenticated(String session) throws SQLException
	{
		return sessions.containsKey(session);
	}
	
	public CurrentUser forceAuthenticate(String username) throws SQLException
	{
		CurrentUser cu = CurrentUser.getCurrentUser(username);
		
		if(cu.session.equals(""))
		{
			cu.session = UUID.randomUUID().toString();
			cu.userguid = UUID.randomUUID().toString();
			
			CurrentUser.save(cu);
		}
	
		sessions.put(cu.session, cu);
		
		return cu;
	}

	public CurrentUser authenticate(String username, String password) throws SQLException
	{
		CurrentUser cu = CurrentUser.getCurrentUser(username);
		
		if(cu != null)
		{
			if(PasswordHasher.isCorrect(password, cu.salt, cu.password))
			{
				if(cu.session.equals(""))
				{
					cu.session = UUID.randomUUID().toString();
					cu.userguid = UUID.randomUUID().toString();
					
					CurrentUser.save(cu);
				}
			
				sessions.put(cu.session, cu);
				
				return cu;
			}
		}
		
		return null;
	}
	
	
	public CurrentUser getSession(String session)
	{
		return sessions.get(session);
	}


	public static void main(String [] args)
	{
		for(int i=0 ; i < 20 ; i++)
		{
			System.out.println("GUID: " + UUID.randomUUID().toString());
		}
		
	}
}
