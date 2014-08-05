package com.lol.sba.quiz.app.servlet;

import java.sql.SQLException;
import java.util.List;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.lol.sba.quiz.app.db.value.DoaCurrentUser;
import com.lol.sba.quiz.common.db.value.CurrentUser;
import com.lol.sba.quiz.common.util.ConnectionBuilder;
import com.lol.sba.quiz.common.util.PasswordHasher;

public class DeviceSession {

	public static final DeviceSession instance = new DeviceSession();

	private ConcurrentHashMap<String, CurrentUser> sessions = new ConcurrentHashMap<String, CurrentUser>();

	private DeviceSession()
	{
		ConnectionBuilder cb = null;

		try 
		{
			cb = ConnectionBuilder.create();

			List<CurrentUser> cus = DoaCurrentUser.getCurrentUsers(cb);

			for(CurrentUser cu : cus)
			{
				if(!cu.getSession().equals(""))
				{
					sessions.put(cu.getSession(), cu);
				}
			}

		} catch (SQLException ex) {
			Logger lgr = Logger.getLogger("");
			lgr.log(Level.SEVERE, ex.getMessage(), ex);

		} finally 
		{
			cb.close();
		}
	}

	/**
	 * Checks if there is a session with the given guid.
	 * If there is then it is checked if the given operator is logged in for the given session guid.
	 * @param sessionGuid
	 * @param operatorId
	 * @return true if operator has a session
	 */
	public boolean isAuthenticated(String session)
	{
		return sessions.containsKey(session);
	}

	public CurrentUser forceAuthenticate(String username, ConnectionBuilder cb) throws SQLException
	{
		CurrentUser cu = DoaCurrentUser.getCurrentUser(username, cb);

		if(cu.getSession().equals(""))
		{
			cu.setSession(UUID.randomUUID().toString());
			cu.setUserguid(UUID.randomUUID().toString());

			DoaCurrentUser.save(cu, cb);
		}

		sessions.put(cu.getSession(), cu);

		return cu;
	}

	public CurrentUser authenticate(String username, String password, ConnectionBuilder cb) throws SQLException
	{
		CurrentUser cu = DoaCurrentUser.getCurrentUser(username, cb);

		if(cu != null)
		{
			if(PasswordHasher.isCorrect(password, cu.getSalt(), cu.getPassword()))
			{
				if(cu.getSession().equals(""))
				{
					cu.setSession(UUID.randomUUID().toString());
					cu.setUserguid(UUID.randomUUID().toString());

					DoaCurrentUser.save(cu, cb);
				}

				sessions.put(cu.getSession(), cu);

				return cu;
			}
		}

		return null;
	}


	public CurrentUser getSession(String session)
	{
		return sessions.get(session);
	}

}
