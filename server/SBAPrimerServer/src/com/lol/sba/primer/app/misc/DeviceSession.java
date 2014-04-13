package com.lol.sba.primer.app.misc;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;

import com.lol.sba.db.util.DatabaseReader;
import com.lol.sba.db.util.DatabaseWriter;
import com.lol.sba.primer.app.db.value.Hospital;
import com.lol.sba.primer.app.db.value.ObstrepSession;
import com.lol.sba.primer.app.db.value.ObstrepSession.SessionType;
import com.lol.sba.primer.app.db.value.Operator;
import com.lol.sba.primer.app.db.value.SessionData;
import com.lol.sba.quiz.common.util.PasswordHasher;

public class DeviceSession {

	public static final String HOSPITAL_PASSWORD = "obstetricsrule";
	
	public static final DeviceSession instance = new DeviceSession();

	private ConcurrentHashMap<String, ObstrepSession> sessions = new ConcurrentHashMap<String, ObstrepSession>();

	private DeviceSession()
	{
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		ArrayList<ObstrepSession> osessions = DatabaseReader.readMulti(ObstrepSession.getReadAll());
		
		for(ObstrepSession osession : osessions)
		{
			sessions.put(osession.getSessionGuid(), osession);
		}
		
//		try {
//			con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);
//
//			st = con.prepareStatement("SELECT * FROM ObstrepSession");
//			
//			rs = st.executeQuery();
//
//			while (rs.next()) 
//			{
//				String session_guid = rs.getString("session_guid");
//				SessionType session_type = SessionType.get(rs.getString("session_type"));
//				int ref_id = rs.getInt("ref_id");
//				
//				if(session_type != null)
//				{
//					ObstrepSession session = new ObstrepSession(session_guid, session_type, ref_id);
//					sessions.put(session.getSessionGuid(), session);
//				}
//			}
//
//		} catch (SQLException ex) {
//			Logger lgr = Logger.getLogger("");
//			lgr.log(Level.SEVERE, ex.getMessage(), ex);
//
//		} finally {
//			try {
//				if (rs != null) {
//					rs.close();
//				}
//				if (st != null) {
//					st.close();
//				}
//				if (con != null) {
//					con.close();
//				}
//
//			} catch (SQLException ex) {
//				Logger lgr = Logger.getLogger("");
//				lgr.log(Level.WARNING, ex.getMessage(), ex);
//			}
//		}
	}

	/**
	 * Checks if there is a session with the given guid.
	 * If there is then it is checked if the given operator is logged in for the given session guid.
	 * @param sessionGuid
	 * @param operatorId
	 * @return true if operator has a session
	 */
	public boolean isAuthenticated(String sessionGuid) throws SQLException
	{
		
		return sessions.containsKey(sessionGuid);
//		ObstrepSession session = sessions.get(sessionGuid);
//		
//		if(session.getSessionType().equals(SessionType.OPERATOR))
//		{
//			return operatorId == session.getRefId();
//		}
//		else //SessionType == Hospital
//		{
//			int hospitalId = Operator.getHospitalId(operatorId);
//			
//			return hospitalId == session.getRefId();
//		}
		
	}

	public SessionData authenticate(String username, String password) throws SQLException
	{
//		Operator operator = Operator.getOperator(username);
		
		Operator operator = DatabaseReader.readSingle(Operator.getReadByUsername(username));
		
		System.out.println("DeviceSession: operator: " + operator);
		
		if(operator != null)
		{
			if(PasswordHasher.isCorrect(password, operator.getPwdsalt(), operator.getPwdhash()))
			{
				ObstrepSession session = new ObstrepSession(UUID.randomUUID().toString(), SessionType.OPERATOR, operator.getId());
				
//				ObstrepSession.addObstrepSession(session);
				
				DatabaseWriter.save(session);
				
				sessions.put(session.getSessionGuid(), session);
				
				return session.getSessionData();
			}
			System.out.println("Not correct pwd");
		}
		
		return null;
	}
	
	public SessionData authenticate(int hospitalId, String password) throws SQLException
	{
//		Hospital hospital = Hospital.getHospital(hospitalId);
		
		Hospital hospital = DatabaseReader.readSingle(Hospital.getReadById(hospitalId));
		
		if(hospital != null && HOSPITAL_PASSWORD.equals(password))
		{
			ObstrepSession session = new ObstrepSession(UUID.randomUUID().toString(), SessionType.HOSPITAL, hospitalId);
		
//			ObstrepSession.addObstrepSession(session);
			
			DatabaseWriter.save(session);
			
			sessions.put(session.getSessionGuid(), session);
			
			return session.getSessionData();
		}
		
		return null;
	}
	
	public ObstrepSession getSession(String sessionGuid)
	{
		return sessions.get(sessionGuid);
	}


	public static void main(String [] args)
	{
		for(int i=0 ; i < 20 ; i++)
		{
			System.out.println("GUID: " + UUID.randomUUID().toString());
		}
	}
}
