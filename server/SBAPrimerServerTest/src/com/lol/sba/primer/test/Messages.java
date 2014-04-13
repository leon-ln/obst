package com.lol.sba.primer.test;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.util.MissingResourceException;
import java.util.ResourceBundle;

public class Messages
{
	private static final String BUNDLE_NAME = "com.lol.sba.primer.test.messages"; //$NON-NLS-1$

	private static final ResourceBundle RESOURCE_BUNDLE = ResourceBundle.getBundle(BUNDLE_NAME);
	
	private static String lastKey;

	private Messages()
	{
	}

	public static String getLastKey()
	{
		return lastKey;
	}
	
	public static String getString(String key)
	{
		lastKey = key;
		try
		{
			return RESOURCE_BUNDLE.getString(key);
		}
		catch(MissingResourceException e)
		{
			return '!' + key + '!';
		}
	}
	
	public static void setString (String key, String value) throws IOException
	{
		System.out.println("setString("+ key + ", " + value + ")");
		try
		{
			File file = new File("src/com/lol/sba/primer/test/messages.properties");
			BufferedReader reader = new BufferedReader(new InputStreamReader(new FileInputStream(file), "ISO-8859-1"));
			
			String line = "";
			StringBuilder outtext = new StringBuilder();
			String keyE = key + "=";
			
			boolean unreplaced = true;
			
			while((line = reader.readLine()) != null)
			{
				if (line.contains(keyE))
				{
					line = key + "=" + value;
					unreplaced = false;
				}
				outtext.append(line);
				outtext.append("\n");
			}
			if (unreplaced)
			{
				outtext.append(key);
				outtext.append("=");
				outtext.append("value");
				outtext.append("\n");
			}
			reader.close();

			OutputStreamWriter writer = new OutputStreamWriter(new FileOutputStream("src/com/lol/sba/primer/test/messages.properties"), "ISO-8859-1");
			writer.write(outtext.toString());
			writer.close();
		}
		catch (IOException ioe)
		{
			ioe.printStackTrace();
		}
	}
	
}
