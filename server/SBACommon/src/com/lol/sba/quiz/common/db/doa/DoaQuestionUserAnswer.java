package com.lol.sba.quiz.common.db.doa;

import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.lol.sba.quiz.app.db.doa.QuestionUserAnswer;
import com.lol.sba.quiz.common.util.ConnectionBuilder;

public class DoaQuestionUserAnswer {

	public static void addQuestionUserAnswer(String userGuid, QuestionUserAnswer qs, ConnectionBuilder cb) throws SQLException
	{
		PreparedStatement st = null;

		st = cb.prepare("INSERT INTO QuestionUserAnswer(quizstate_guid, quiz_id, question_id, user_guid, answer, stamp, synced) VALUES(?,?,?,?,?,?,?) " +
				"ON DUPLICATE KEY UPDATE synced=VALUES(synced)");
		st.setString(1, qs.getQuizstateguid());
		st.setInt(2, qs.getQuizid());
		st.setInt(3, qs.getQuestionid());
		st.setString(4, userGuid);
		st.setLong(5, qs.getAnswer());
		st.setLong(6, qs.getStamp());
		st.setLong(7, System.currentTimeMillis());

		st.execute();
	}

}
