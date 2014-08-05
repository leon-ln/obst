package com.lol.sba.quiz.db.statement;

import java.sql.PreparedStatement;
import java.sql.SQLException;

public class KikoraSqlIntArray implements KikoraSqlType
{
	private int [] is;
	
	public KikoraSqlIntArray(int [] is)
	{
		super();
		this.is = is;
	}

	@Override
	public int set(PreparedStatement stm, int offset) throws SQLException
	{
		for(int i = 0; i < is.length; i++)
		{
			stm.setInt(offset++, is[i]);
		}
		
		return offset;
	}

}
