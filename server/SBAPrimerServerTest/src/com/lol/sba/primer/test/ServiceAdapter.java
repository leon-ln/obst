package com.lol.sba.primer.test;

import javax.servlet.http.HttpSession;

import com.lol.sba.primer.app.servlet.PrimerServlet;
import com.lol.sba.test.util.ServiceAdapterBase;


public class ServiceAdapter extends ServiceAdapterBase
{
	public static ServiceAdapter instance = new ServiceAdapter();
	
	private ServiceAdapter()
	{
		super(new PrimerServlet());
	}

}
