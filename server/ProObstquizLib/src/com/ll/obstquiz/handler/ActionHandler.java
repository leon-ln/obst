package com.ll.obstquiz.handler;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.lang.reflect.Modifier;
import java.net.URL;
import java.net.URLClassLoader;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.jar.JarEntry;
import java.util.jar.JarInputStream;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ActionHandler {

	private static HashMap<String, Handler> actionMap = new HashMap<String, Handler>();
	
	static
	{

		for(Class c: getAllImplementingSubclasses(Handler.class))
		{
			try
			{
				Handler h = (Handler)c.newInstance();
				String [] actions = h.actions();
				StringBuilder sb = new StringBuilder();
				for(String action : actions)
				{
					sb.append(action + "  ");
					actionMap.put(action, h);
				}
				System.err.println("Delegating to '" + c.getSimpleName() + "' actions: " + sb.toString());
				
				
			}
			catch(Exception e)
			{
				System.err.println("Delefating failed for '" +c.getSimpleName() +"'");
			}
		}
	}
	
	public static boolean handle(String action, HttpServletRequest re, HttpServletResponse resp) throws IOException, SQLException, ServletException
	{
		Handler h = actionMap.get(action);
		if(h == null)return false;
		return h.handle(action, re, resp);
	}

	private static ArrayList<Class> getAllImplementingSubclasses(Class<Handler> root)
	{
		ArrayList<Class> childs = new ArrayList<Class>();

		try
		{
			ClassLoader sysClassLoader = Thread.currentThread().getContextClassLoader();
			URL[] urls = ((URLClassLoader)sysClassLoader).getURLs();

			ArrayList<URL> jars = new ArrayList<URL>();

			for(URL url : urls)
			{
				if(url.toString().endsWith(".jar"))
				{
					jars.add(url);
				}
			}

			for(URL url : jars)
			{
				File file = new File(url.toURI());
				JarInputStream jarFile = new JarInputStream(new FileInputStream(file));
				JarEntry jarEntry;

				while((jarEntry=jarFile.getNextJarEntry())!=null)
				{
					String entry = jarEntry.getName();

					if(entry.endsWith(".class"))
					{
						String classFile = entry.replaceAll("/", "\\.");
						String className = classFile.substring(0, classFile.length()-6);

						try
						{
							Class<?> tmp = Class.forName(className, false, Thread.currentThread().getContextClassLoader());

							if(!Modifier.isAbstract(tmp.getModifiers()) && !Modifier.isInterface(tmp.getModifiers()) && root.isAssignableFrom(tmp))
							{
								childs.add(tmp);
								//								System.err.println("Found child: " + tmp.getName());
							}
						}
						catch(NoClassDefFoundError ex)
						{
							//We ignore this. We are running through the whole system, and if there are missing
							//libraries. Then though luck :)
						}
					}
				}
			}
		}
		catch(Exception ex)
		{
			ex.printStackTrace();
		}

		return childs;
	}
}
