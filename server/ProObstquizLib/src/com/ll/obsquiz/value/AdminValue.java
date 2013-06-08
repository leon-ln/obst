package com.ll.obsquiz.value;

import java.util.HashMap;

public class AdminValue {

	public Quiz quiz;
	public HashMap<Integer, Question> question;
	public HashMap<Question, QuestionAnswer> questionanswer;
	public HashMap<Question, QuestionOption> questionoption;
}
