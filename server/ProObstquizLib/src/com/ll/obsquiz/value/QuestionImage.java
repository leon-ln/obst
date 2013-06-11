package com.ll.obsquiz.value;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.ll.obstquiz.setting.DataBaseSettings;
import com.ll.obstquiz.tools.ParseVal;

public class QuestionImage 
{
	private int questionid;
	private String url;
	private String urlthumb;
	private String title;
	private int cindex;
	
	public static ArrayList<QuestionImage> getQuestionImages(long lastsync) throws SQLException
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
		
		Connection con = null;
        PreparedStatement st = null;
        ResultSet rs = null;

        try 
        {
            con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);
             
            st = con.prepareStatement("SELECT qo.* FROM QuestionImage as qo, Question as qu, Quiz as q " +
            		"WHERE qo.question_id = qu.question_id AND qu.quiz_id = q.quiz_id " +
            		"AND q.deployed = 1 AND q.modified > ?" +
            		" ORDER BY qo.cindex");
           
            st.setString(1, ParseVal.longToDateString(lastsync));
            
            rs = st.executeQuery();

            while (rs.next()) 
            {
            	QuestionImage qo = new QuestionImage();
            	qo.cindex = rs.getInt("cindex");
            	qo.questionid = rs.getInt("question_id");
                qo.url = rs.getString("url");
                qo.urlthumb = rs.getString("urlthumb");
                qo.title = rs.getString("title");
                
                questionoptions.add(qo);
            }
        } 
        finally 
        {
            try 
            {
                if (rs != null) {
                    rs.close();
                }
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
        
        return questionoptions;    
	}
	
	public static ArrayList<QuestionImage> getQuestionImagesByQuestion(int questionid) throws SQLException
	{
		ArrayList<QuestionImage> questionoptions = new ArrayList<QuestionImage>();
		
		Connection con = null;
        PreparedStatement st = null;
        ResultSet rs = null;

        

        try {
            con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);
             
            st = con.prepareStatement("SELECT * FROM QuestionImage WHERE question_id =  ?  ORDER BY cindex");
           
            st.setInt(1, questionid);
            
            rs = st.executeQuery();

            while (rs.next()) 
            {
            	QuestionImage qo = new QuestionImage();
            	qo.cindex = rs.getInt("cindex");
            	qo.questionid = rs.getInt("question_id");
                qo.url = rs.getString("url");
                qo.urlthumb = rs.getString("urlthumb");
                qo.title = rs.getString("title");
                
                questionoptions.add(qo);
            }
        } 
        finally 
        {
            try 
            {
                if (rs != null) {
                    rs.close();
                }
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
        
        return questionoptions;    
	}
	
	public static void save(QuestionImage qo) throws SQLException
	{
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try 
		{
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);

			st = con.prepareStatement("INSERT INTO QuestionImage(question_id, url, urlthumb, title, cindex) values(?,?,?,?,?) " +
									  "ON DUPLICATE KEY UPDATE url=VALUES(url), urlthumb=VALUES(urlthumb), title=VALUES(title), cindex=VALUES(cindex)");
			
			st.setInt(1, qo.getQuestionid());
			st.setString(2, qo.getUrl());
			st.setString(3, qo.getUrlthumb());
			st.setString(4, qo.getTitle());
			st.setInt(5, qo.getCindex());

			st.execute();
		} 
		finally 
		{
			try 
			{
				if (rs != null)
				{
					rs.close();
				}
				if (st != null) {
					st.close();
				}
				if (con != null) {
					con.close();
				}

			} 
			catch (SQLException ex) {
				Logger lgr = Logger.getLogger("");
				lgr.log(Level.WARNING, ex.getMessage(), ex);
			}
		}
	}

	public int getQuestionid() {
		return questionid;
	}

	public void setQuestionid(int questionid) {
		this.questionid = questionid;
	}

	public String getUrl() {
		return url;
	}

	public void setUrl(String url) {
		this.url = url;
	}

	public String getUrlthumb() {
		return urlthumb;
	}

	public void setUrlthumb(String urlthumb) {
		this.urlthumb = urlthumb;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public int getCindex() {
		return cindex;
	}

	public void setCindex(int cindex) {
		this.cindex = cindex;
	}

	@Override
	public String toString() {
		return "QuestionImage [questionid=" + questionid + ", url=" + url
				+ ", urlthumb=" + urlthumb + ", title=" + title + ", cindex="
				+ cindex + "]";
	}
}
