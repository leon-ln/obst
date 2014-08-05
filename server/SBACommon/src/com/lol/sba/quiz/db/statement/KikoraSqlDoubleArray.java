package com.lol.sba.quiz.db.statement;

import java.sql.PreparedStatement;
import java.sql.SQLException;

public class KikoraSqlDoubleArray implements KikoraSqlType
{
	private double [] vals;
	
	public KikoraSqlDoubleArray(double [] vals)
	{
		super();
		this.vals = vals;
	}

	@Override
	public int set(PreparedStatement stm, int offset) throws SQLException
	{
		for(int i = 0; i < vals.length; i++)
		{
			stm.setDouble(offset++, vals[i]);
		}
		
		return offset;
	}
}
