package com.lol.sba.quiz.common.db.doa;

import java.util.HashMap;

public class AdminValue {

	public DoQuiz quiz;
	public HashMap<Integer, DoaQuestion> question;
	public HashMap<DoaQuestion, DoaQuestionAnswer> questionanswer;
	public HashMap<DoaQuestion, DoaQuestionOption> questionoption;
}
