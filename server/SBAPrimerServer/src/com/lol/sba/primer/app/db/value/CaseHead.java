package com.lol.sba.primer.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import com.lol.sba.db.util.Read;
import com.lol.sba.db.util.StatementFactory;
import com.lol.sba.db.util.value.ValueKey;

public class CaseHead extends ValueKey<CaseHead>{

	private static final String INSERT = "INSERT INTO CaseHead(fixPosition, fixStation, description) VALUES (?,?,?)";
	
	private static final String UPDATE = "UPDATE CaseHead SET fixPosition = ?, fixStation = ?, description = ? WHERE casehead_id = ?";
	
	private static final String SELECT_ALL = "SELECT * FROM CaseHead";
	
	private int fixPosition;
	private int fixStation;
	private String description;
	
	public CaseHead(ResultSet rs) throws SQLException
	{
		super(rs.getInt("casehead_id"));
		
		this.fixPosition = rs.getInt("fixPosition");
		this.fixStation = rs.getInt("fixStation");
		this.description = rs.getString("description");
	}
	
	public CaseHead(int id, int fixPosition, int fixStation, String description) {
		super(id);
		this.fixPosition = fixPosition;
		this.fixStation = fixStation;
		this.description = description;
	}
	
	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(INSERT, Statement.RETURN_GENERATED_KEYS);
		
		st.setInt(1, fixPosition);
		st.setInt(2, fixStation);
		st.setString(3, description);
		
		return st;
	}

	@Override
	public PreparedStatement createUpdate(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(UPDATE);
		
		st.setInt(1, fixPosition);
		st.setInt(2, fixStation);
		st.setString(3, description);
		st.setInt(4, getId());
		
		return st;
	}
	
	public static Read<CaseHead> getReadAll()
	{
		return StatementFactory.create(SELECT_ALL, CaseHead.class);
	}

	@Override
	public PreparedStatement createDelete(Connection con) throws SQLException 
	{
		throw new SQLException("Not implemented");
	}

	public int getFixPosition() {
		return fixPosition;
	}
	public int getFixStation() {
		return fixStation;
	}
	public String getDescription() {
		return description;
	}
}
