package com.lol.sba.quiz.db.statement;

import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Timestamp;

public class KikoraSqlTimestamp implements KikoraSqlType
{
	private Timestamp i;
	
	public KikoraSqlTimestamp(Timestamp i)
	{
		super();
		this.i = i;
	}

	@Override
	public int set(PreparedStatement stm, int offset) throws SQLException
	{
		stm.setTimestamp(offset, i);
		
		return offset + 1;
	}
}
