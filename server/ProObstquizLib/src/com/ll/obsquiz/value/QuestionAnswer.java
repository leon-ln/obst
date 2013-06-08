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

public class QuestionAnswer {

	/*
	+-------------+---------+------+-----+---------+-------+
	| Field       | Type    | Null | Key | Default | Extra |
	+-------------+---------+------+-----+---------+-------+
	| question_id | int(11) | NO   | PRI | NULL    |       |
	| answer_id   | int(11) | NO   | PRI | NULL    |       |
	+-------------+---------+------+-----+---------+-------+
	*/
	
	private int questionid;
	private int answerid;
	
	public static ArrayList<QuestionAnswer> getQuestionAnswers(long lastsync) throws SQLException
	{
		ArrayList<QuestionAnswer> questionanswers = new ArrayList<QuestionAnswer>();
		
		Connection con = null;
        PreparedStatement st = null;
        ResultSet rs = null;

        

        try {
            con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);
             
            st = con.prepareStatement("SELECT qa.* FROM QuestionAnswer as qa, Question as qu, Quiz as q " +
            		"WHERE qa.question_id = qu.question_id AND qu.quiz_id = q.quiz_id " +
            		"AND q.deployed = 1 AND q.modified > ?");
           
//            st.setInt(1, mazindex);
            st.setString(1, ParseVal.longToDateString(lastsync));
            
            rs = st.executeQuery();

            while (rs.next()) 
            {
            	QuestionAnswer qo = new QuestionAnswer();
            	qo.answerid = rs.getInt("answer_id");
            	qo.questionid = rs.getInt("question_id");
                questionanswers.add(qo);
            }
        } finally {
            try {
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
        
        return questionanswers;    
	}
	
	public static ArrayList<QuestionAnswer> getQuestionAnswersByQuestion(int questionid) throws SQLException
	{
		ArrayList<QuestionAnswer> questionanswers = new ArrayList<QuestionAnswer>();
		
		Connection con = null;
        PreparedStatement st = null;
        ResultSet rs = null;

        

        try {
            con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);
             
            st = con.prepareStatement("SELECT * FROM QuestionAnswer WHERE question_id =  ?");
           
            st.setInt(1, questionid);
            
            rs = st.executeQuery();

            while (rs.next()) 
            {
            	QuestionAnswer qo = new QuestionAnswer();
            	qo.answerid = rs.getInt("answer_id");
            	qo.questionid = rs.getInt("question_id");
                questionanswers.add(qo);
            }
        } finally {
            try {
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
        
        return questionanswers;    
	}
	
	public static void save(QuestionAnswer qa) throws SQLException
	{
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);

			st = con.prepareStatement("INSERT INTO QuestionAnswer(question_id, answer_id) values(?,?) " +
									  "ON DUPLICATE KEY UPDATE answer_id=answer_id");
			
			st.setInt(1, qa.getQuestionid());
			st.setInt(2, qa.getAnswerid());


			st.execute();
			

		} 
		finally {
			try {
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

			} catch (SQLException ex) {
				Logger lgr = Logger.getLogger("");
				lgr.log(Level.WARNING, ex.getMessage(), ex);
			}
		}
	}

	public static void remove(QuestionAnswer qa) throws SQLException
	{
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);

			st = con.prepareStatement("DELETE FROM QuestionAnswer WHERE question_id = ? AND answer_id = ?");
			
			st.setInt(1, qa.getQuestionid());
			st.setInt(2, qa.getAnswerid());


			st.execute();
			

		} 
		finally {
			try {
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

			} catch (SQLException ex) {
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

	public int getAnswerid() {
		return answerid;
	}

	public void setAnswerid(int answerid) {
		this.answerid = answerid;
	}
	
	
}
