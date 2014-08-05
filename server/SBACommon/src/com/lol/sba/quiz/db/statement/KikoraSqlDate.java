package com.lol.sba.quiz.db.statement;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class KikoraSqlDate implements KikoraSqlType
{
	private Date i;
	
	public KikoraSqlDate(Date i)
	{
		super();
		this.i = i;
	}

	@Override
	public int set(PreparedStatement stm, int offset) throws SQLException
	{
		stm.setDate(offset, i);
		
		return offset + 1;
	}
}
