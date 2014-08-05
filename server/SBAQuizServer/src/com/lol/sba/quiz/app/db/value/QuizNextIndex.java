package com.lol.sba.quiz.app.db.value;

import java.sql.ResultSet;
import java.sql.SQLException;

import com.lol.sba.db.util.Read;
import com.lol.sba.db.util.StatementFactory;


public class QuizNextIndex 
{
	private int nextindex;

	public QuizNextIndex(ResultSet rs) throws SQLException
	{
		this.nextindex = rs.getInt("nextindex");
	}
	
	public int getIndex()
	{
		return this.nextindex;
	}
	
	public static Read<QuizNextIndex> getNext()
	{
		return StatementFactory.create("SELECT MAX(cindex) AS nextindex FROM Quiz",QuizNextIndex.class);
	}
	
}
