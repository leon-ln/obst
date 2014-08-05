package com.lol.sba.quiz.common.db.doa;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.lol.sba.quiz.app.db.doa.QuestionUserAnswerSum;
import com.lol.sba.quiz.common.util.ConnectionBuilder;

public class DoaQuestionUserAnswerSum {


	public static void addQuestionUserAnswer(String userGuid, QuestionUserAnswerSum qs, ConnectionBuilder cb) throws SQLException
	{
		PreparedStatement st = null;

		st = cb.prepare("INSERT INTO QuestionUserAnswerSum(quizstate_guid, quiz_id, question_id, user_guid, correct, stamp, synced) VALUES(?,?,?,?,?,?,?) " +
				"ON DUPLICATE KEY UPDATE synced=synced, correct=VALUES(correct)");

		st.setString(1, qs.getQuizstateguid());
		st.setInt(2, qs.getQuizid());
		st.setInt(3, qs.getQuestionid());
		st.setString(4, userGuid);
		st.setInt(5, qs.getAnswer());
		st.setLong(6, qs.getStamp());
		st.setLong(7, System.currentTimeMillis());

		st.execute();

	}

}
