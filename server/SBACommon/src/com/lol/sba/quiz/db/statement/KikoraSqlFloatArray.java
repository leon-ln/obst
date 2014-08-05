package com.lol.sba.quiz.db.statement;

import java.sql.PreparedStatement;
import java.sql.SQLException;

public class KikoraSqlFloatArray implements KikoraSqlType
{
	private float [] vals;
	
	public KikoraSqlFloatArray(float [] vals)
	{
		super();
		this.vals = vals;
	}

	@Override
	public int set(PreparedStatement stm, int offset) throws SQLException
	{
		for(int i = 0; i < vals.length; i++)
		{
			stm.setFloat(offset++, vals[i]);
		}
		
		return offset;
	}
}
