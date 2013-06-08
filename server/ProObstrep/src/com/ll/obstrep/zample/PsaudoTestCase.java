package com.ll.obstrep.zample;

import java.util.ArrayList;
import java.util.Random;

import com.ll.obstrep.value.CaseHead;

public class PsaudoTestCase {

	private static  Random rand = new Random();
	
	public static ArrayList<CaseHead> get()
	{
		ArrayList<CaseHead> testcases = new ArrayList<CaseHead>();
		
		for(int i = 0; i < 20; i++)
		{
//			CaseHead testcase = new CaseHead(i, rand.nextInt(20)+1, rand.nextInt(11), "This a auto generated test case\n\n#" + (i+1), 1);
//			
//			testcases.add(testcase);
		}
		
		return testcases;
	}
}
