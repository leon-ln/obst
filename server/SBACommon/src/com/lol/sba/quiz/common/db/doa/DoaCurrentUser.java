package com.lol.sba.quiz.common.db.doa;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.lol.sba.quiz.app.db.doa.CurrentUser;
import com.lol.sba.quiz.common.util.ConnectionBuilder;

public class DoaCurrentUser {
	
	public static CurrentUser getCurrentUser(String username, ConnectionBuilder cb) throws SQLException
	{
		CurrentUser cu = null;

		PreparedStatement st = null;
		ResultSet rs = null;
		
		st = cb.prepare("SELECT * FROM CurrentUser WHERE username LIKE ?");

		st.setString(1, username);

		rs = cb.executeQuery();

		if (rs.next()) 
		{
			cu = new CurrentUser(rs);
		}

		return cu;
	}
	
	public static List<CurrentUser> getCurrentUsers(ConnectionBuilder cb) throws SQLException
	{
		List<CurrentUser> cus = new ArrayList<>();
		
		ResultSet rs = null;
		
		cb.prepare("SELECT * FROM CurrentUser");

		rs = cb.executeQuery();

		while (rs.next()) 
		{
			cus.add(new CurrentUser(rs));
		}

		return cus;
	}

	public static void save(CurrentUser cu, ConnectionBuilder cb) throws SQLException
	{

		PreparedStatement st = null;
		ResultSet rs = null;

			st = cb.prepare("INSERT INTO CurrentUser(username, user_guid, session, password, salt) VALUES(?,?,?,?,?) " +
							"ON DUPLICATE KEY UPDATE session=VALUES(session), user_guid=VALUES(user_guid), password=VALUES(password), salt=VALUES(salt)");
			st.setString(1, cu.getUsername());
			st.setString(2, cu.getUserguid());
			st.setString(3, cu.getSession());
			st.setString(4, cu.getPassword());
			st.setString(5, cu.getSalt());

			st.execute();
	}
}
