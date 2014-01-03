package com.lol.sba.quiz.common.util;

import java.io.InputStream;
import java.io.Reader;
import java.math.BigDecimal;
import java.net.URL;
import java.sql.Array;
import java.sql.Blob;
import java.sql.Clob;
import java.sql.Connection;
import java.sql.Date;
import java.sql.DriverManager;
import java.sql.NClob;
import java.sql.ParameterMetaData;
import java.sql.PreparedStatement;
import java.sql.Ref;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.RowId;
import java.sql.SQLException;
import java.sql.SQLWarning;
import java.sql.SQLXML;
import java.sql.Statement;
import java.sql.Time;
import java.sql.Timestamp;
import java.util.Calendar;
import java.util.Map;
import java.util.logging.Level;
import java.util.logging.Logger;

public class ConnectionBuilder
{
	Connection con = null;
	PreparedStatement st = null;
	ResultSet rs = null;

	private ConnectionBuilder() throws SQLException
	{
		this.con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);
	}

	public void close()
	{
		try {
			if (rs != null) {
				rs.close();
			}
			if (st != null) {
				st.close();
			}
			if (con != null) {
				con.close();
			}

		} catch (SQLException ex) {
			Logger lgr = Logger.getLogger("");
			lgr.log(Level.WARNING, ex.getMessage(), ex);
		}
	}
	
	public PreparedStatement prepare(String sql) throws SQLException
	{
		this.st = con.prepareStatement(sql); 
		return st;
	}
	
	public PreparedStatement prepare(String sql, int key) throws SQLException
	{
		this.st = con.prepareStatement(sql, key); 
		return st;
	}

	public static ConnectionBuilder create() throws SQLException
	{
		return new ConnectionBuilder();
	}


	public ResultSet executeQuery(String sql) throws SQLException {
		this.rs = st.executeQuery(sql);
		return this.rs;
	}

	public ResultSet getResultSet() throws SQLException {
		this.rs = st.getResultSet();
		return rs;
	}

	public ResultSet getGeneratedKeys() throws SQLException {
		this.rs = st.getGeneratedKeys();
		return rs;
	}

	public ResultSet executeQuery() throws SQLException {
		this.rs = st.executeQuery();
		return this.rs;
	}
	
}
