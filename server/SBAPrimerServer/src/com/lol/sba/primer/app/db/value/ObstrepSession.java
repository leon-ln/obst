package com.lol.sba.primer.app.db.value;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.lol.sba.db.util.DatabaseReader;
import com.lol.sba.db.util.Read;
import com.lol.sba.db.util.StatementFactory;
import com.lol.sba.db.util.value.Value;

public class ObstrepSession implements Value<ObstrepSession>{

	private static final String INSERT = "INSERT INTO ObstrepSession(session_guid, session_type, ref_id) VALUES (?,?,?) ON DUPLICATE KEY UPDATE session_type = VALUES(session_type), ref_id = VALUES(ref_id)";
	
	private static final String SELECT_ALL = "SELECT * FROM ObstrepSession";
	
	public enum SessionType
	{
		OPERATOR,
		HOSPITAL;
	
		public static SessionType get(String typeAsString)
		{
			for(SessionType st : SessionType.values())
			{
				if(st.name().equalsIgnoreCase(typeAsString))
				{
					return st;
				}
			}
			
			return null;
		}
	}
	
	
	private String sessionguid;
	private SessionType sessionType;
	private int refId;
	
	
	public ObstrepSession(String sessionGuid, SessionType sessionType, int refId) {
		super();
		this.sessionguid = sessionGuid;
		this.sessionType = sessionType;
		this.refId = refId;
	}
	
	public ObstrepSession(ResultSet rs) throws SQLException
	{
		this.sessionguid = rs.getString("session_guid");
		this.sessionType = SessionType.get(rs.getString("session_type"));
		this.refId = rs.getInt("ref_id");
	}
	
	public String getSessionGuid() {
		return sessionguid;
	}
	public SessionType getSessionType() {
		return sessionType;
	}
	public int getRefId() {
		return refId;
	}
	
	@Override
	public PreparedStatement createInsert(Connection con) throws SQLException 
	{
		PreparedStatement st = con.prepareStatement(INSERT);
		
		 st.setString(1, this.getSessionGuid());
         st.setString(2, this.getSessionType().name().toLowerCase());
         st.setInt(3, this.getRefId());
         
         return st;
	}

	@Override
	public PreparedStatement createUpdate(Connection con) throws SQLException
	{
		return this.createInsert(con);
	}

	@Override
	public PreparedStatement createDelete(Connection con) throws SQLException 
	{
		throw new SQLException("Not implemented");
	}
	
	public static Read<ObstrepSession> getReadAll()
	{
		return StatementFactory.create(SELECT_ALL, ObstrepSession.class);
	}

	public SessionData getSessionData() throws SQLException
	{
		int operatorid;
		int hospitalid;
		int persistent;
		
		if(sessionType == SessionType.HOSPITAL)
		{
			operatorid = -1;
			hospitalid = refId;
			persistent = 0;
		}
		else
		{
			operatorid = refId;
			Operator o = DatabaseReader.readSingle(Operator.getReadById(operatorid));
			hospitalid = o.getHospitalId();
			persistent = 1;
		}
		
		return new SessionData(operatorid, hospitalid, sessionguid, persistent);
	}
	
	
}
