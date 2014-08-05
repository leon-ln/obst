package com.lol.sba.primer.app.db.value;

public class SessionData {

	int operatorid;
	int hospitalid;
	String session;
	int persistent;
	
	public SessionData(int operatorid, int hospitalid, String session, int persistent) 
	{
		super();
		this.operatorid = operatorid;
		this.hospitalid = hospitalid;
		this.session = session;
		this.persistent = persistent;
	}

	public int getOperatorid() {
		return operatorid;
	}

	public int getHospitalid() {
		return hospitalid;
	}

	public String getSession() {
		return session;
	}

	public int getPersistent() {
		return persistent;
	}
	
	
	
}
