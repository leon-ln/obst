package com.lol.sba.quiz.app.db.value;

import java.util.Calendar;

import com.lol.sba.quiz.common.util.ParseVal;

public class QuizStart 
{
	/*
	 * TODO: Expand to be individual for each person
	 */
	private long startdate = System.currentTimeMillis();

	@Override
	public String toString() {
		return "QuizStart [startdate=" + startdate + "]";
	}
	
	public static void main(String [] args)
	{
		Calendar cal = Calendar.getInstance();
		
		cal.set(Calendar.MONTH, Calendar.MARCH);
		cal.set(Calendar.DAY_OF_MONTH, 18);
		cal.set(Calendar.HOUR_OF_DAY, 12);
		cal.set(Calendar.MINUTE, 0);
		cal.set(Calendar.SECOND, 1);
		
		System.out.println("Startdate: " + cal.getTimeInMillis());
		System.out.println("Startdate: " + ParseVal.longToDateString(cal.getTimeInMillis()));
	}
}
