package com.lol.sba.quiz.common.db.doa;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.lol.sba.quiz.app.db.doa.QuestionImage;
import com.lol.sba.quiz.common.util.ConnectionBuilder;
import com.lol.sba.quiz.common.util.ParseVal;

public class DoaQuestionImage 
{

	public static ArrayList<QuestionImage> getQuestionImages(long lastsync, ConnectionBuilder cb) throws SQLException
	{
		ArrayList<QuestionImage> questionoptions = new ArrayList<QuestionImage>();

		//		QuestionImage qo = new QuestionImage();
		//		qo.questionid = 1;
		//		qo.url = "http://obstrep.2ldev.com/c/img/ctg_full.jpg";
		//		qo.urlthumb = "http://obstrep.2ldev.com/c/img/ctg_min.jpg";
		//		qo.title = "CTG Example";
		//		qo.cindex = 1;
		//		
		//		questionoptions.add(qo);
		//		
		//		qo = new QuestionImage();
		//		qo.questionid = 1;
		//		qo.url = "http://obstrep.2ldev.com/c/img/ctg_full.jpg";
		//		qo.urlthumb = "http://obstrep.2ldev.com/c/img/ctg_min.jpg";
		//		qo.title = "CTG Example 2";
		//		qo.cindex = 2;
		//		
		//		questionoptions.add(qo);
		//		
		//		qo = new QuestionImage();
		//		qo.questionid = 1;
		//		qo.url = "http://obstrep.2ldev.com/c/img/ctg_full.jpg";
		//		qo.urlthumb = "http://obstrep.2ldev.com/c/img/ctg_min.jpg";
		//		qo.title = "CTG Example 2";
		//		qo.cindex = 3;
		//		
		//		questionoptions.add(qo);
		//		
		//		qo = new QuestionImage();
		//		qo.questionid = 1;
		//		qo.url = "http://obstrep.2ldev.com/c/img/ctg_full.jpg";
		//		qo.urlthumb = "http://obstrep.2ldev.com/c/img/ctg_min.jpg";
		//		qo.title = "CTG Example 2";
		//		qo.cindex = 4;
		//		
		//		questionoptions.add(qo);
		//		
		//		qo = new QuestionImage();
		//		qo.questionid = 1;
		//		qo.url = "http://obstrep.2ldev.com/c/img/ctg_full.jpg";
		//		qo.urlthumb = "http://obstrep.2ldev.com/c/img/ctg_min.jpg";
		//		qo.title = "CTG Example 2";
		//		qo.cindex = 5;
		//		
		//		questionoptions.add(qo);

		PreparedStatement st = null;
		ResultSet rs = null;


		st = cb.prepare("SELECT qo.* FROM QuestionImage as qo, Question as qu, Quiz as q " +
				"WHERE qo.question_id = qu.question_id AND qu.quiz_id = q.quiz_id " +
				"AND q.deployed = 1 AND q.modified > ?" +
				" ORDER BY qo.cindex");

		st.setString(1, ParseVal.longToDateString(lastsync));

		rs = st.executeQuery();

		while (rs.next()) 
		{
			QuestionImage qo = new QuestionImage(rs);

			questionoptions.add(qo);
		}

		return questionoptions;    
	}

	/**
	 * To be used by ADMIN only
	 * @param questionid
	 * @param cb
	 * @return
	 * @throws SQLException
	 */
	public static ArrayList<QuestionImage> getQuestionImagesByQuestion(int questionid, ConnectionBuilder cb) throws SQLException
	{
		ArrayList<QuestionImage> questionoptions = new ArrayList<QuestionImage>();

		PreparedStatement st = null;
		ResultSet rs = null;

		st = cb.prepare("SELECT * FROM QuestionImage WHERE question_id =  ?  ORDER BY cindex");

		st.setInt(1, questionid);

		rs = st.executeQuery();

		while (rs.next()) 
		{
			QuestionImage qo = new QuestionImage(rs);

			questionoptions.add(qo);
		}

		return questionoptions;    
	}

	/**
	 * To be used by ADMIN only
	 * @param qo
	 * @param cb
	 * @throws SQLException
	 */
	public static void save(QuestionImage qo, ConnectionBuilder cb) throws SQLException
	{
		PreparedStatement st = null;
		
		st = cb.prepare("INSERT INTO QuestionImage(question_id, url, urlthumb, title, cindex) values(?,?,?,?,?) " +
				"ON DUPLICATE KEY UPDATE url=VALUES(url), urlthumb=VALUES(urlthumb), title=VALUES(title), cindex=VALUES(cindex)");

		st.setInt(1, qo.getQuestionid());
		st.setString(2, qo.getUrl());
		st.setString(3, qo.getUrlthumb());
		st.setString(4, qo.getTitle());
		st.setInt(5, qo.getCindex());

		st.execute();

	}

}
