package com.lol.sba.primer.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.lol.sba.db.util.Read;
import com.lol.sba.db.util.StatementFactory;
import com.lol.sba.db.util.value.Value;

public class CaseProcedureOption implements Value<CaseProcedureOption>{

	private static final String INSERT = "INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES (?,?,?) ON DUPLICATE KEY UPDATE otext=VALUES(otext)";

	private static final String SELECT_ALL = "SELECT * FROM CasePorcedureOption";
	
	private int caseprocedureid;
	private int optionid;
	private String otext;
	
	protected CaseProcedureOption(ResultSet rs) throws SQLException
	{
		this.caseprocedureid = rs.getInt("caseprocedure_id");
		this.optionid = rs.getInt("option_id");
		this.otext = rs.getString("otext");
	}
	
	public CaseProcedureOption(int caseprocedureid, int optionid, String otext) {
		super();
		this.caseprocedureid = caseprocedureid;
		this.optionid = optionid;
		this.otext = otext;
	}
	
	public int getId() {
		return caseprocedureid;
	}
	

	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(INSERT);
		
		st.setInt(1, caseprocedureid);
		st.setInt(2, optionid);
		st.setString(3, otext);
		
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
	
	public static Read<CaseProcedureOption> getReadAll()
	{
		return StatementFactory.create(SELECT_ALL, CaseProcedureOption.class);
	}

}
