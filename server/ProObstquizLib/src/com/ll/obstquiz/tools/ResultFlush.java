package com.ll.obstquiz.tools;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;

public class ResultFlush {

	public static void data(HttpServletResponse r, Object o) throws IOException
	{
		Gson gson = new Gson();
		String result = gson.toJson(o);

		r.setCharacterEncoding("UTF-8");
		r.setContentType("application/json");

		PrintWriter pw = new PrintWriter(r.getOutputStream());

		pw.print(result);
		pw.flush();
	}
}
