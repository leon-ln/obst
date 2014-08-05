package com.lol.sba.primer.app.db.value;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.lol.sba.db.util.Read;
import com.lol.sba.db.util.StatementFactory;
import com.lol.sba.db.util.value.Value;
import com.lol.sba.quiz.common.util.ParseVal;

public class Candidate implements Value<Candidate>
{

	private static final String INSERT = "INSERT INTO Candidate(candidate_guid, firstname, lastname, hospital_id, lastactive, synced) VALUES (?,?,?,?,?,?) ON DUPLICATE KEY UPDATE hospital_id = hospital_id";
	
	private static final String SELECT_AFTER_MODIFIED = "SELECT * FROM Candidate WHERE modified >  ?";
	
	private String guid;
	private String firstname;
	private String lastname;
	private int hospitalid;
	private long modified;
	private long lastactive;
	
	
	public Candidate(ResultSet rs) throws SQLException
	{
		this.firstname = rs.getString("firstname");
        this.guid = rs.getString("candidate_guid");
        this.hospitalid = rs.getInt("hospital_id");
        this.lastname = rs.getString("lastname");
        this.modified = rs.getTimestamp("modified").getTime();
        this.lastactive = rs.getTimestamp("lastactive").getTime();
	}
	
	
	
	public Candidate(String guid, String firstname, String lastname,
			int hospitalid, long modified, long lastactive) {
		super();
		this.guid = guid;
		this.firstname = firstname;
		this.lastname = lastname;
		this.hospitalid = hospitalid;
		this.modified = modified;
		this.lastactive = lastactive;
	}



	public String getGuid() {
		return guid;
	}
	public String getFirstname() {
		return firstname;
	}
	public String getLastname() {
		return lastname;
	}
	public int getHospitalId() {
		return hospitalid;
	}
	
	public long getModified(){
		return modified;
	}
	
	public long getLastactive()
	{
		return lastactive;
	}
	
	
	
	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(INSERT);
        
        st.setString(1, this.getGuid());
        st.setString(2, this.getFirstname());
        st.setString(3, this.getLastname());
        st.setInt(4, this.getHospitalId());
        st.setTimestamp(5, new Timestamp(this.getLastactive()));
        st.setLong(6, System.currentTimeMillis());
        
        return st;
	}
	@Override
	public PreparedStatement createUpdate(Connection con) throws SQLException 
	{
		return this.createInsert(con);
	}
	@Override
	public PreparedStatement createDelete(Connection con) throws SQLException 
	{
		throw new SQLException("Not implemented");
	}
	
	public static Read<Candidate> getReadAfterModified(long time)
	{
		return StatementFactory.create(SELECT_AFTER_MODIFIED, Candidate.class, ParseVal.longToDateString(time));
	}
	
}
