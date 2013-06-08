package com.ll.obstrep.value;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.ll.obstrep.servlet.Obstrep;

public class ObstrepSession {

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
	
	public String getSessionGuid() {
		return sessionguid;
	}
	public SessionType getSessionType() {
		return sessionType;
	}
	public int getRefId() {
		return refId;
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
			hospitalid = Operator.getHospitalId(operatorid);
			persistent = 1;
		}
		
		return new SessionData(operatorid, hospitalid, sessionguid, persistent);
	}
	
	public static void addObstrepSession(ObstrepSession session) throws SQLException
	{
		Connection con = null;
        PreparedStatement st = null;

        try {
            con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);
            
            st = con.prepareStatement("INSERT INTO ObstrepSession(session_guid, session_type, ref_id) VALUES (?,?,?)");
           
            st.setString(1, session.getSessionGuid());
            st.setString(2, session.getSessionType().name().toLowerCase());
            st.setInt(3, session.getRefId());
            
            st.execute();

        } 
        finally {
            try {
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
	}
}
