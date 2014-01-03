package com.lol.sba.quiz.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.lol.sba.db.util.Read;
import com.lol.sba.db.util.StatementFactory;
import com.lol.sba.db.util.value.ValueUniqueKey;
import com.lol.sba.quiz.db.statement.PreStatement;


public class CurrentUser implements ValueUniqueKey<CurrentUser> 
{
	
	private static final String INSERT = "INSERT INTO CurrentUser(username, user_guid, session, password, salt) " +
			"VALUES(?,?,?,?,?) ON DUPLICATE KEY UPDATE " +
			"session=VALUES(session), user_guid=VALUES(user_guid), password=VALUES(password), salt=VALUES(salt)";
	
	private static final String SELECT_BY_UNIQUE = "SELECT * FROM CurrentUser WHERE username = ?";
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
	
	
	public CurrentUser(ResultSet rs) throws SQLException 
	{
		this.password = rs.getString("password");
		this.salt = rs.getString("salt");
		this.session = rs.getString("session");
		this.userguid = rs.getString("user_guid");
		this.username = rs.getString("username");
		this.role = UserRole.valueOf(rs.getString("role").toUpperCase());
	}
	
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

	

	public void setUserguid(String userguid) {
		this.userguid = userguid;
	}

	public void setSession(String session) {
		this.session = session;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public void setSalt(String salt) {
		this.salt = salt;
	}

	public void setRole(UserRole role) {
		this.role = role;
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

	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(INSERT);
		
		st.setString(1, this.username);
		st.setString(2, this.userguid);
		st.setString(3, this.session);
		st.setString(4, this.password);
		st.setString(5, this.salt);
		
		return st;
	}

	@Override
	public PreparedStatement createUpdate(Connection con) throws SQLException 
	{
		return createInsert(con);
	}

	@Override
	public PreparedStatement createDelete(Connection con) throws SQLException 
	{
		throw new SQLException("Not implemented");
	}

	@Override
	public Read<CurrentUser> getLoadByUnique() 
	{
		return StatementFactory.create(SELECT_BY_UNIQUE, CurrentUser.class, this.username);
	}

	@Override
	public void merge(CurrentUser v) 
	{
		this.password = v.password;
		this.role = v.role;
		this.salt = v.salt;
		this.session = v.session;
		this.userguid = v.userguid;
		this.username = v.username;
	}
	
	
	
}
