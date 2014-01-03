package com.lol.sba.quiz.db.statement;

import java.sql.PreparedStatement;
import java.sql.SQLException;

public class KikoraSqlLongArray implements KikoraSqlType
{
	private long [] vals;
	
	public KikoraSqlLongArray(long [] vals)
	{
		super();
		this.vals = vals;
	}

	@Override
	public int set(PreparedStatement stm, int offset) throws SQLException
	{
		for(int i = 0; i < vals.length; i++)
		{
			stm.setLong(offset++, vals[i]);
		}
		
		return offset;
	}
}
