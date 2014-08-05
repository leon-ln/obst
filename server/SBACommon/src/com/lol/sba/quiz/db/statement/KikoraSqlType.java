package com.lol.sba.quiz.db.statement;

import java.sql.PreparedStatement;
import java.sql.SQLException;

public interface KikoraSqlType
{
	public int set(PreparedStatement stm, int offset) throws SQLException;
}
