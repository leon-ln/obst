package com.lol.sba.primer.test;

import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.lol.sba.db.util.DatabaseWriter;
import com.lol.sba.primer.app.db.value.Candidate;
import com.lol.sba.primer.app.db.value.CandidateCaseHead;
import com.lol.sba.primer.app.db.value.CandidateCaseProcedure;
import com.lol.sba.primer.app.db.value.CandidateCaseProcedureGlobal;
import com.lol.sba.primer.app.db.value.CandidateCaseProcedureOption;
import com.lol.sba.primer.app.db.value.CaseHead;
import com.lol.sba.primer.app.db.value.CaseProcedure;
import com.lol.sba.primer.app.db.value.CaseProcedureOption;
import com.lol.sba.primer.app.db.value.Hospital;
import com.lol.sba.primer.app.db.value.Operator;
import com.lol.sba.primer.app.db.value.Session;
import com.lol.sba.primer.app.db.value.SessionCase;
import com.lol.sba.primer.app.db.value.SessionState;
import com.lol.sba.quiz.common.util.PasswordHasher;
import com.lol.sba.quiz.common.util.PasswordHasher.PasswordHash;

public class DefaultData 
{
	public static final Gson GSON = new GsonBuilder().create();

	
	private static long beforeCenter;
	
	public static long getBeforeCenter()
	{
		return beforeCenter;
	}
	
	private static long atCenter;
	
	public static long getAtCenter()
	{
		return atCenter;
	}
	
	private static long afterCenter;
	
	public static long getAfterCenter()
	{
		return afterCenter;
	}
	
	private static long now;
	
	public static long getNow()
	{
		return now;
	}
	
	static Hospital hospital;
	
	static Operator operator;
	
	static Candidate ca1;
	static Candidate ca2;
	static Candidate ca3;
	static Candidate ca4;
	static Candidate ca5;
	static Candidate ca6;
	
	static CaseProcedure cp1;
	static CaseProcedure cp2;
	static CaseProcedure cp3;
	
	static CaseProcedureOption cpo1_1;
	static CaseProcedureOption cpo1_2;
	static CaseProcedureOption cpo1_3;
	static CaseProcedureOption cpo2_1;
	static CaseProcedureOption cpo2_2;
	static CaseProcedureOption cpo2_3;
	static CaseProcedureOption cpo3_1;
	static CaseProcedureOption cpo3_2;
	static CaseProcedureOption cpo3_3;
	
	static CaseHead ch1;
	static CaseHead ch2;
	static CaseHead ch3;
	
	static Session s1;
	static Session s2;
	
	static SessionCase sc1;
	static SessionCase sc2;
	static SessionCase sc3;
	static SessionCase sc4;
	static SessionCase sc5;
	static SessionCase sc6;
	
	public static void build()
	{
	
		Calendar calender = Calendar.getInstance();
		
		calender.clear();
		calender.set(2012, 0, 1);
		beforeCenter = calender.getTimeInMillis();
		
		calender.clear();
		calender.set(2013, 5, 1);
		atCenter = calender.getTimeInMillis();
		
		calender.clear();
		calender.set(2013, 7, 1);
		afterCenter = calender.getTimeInMillis();
		
		calender.clear();
		calender.set(2013, 10,1);
		now = calender.getTimeInMillis();
		
		hospital = new Hospital("Test 1");
		DatabaseWriter.save(hospital);
		
		PasswordHash pwd = PasswordHasher.generatePasswordHash("password");
		operator = new Operator("Operator 1","","op1",pwd.getHash(),pwd.getSalt(),hospital.getId());
		DatabaseWriter.save(operator);
		
		ca1 = new Candidate("aa","ca 1","ca 2",hospital.getId(),System.currentTimeMillis(),System.currentTimeMillis());
		DatabaseWriter.save(ca1);
		ca2 = new Candidate("bb","ca 2","ca 2",hospital.getId(),System.currentTimeMillis(),System.currentTimeMillis());
		DatabaseWriter.save(ca2);
		ca3 = new Candidate("cc","ca 3","ca 3",hospital.getId(),System.currentTimeMillis(),System.currentTimeMillis());
		DatabaseWriter.save(ca3);
		ca4 = new Candidate("dd","ca 4","ca 4",hospital.getId(),System.currentTimeMillis(),System.currentTimeMillis());
		DatabaseWriter.save(ca4);
		ca5 = new Candidate("ee","ca 5","ca 5",hospital.getId(),System.currentTimeMillis(),System.currentTimeMillis());
		DatabaseWriter.save(ca5);
		ca6 = new Candidate("ff","ca 6","ca 6",hospital.getId(),System.currentTimeMillis(),System.currentTimeMillis());
		DatabaseWriter.save(ca6);
		
		cp1 = new CaseProcedure(-1, "CP1");
		cp2 = new CaseProcedure(-1, "CP2");
		cp3 = new CaseProcedure(-1, "CP3");
		
		DatabaseWriter.save(cp1);
		DatabaseWriter.save(cp2);
		DatabaseWriter.save(cp3);
		
		cpo1_1 = new CaseProcedureOption(cp1.getId(), 1, "CPO 1 1");
		cpo1_2 = new CaseProcedureOption(cp1.getId(), 2, "CPO 1 2");
		cpo1_3 = new CaseProcedureOption(cp1.getId(), 3, "CPO 1 3");
		cpo2_1 = new CaseProcedureOption(cp2.getId(), 1, "CPO 2 1");
		cpo2_2 = new CaseProcedureOption(cp2.getId(), 2, "CPO 2 2");
		cpo2_3 = new CaseProcedureOption(cp2.getId(), 3, "CPO 2 3");
		cpo3_1 = new CaseProcedureOption(cp3.getId(), 1, "CPO 3 1");
		cpo3_2 = new CaseProcedureOption(cp3.getId(), 2, "CPO 3 2");
		cpo3_3 = new CaseProcedureOption(cp3.getId(), 3, "CPO 3 3");
		
		DatabaseWriter.save(cpo1_1);
		DatabaseWriter.save(cpo1_2);
		DatabaseWriter.save(cpo1_3);
		DatabaseWriter.save(cpo2_1);
		DatabaseWriter.save(cpo2_2);
		DatabaseWriter.save(cpo2_3);
		DatabaseWriter.save(cpo3_1);
		DatabaseWriter.save(cpo3_2);
		DatabaseWriter.save(cpo3_3);
		
		ch1 = new CaseHead(-1, 1, 1, "Head 1");
		ch2 = new CaseHead(-1, 1, 1, "Head 2");
		ch3 = new CaseHead(-1, 1, 1, "Head 3");
		

		
		DatabaseWriter.save(ch1);
		DatabaseWriter.save(ch2);
		DatabaseWriter.save(ch3);
		
		s1 = new Session(-1,1);
		s2 = new Session(-1,2);
		
		DatabaseWriter.save(s1);
		DatabaseWriter.save(s2);
		
		sc1 = new SessionCase(1,cp1.getId(),0,0);
		sc2 = new SessionCase(1,cp2.getId(),0,1);
		sc3 = new SessionCase(1,ch1.getId(),1,2);
		
		sc4 = new SessionCase(2,cp3.getId(),0,0);
		sc5 = new SessionCase(2,ch2.getId(),1,1);
		sc6 = new SessionCase(2,ch3.getId(),1,2);
		
		DatabaseWriter.save(sc1);
		DatabaseWriter.save(sc2);
		DatabaseWriter.save(sc3);
		DatabaseWriter.save(sc4);
		DatabaseWriter.save(sc5);
		DatabaseWriter.save(sc6);
	}

	public static List<CandidateCaseProcedure> getCandidateCaseProcedures()
	{
		List<CandidateCaseProcedure> ccps = new ArrayList<>();
		
		CandidateCaseProcedure ccp1 = new CandidateCaseProcedure(1,"aa",1,1,beforeCenter,0,null);
		ccps.add(ccp1);
		CandidateCaseProcedure ccp2 = new CandidateCaseProcedure(1,"aa",1,2,beforeCenter,0,null);
		ccps.add(ccp2);
		CandidateCaseProcedure ccp3 = new CandidateCaseProcedure(1,"aa",1,3,now,0,null);
		ccps.add(ccp3);
		CandidateCaseProcedure ccp4 = new CandidateCaseProcedure(1,"bb",1,1,beforeCenter,0,null);
		ccps.add(ccp4);
		CandidateCaseProcedure ccp5 = new CandidateCaseProcedure(1,"bb",1,2,beforeCenter,0,null);
		ccps.add(ccp5);
		CandidateCaseProcedure ccp6 = new CandidateCaseProcedure(1,"bb",1,3,now,0,null);
		ccps.add(ccp6);
		
		return ccps;
		
	}
	
	public static List<CandidateCaseProcedureOption> getCandidateCaseProcedureOptions()
	{
		List<CandidateCaseProcedureOption> ccpos = new ArrayList<>();
		
		CandidateCaseProcedureOption ccpo1 = new CandidateCaseProcedureOption(1, "aa", 1, cp1.getId(), 1, 1);
		ccpos.add(ccpo1);
		CandidateCaseProcedureOption ccpo2 = new CandidateCaseProcedureOption(1, "aa", 1, cp1.getId(), 2, 1);
		ccpos.add(ccpo2);
		CandidateCaseProcedureOption ccpo3 = new CandidateCaseProcedureOption(1, "aa", 1, cp2.getId(), 1, 1);
		ccpos.add(ccpo3);
		CandidateCaseProcedureOption ccpo4 = new CandidateCaseProcedureOption(1, "aa", 1, cp2.getId(), 2, 1);
		ccpos.add(ccpo4);
		CandidateCaseProcedureOption ccpo5 = new CandidateCaseProcedureOption(1, "bb", 1, cp1.getId(), 1, 1);
		ccpos.add(ccpo5);
		CandidateCaseProcedureOption ccpo6 = new CandidateCaseProcedureOption(1, "bb", 1, cp1.getId(), 2, 1);
		ccpos.add(ccpo6);
		CandidateCaseProcedureOption ccpo7 = new CandidateCaseProcedureOption(1, "bb", 1, cp3.getId(), 1, 1);
		ccpos.add(ccpo7);
		CandidateCaseProcedureOption ccpo8 = new CandidateCaseProcedureOption(1, "bb", 1, cp3.getId(), 2, 1);
		ccpos.add(ccpo8);
		
		return ccpos;
	}
	
	public static List<CandidateCaseProcedureGlobal> getCandidateCaseProcedureGlobal()
	{
		List<CandidateCaseProcedureGlobal> ccpgs = new ArrayList<>();
		
		CandidateCaseProcedureGlobal ccpg1 = new CandidateCaseProcedureGlobal(1, "aa", 1, 1, 5, 1);
		ccpgs.add(ccpg1);
		CandidateCaseProcedureGlobal ccpg2 = new CandidateCaseProcedureGlobal(1, "aa", 1, 2, 5, 1);
		ccpgs.add(ccpg2);
		CandidateCaseProcedureGlobal ccpg3 = new CandidateCaseProcedureGlobal(1, "aa", 1, 3, 5, 1);
		ccpgs.add(ccpg3);
		CandidateCaseProcedureGlobal ccpg4 = new CandidateCaseProcedureGlobal(1, "bb", 1, 1, 5, 1);
		ccpgs.add(ccpg4);
		CandidateCaseProcedureGlobal ccpg5 = new CandidateCaseProcedureGlobal(1, "bb", 1, 2, 5, 1);
		ccpgs.add(ccpg5);
		CandidateCaseProcedureGlobal ccpg6 = new CandidateCaseProcedureGlobal(1, "bb", 1, 3, 5, 1);
		ccpgs.add(ccpg6);
		
		return ccpgs;

	}
	
	public static List<CandidateCaseHead> getCandidateCaseHeads()
	{
		List<CandidateCaseHead> cchs = new ArrayList<>();
		
		CandidateCaseHead cch1 = new CandidateCaseHead(1, "aa", 1, 1, 1, 1, beforeCenter, 0, null);
		cchs.add(cch1);
		CandidateCaseHead cch2 = new CandidateCaseHead(1, "aa", 1, 2, 1, 1, beforeCenter, 0, null);
		cchs.add(cch2);
		CandidateCaseHead cch3 = new CandidateCaseHead(1, "aa", 1, 3, 1, 1, now, 0, null);
		cchs.add(cch3);
		CandidateCaseHead cch4 = new CandidateCaseHead(1, "bb", 1, 1, 1, 1, beforeCenter, 0, null);
		cchs.add(cch4);
		CandidateCaseHead cch5 = new CandidateCaseHead(1, "bb", 1, 2, 1, 1, beforeCenter, 0, null);
		cchs.add(cch5);
		CandidateCaseHead cch6 = new CandidateCaseHead(1, "bb", 1, 3, 1, 1, now, 0, null);
		cchs.add(cch6);
		
		return cchs;
		
	}
	
	public static List<Candidate> getCandidate()
	{
		List<Candidate> cand = new ArrayList<>();
		
		Candidate can = new Candidate("gg","ca 7","ca 7",hospital.getId(),System.currentTimeMillis(),System.currentTimeMillis());
		
		cand.add(can);
		
		return cand;
	}
	
	public static List<SessionState> getSessionStates(String devicesession)
	{
		List<SessionState> sss = new ArrayList<>();
		
		SessionState ss1 = new SessionState(
				s1.getId(), 
				ca1.getGuid(),
				operator.getId(),
				beforeCenter,
				beforeCenter,
				beforeCenter,
				devicesession);
		sss.add(ss1);
		
		SessionState ss2 = new SessionState(
				s1.getId(), 
				ca2.getGuid(),
				operator.getId(),
				beforeCenter,
				beforeCenter,
				beforeCenter,
				devicesession);
		sss.add(ss2);
		
		SessionState ss3 = new SessionState(
				s1.getId(), 
				ca3.getGuid(),
				operator.getId(),
				beforeCenter,
				afterCenter,
				afterCenter,
				devicesession);
		sss.add(ss3);
		
		SessionState ss4 = new SessionState(
				s2.getId(), 
				ca3.getGuid(),
				operator.getId(),
				beforeCenter,
				afterCenter,
				afterCenter,
				devicesession);
		sss.add(ss4);
		
		return sss;
	}

	
}
