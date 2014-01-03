package com.lol.sba.quiz.db.statement;

import java.sql.PreparedStatement;
import java.sql.SQLException;

public class KikoraSqlBoolean implements KikoraSqlType
{
	private boolean i;
	
	public KikoraSqlBoolean(boolean i)
	{
		super();
		this.i = i;
	}

	@Override
	public int set(PreparedStatement stm, int offset) throws SQLException
	{
		stm.setBoolean(offset, i);
		
		return offset + 1;
	}
}
