package com.lol.sba.db.util.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;


public interface Value<T>
{	
	public PreparedStatement createInsert(Connection con) throws SQLException;
	
	public PreparedStatement createUpdate(Connection con) throws SQLException;
	
	public PreparedStatement createDelete(Connection con) throws SQLException;
}
