package com.lol.sba.primer.test;

import java.util.HashSet;
import java.util.Map.Entry;
import java.util.Set;

import javax.swing.text.html.parser.Parser;

import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;

public class JsonEquals
{
	public static class JsonEqualsResult
	{
		boolean equals;
		String message;

		String response;
		String expected;

		private JsonEqualsResult(boolean equals, String message, String response, String expected)
		{
			super();
			this.equals = equals;
			this.message = "\n" + message;
			this.response = response;
			this.expected = expected;
		}

		public boolean isEquals()
		{
			return equals;
		}

		public String getMessage()
		{
			return message;
		}

		public String getResponse()
		{
			return response;
		}

		public String getExpected()
		{
			return expected;
		}
	}

	public static JsonEqualsResult equals(String response, String expected)
	{
		return equals(new HashSet<String>(), response, expected);
	}

	public static JsonEqualsResult equals(Set<String> ignore, String response, String expected)
	{
		JsonEqualsResult res = null;
		try
		{
			JsonParser parser = new JsonParser();
			
			JsonElement element = parser.parse(response);
			
			if(element.isJsonArray())
			{
				JsonArray jsonOne = parser.parse(response).getAsJsonArray();
				JsonArray jsonTwo = parser.parse(expected).getAsJsonArray();
				
				StringBuilder errors = new StringBuilder();

				equals(jsonOne,jsonTwo, errors, ignore);
				
				res = new JsonEqualsResult(errors.length() == 0, errors.toString(), response, expected);

			}
			else
			{
				JsonElement jsonOne = parser.parse(response);
				JsonElement jsonTwo = parser.parse(expected);
				
				StringBuilder errors = new StringBuilder();

				equals(jsonOne,jsonTwo, errors, ignore);
				
				res = new JsonEqualsResult(errors.length() == 0, errors.toString(), response, expected);
			}


		}
		catch(IllegalStateException e)
		{
			System.err.println("Response: " + response);
			e.printStackTrace();
		}

		return res;
	}

	private static void equals(JsonArray one, JsonArray two, StringBuilder errors, Set<String> ignore)
	{
		if(one.size() == two.size())
		{
			for(int i = 0; i < one.size(); i++)
			{
				JsonElement eOne = one.get(i);
				JsonElement eTwo = two.get(i);

				StringBuilder childErrors = new  StringBuilder();

				equals(eOne,eTwo, childErrors, ignore);

				if(!childErrors.toString().isEmpty())
				{
					errors.append(childErrors);
				}
			}

			return;
		}

		errors.append(one + " <> " + two + "\n");
	}

	private static void equals(JsonObject one, JsonObject two, StringBuilder errors, Set<String> ignore)
	{
		/**
		 * Neew to test in both directions, that one has all of two and that two has all of one.
		 */
		equalsHelper(one, two, errors, ignore);
		equalsHelper(two, one, errors, ignore);
	}

	private static void equalsHelper(JsonObject one, JsonObject two, StringBuilder errors, Set<String> ignore)
	{
		for(Entry<String,JsonElement> entry : one.entrySet())
		{
			String key = entry.getKey();

			/**
			 * If the attribute is being ignored just continue without testing equality for
			 * its sub structures.
			 */
			if(!ignore.contains(key))
			{
				JsonElement eOne = entry.getValue();

				JsonElement eTwo = two.get(key);

				if(eTwo != null)
				{

					StringBuilder childErrors = new  StringBuilder();

					equals(eOne,eTwo, childErrors, ignore);

					if(!childErrors.toString().isEmpty())
					{
						errors.append(key + " -> ");
						errors.append(childErrors);
					}
				}
				else
				{
					errors.append(key + " missing\n");
				}
			}
		}
	}

	private static void equals(JsonElement one, JsonElement two, StringBuilder errors, Set<String> ignore)
	{
		if(one.isJsonArray())
		{
			if(two.isJsonArray())
			{
				equals(one.getAsJsonArray(), two.getAsJsonArray(), errors, ignore);
				return;
			}
		}
		else if(one.isJsonNull())
		{
			if(two.isJsonNull())
			{
				return;
			}
		}
		else if(one.isJsonObject())
		{
			if(two.isJsonObject())
			{
				equals(one.getAsJsonObject(),two.getAsJsonObject(), errors, ignore);

				return;
			}
		}
		else if(one.isJsonPrimitive())
		{
			if(two.isJsonPrimitive())
			{
				boolean e = one.equals(two);

				if(!e)
				{
					errors.append(one);
					errors.append(" <> ");
					errors.append(two);
					errors.append("\n");
				}

				return;
			}
		}

		errors.append(one + " <> " + two);
	}
}
