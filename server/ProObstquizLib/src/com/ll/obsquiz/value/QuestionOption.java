package com.ll.obsquiz.value;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;

import org.apache.commons.lang.StringEscapeUtils;

import com.ll.obstquiz.setting.DataBaseSettings;
import com.ll.obstquiz.tools.ParseVal;

public class QuestionOption {

	/*
	 * +-------------+---------+------+-----+---------+-------+
| Field       | Type    | Null | Key | Default | Extra |
+-------------+---------+------+-----+---------+-------+
| question_id | int(11) | NO   | PRI | NULL    |       |
| option_id   | int(11) | NO   | PRI | NULL    |       |
| otext       | text    | NO   |     | NULL    |       |
+-------------+---------+------+-----+---------+-------+

	 */
	
	private int questionid;
	private int optionid;
	private String otext;
	
	public static ArrayList<QuestionOption> getQuestionOptions(long lastsync, int version) throws SQLException
	{
		ArrayList<QuestionOption> questionoptions = new ArrayList<QuestionOption>();
		
		Connection con = null;
        PreparedStatement st = null;
        ResultSet rs = null;

        

        try {
            con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);
             
            st = con.prepareStatement("SELECT qo.* FROM QuestionOption as qo, Question as qu, Quiz as q " +
            		"WHERE qo.question_id = qu.question_id AND qu.quiz_id = q.quiz_id " +
            		"AND q.deployed = 1 AND q.modified > ?" +
            		" ORDER BY option_id");
           
//            st.setInt(1, mazindex);
            st.setString(1, ParseVal.longToDateString(lastsync));
            
            rs = st.executeQuery();

            while (rs.next()) 
            {
            	QuestionOption qo = new QuestionOption();
            	qo.optionid = rs.getInt("option_id");
            	qo.questionid = rs.getInt("question_id");
                qo.otext = rs.getString("otext");
                
                boolean html = rs.getBoolean("html");
                
                if(!html && version == 1)
                {
                	qo.otext = StringEscapeUtils.escapeHtml(qo.otext).replaceAll("\\n", "\n<br>");
                }
                
                questionoptions.add(qo);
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
        
        return questionoptions;    
	}
	
	public static ArrayList<QuestionOption> getQuestionOptionsByQuestion(int questionid) throws SQLException
	{
		ArrayList<QuestionOption> questionoptions = new ArrayList<QuestionOption>();
		
		Connection con = null;
        PreparedStatement st = null;
        ResultSet rs = null;

        

        try {
            con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);
             
            st = con.prepareStatement("SELECT * FROM QuestionOption WHERE question_id =  ?  ORDER BY option_id");
           
            st.setInt(1, questionid);
            
            rs = st.executeQuery();

            while (rs.next()) 
            {
            	QuestionOption qo = new QuestionOption();
            	qo.optionid = rs.getInt("option_id");
            	qo.questionid = rs.getInt("question_id");
                qo.otext = rs.getString("otext");
                questionoptions.add(qo);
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
        
        return questionoptions;    
	}
	
	public static void save(QuestionOption qo) throws SQLException
	{
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(DataBaseSettings.url, DataBaseSettings.user, DataBaseSettings.pwd);

			st = con.prepareStatement("INSERT INTO QuestionOption(question_id, option_id, otext) values(?,?,?) " +
									  "ON DUPLICATE KEY UPDATE otext=VALUES(otext)");
			
			st.setInt(1, qo.getQuestionid());
			st.setInt(2, qo.getOptionid());
			st.setString(3, qo.getOtext());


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

	public int getOptionid() {
		return optionid;
	}

	public void setOptionid(int optionid) {
		this.optionid = optionid;
	}

	public String getOtext() {
		return otext;
	}

	public void setOtext(String otext) {
		this.otext = otext;
	}
	
}
