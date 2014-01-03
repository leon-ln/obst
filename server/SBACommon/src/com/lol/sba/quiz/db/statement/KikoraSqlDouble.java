package com.lol.sba.quiz.db.statement;

import java.sql.PreparedStatement;
import java.sql.SQLException;

public class KikoraSqlDouble implements KikoraSqlType
{
	private double i;
	
	public KikoraSqlDouble(double i)
	{
		super();
		this.i = i;
	}

	@Override
	public int set(PreparedStatement stm, int offset) throws SQLException
	{
		stm.setDouble(offset, i);
		
		return offset + 1;
	}
}
