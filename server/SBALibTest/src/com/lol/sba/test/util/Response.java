package com.lol.sba.test.util;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Collection;
import java.util.Locale;

import javax.servlet.ServletOutputStream;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletResponse;

public class Response implements HttpServletResponse
{
	ByteArrayOutputStream buffer= new ByteArrayOutputStream();
	
	private ServletOutputStream output = new ServletOutputStream()
	{
		@Override
		public void write(int arg0) throws IOException 
		{
			buffer.write(arg0);
		}

		@Override
		public void flush() throws IOException 
		{
			super.flush();
				
			//buffer.reset();
		}
	};
	
	public String getResponseBody()
	{
		return buffer.toString();
	}
	
	@Override
	public void flushBuffer() throws IOException {
		
	}

	@Override
	public int getBufferSize() {
		
		return 0;
	}

	@Override
	public String getCharacterEncoding() {
		return "UTF-8";
	}

	@Override
	public Locale getLocale() {
		
		return null;
	}

	@Override
	public ServletOutputStream getOutputStream() throws IOException {
		
		return output;
	}

	@Override
	public PrintWriter getWriter() throws IOException {
		
		return null;
	}

	@Override
	public boolean isCommitted() {
		
		return false;
	}

	@Override
	public void reset() {
		
	}

	@Override
	public void resetBuffer() {
		
	}

	@Override
	public void setBufferSize(int arg0) {
		
	}

	@Override
	public void setContentLength(int arg0) {
		
	}

	@Override
	public void setContentType(String arg0) {
		
	}

	@Override
	public void setLocale(Locale arg0) {
		
	}

	@Override
	public void addCookie(Cookie arg0) {
		
	}

	@Override
	public void addDateHeader(String arg0, long arg1) {
		
	}

	@Override
	public void addHeader(String arg0, String arg1) {
		
	}

	@Override
	public void addIntHeader(String arg0, int arg1) {
		
	}

	@Override
	public boolean containsHeader(String arg0) {
		
		return false;
	}

	@Override
	public String encodeRedirectUrl(String arg0) {
		
		return null;
	}

	@Override
	public String encodeRedirectURL(String arg0) {
		
		return null;
	}

	@Override
	public String encodeUrl(String arg0) {
		
		return null;
	}

	@Override
	public String encodeURL(String arg0) {
		
		return null;
	}

	@Override
	public void sendError(int arg0, String arg1) throws IOException 
	{
		System.err.println("Error response("+arg0+"): " + arg1);
	}

	@Override
	public void sendError(int arg0) throws IOException 
	{
		sendError(arg0, "No message provided");
	}

	@Override
	public void sendRedirect(String arg0) throws IOException {
		
	}

	@Override
	public void setDateHeader(String arg0, long arg1) {
			
	}

	@Override
	public void setHeader(String arg0, String arg1) {
		
	}

	@Override
	public void setIntHeader(String arg0, int arg1) {
		
	}

	@Override
	public void setStatus(int arg0, String arg1) {
			
	}

	@Override
	public void setStatus(int arg0) {
		
	}

	@Override
	public String getContentType()
	{
		return null;
	}

	@Override
	public void setCharacterEncoding(String arg0)
	{
	}

	@Override
	public String getHeader(String arg0) {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public Collection<String> getHeaderNames() {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public Collection<String> getHeaders(String arg0) {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public int getStatus() {
		// TODO Auto-generated method stub
		return 0;
	}
}
