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
	
	
}
