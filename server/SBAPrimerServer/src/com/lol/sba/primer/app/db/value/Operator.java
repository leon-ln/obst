package com.lol.sba.primer.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import com.lol.sba.db.util.Read;
import com.lol.sba.db.util.StatementFactory;
import com.lol.sba.db.util.value.ValueKey;

public class Operator extends ValueKey<Operator>
{

	private static final String INSERT = "INSERT INTO Operator(firstname, lastname, username, pwdhash, pwdsalt, hospital_id) VALUES (?,?,?,?,?,?)";
	
	private static final String UPDATE = "UPDATE Operator SET firstname = ?, lastname = ?, pwdhash = ? , pwdsalt = ?, hospital_id = ? WHERE username = ?";
	
	private static final String SELECT_BY_USERNAME = "SELECT * FROM Operator WHERE username = ?";
	
	private static final String SELECT_BY_HOSPITAL = "SELECT * FROM Operator WHERE hospital_id = ?";
	
	private static final String SELECT_BY_ID = "SELECT * FROM Operator WHERE operator_id = ?";
	
	private String firstname;
	private String lastname;
	private String username;
	private String pwdhash;
	private String pwdsalt;
	private int hospitalid;
	
	
	
	public Operator(String firstname, String lastname, String username,
			String pwdhash, String pwdsalt, int hospitalid) {
		super();
		this.firstname = firstname;
		this.lastname = lastname;
		this.username = username;
		this.pwdhash = pwdhash;
		this.pwdsalt = pwdsalt;
		this.hospitalid = hospitalid;
	}

	public Operator(ResultSet rs) throws SQLException
	{
		super(rs.getInt("operator_id"));
		
		this.firstname = rs.getString("firstname");
		this.lastname = rs.getString("lastname");
		this.username = rs.getString("username");
		this.pwdhash = rs.getString("pwdhash");
		this.pwdsalt = rs.getString("pwdsalt");
		this.hospitalid = rs.getInt("hospital_id");
	}
	
	public String getFirstname() {
		return firstname;
	}
	public String getLastname() {
		return lastname;
	}
	public String getUsername() {
		return username;
	}
	public String getPwdhash() {
		return pwdhash;
	}
	public String getPwdsalt() {
		return pwdsalt;
	}
	public int getHospitalId() {
		return hospitalid;
	}
	
	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(INSERT, Statement.RETURN_GENERATED_KEYS);
		
		st.setString(1, firstname);
		st.setString(2, lastname);
		st.setString(3, username);
		st.setString(4, pwdhash);
		st.setString(5, pwdsalt);
		st.setInt(6, hospitalid);
		
		return st;
	}

	@Override
	public PreparedStatement createUpdate(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(UPDATE);
		
		st.setString(1, firstname);
		st.setString(2, lastname);
		st.setString(3, pwdhash);
		st.setString(4, pwdsalt);
		st.setInt(5, hospitalid);
		st.setString(6, username);
		
		return st;
	}

	@Override
	public PreparedStatement createDelete(Connection con) throws SQLException 
	{
		throw new SQLException("Not implemented");
	}
	
	public static Read<Operator> getReadByHospital(int hospitalid)
	{
		return StatementFactory.create(SELECT_BY_HOSPITAL, Operator.class, hospitalid);
	}
	
	public static Read<Operator> getReadByUsername(String username)
	{
		return StatementFactory.create(SELECT_BY_USERNAME, Operator.class, username);
	}
	
	public static Read<Operator> getReadById(int operatorid)
	{
		 return StatementFactory.create(SELECT_BY_ID, Operator.class, operatorid);
	}
	
}
