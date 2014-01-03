package com.lol.sba.quiz.db.statement;

import java.sql.PreparedStatement;
import java.sql.SQLException;

public class KikoraSqlString implements KikoraSqlType
{
	private String str;
	
	public KikoraSqlString(String str)
	{
		super();
		this.str = str;
	}
	
	@Override
	public int set(PreparedStatement stm, int offset) throws SQLException
	{
		stm.setString(offset, str);
		
		return offset + 1;
	}
}
