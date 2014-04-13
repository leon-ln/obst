package com.lol.sba.primer.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import com.lol.sba.db.util.Read;
import com.lol.sba.db.util.StatementFactory;
import com.lol.sba.db.util.value.ValueKey;

public class CaseProcedure extends ValueKey<CaseProcedure>{

	
	private static final String INSERT = "INSERT INTO CaseProcedure(description) VALUES (?)";
	
	private static final String UPDATE = "UPDATE CaseProcedure SET description = ? WHERE caseprocedure_id = ?";
	
	private static final String SELECT_ALL = "SELECT * FROM CaseProcedure";
	
	private String description;
	
	public CaseProcedure(ResultSet rs) throws SQLException
	{
		super(rs.getInt("caseprocedure_id"));
		
		this.description = rs.getString("description");
	}
	
	public CaseProcedure(int id,  String description) {
		super(id);
		this.description = description;
	}

	
	public String getDescription() {
		return description;
	}

	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(INSERT, Statement.RETURN_GENERATED_KEYS);
		
		st.setString(1, description);
		
		return st;
	}

	@Override
	public PreparedStatement createUpdate(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(UPDATE);
		
		st.setString(1, description);
		st.setInt(2, getId());
		
		return st;
	}

	@Override
	public PreparedStatement createDelete(Connection con) throws SQLException 
	{
		throw new SQLException("Not implemented");
	}
	
	public static Read<CaseProcedure> getReadAll()
	{
		return StatementFactory.create(SELECT_ALL, CaseProcedure.class);
	}

}
