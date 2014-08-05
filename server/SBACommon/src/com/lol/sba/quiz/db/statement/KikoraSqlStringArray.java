package com.lol.sba.quiz.db.statement;

import java.sql.PreparedStatement;
import java.sql.SQLException;

public class KikoraSqlStringArray implements KikoraSqlType
{
	private String [] strs;
	
	public KikoraSqlStringArray(String [] strs)
	{
		super();
		this.strs = strs;
	}

	@Override
	public int set(PreparedStatement stm, int offset) throws SQLException
	{
		for(int i = 0; i < strs.length; i++)
		{
			stm.setString(offset++, strs[i]);
		}
		
		return offset;
	}
}
