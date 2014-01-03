package com.lol.sba.quiz.db.statement;

import java.sql.PreparedStatement;
import java.sql.SQLException;

public class KikoraSqlFloat implements KikoraSqlType
{
	private float i;
	
	public KikoraSqlFloat(float i)
	{
		super();
		this.i = i;
	}

	@Override
	public int set(PreparedStatement stm, int offset) throws SQLException
	{
		stm.setFloat(offset, i);
		
		return offset + 1;
	}
}
