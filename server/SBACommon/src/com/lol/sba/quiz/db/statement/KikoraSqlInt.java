package com.lol.sba.quiz.db.statement;

import java.sql.PreparedStatement;
import java.sql.SQLException;

public class KikoraSqlInt implements KikoraSqlType
{
	private int i;
	
	public KikoraSqlInt(int i)
	{
		super();
		this.i = i;
	}

	@Override
	public int set(PreparedStatement stm, int offset) throws SQLException
	{
		stm.setInt(offset, i);
		
		return offset + 1;
	}
}
