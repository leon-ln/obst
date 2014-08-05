package com.lol.sba.quiz.db.statement;

import java.sql.PreparedStatement;
import java.sql.SQLException;

public class KikoraSqlLong implements KikoraSqlType
{
	private long i;
	
	public KikoraSqlLong(long i)
	{
		super();
		this.i = i;
	}

	@Override
	public int set(PreparedStatement stm, int offset) throws SQLException
	{
		stm.setLong(offset, i);
		
		return offset + 1;
	}
}
