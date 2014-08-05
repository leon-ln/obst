package com.lol.sba.db.util.value;

import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;

public abstract class ValueKey<T> implements Value<T>
{
	private int id;
	
	protected ValueKey()
	{
		id = -1;
	}
	
	public ValueKey(int id)
	{
		this.id = id;
	}
	
	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}


	@SuppressWarnings("unchecked")
	@Override
	public boolean equals(Object obj) {
		if (this == obj)
			return true;
		if (obj == null)
			return false;
		if (getClass() != obj.getClass())
			return false;
		ValueKey<T> other = (ValueKey<T>) obj;
		if (id != other.id)
			return false;
		return true;
	}
	
	
	
	

	public static <T extends ValueKey<T>> HashMap<Integer, T> asMap(ArrayList<T> values)
	{
		HashMap<Integer, T> tmpIdToValue = new HashMap<Integer, T>();
		
		for(T t : values)
		{
			tmpIdToValue.put(t.getId(), t);
		}
		
		return tmpIdToValue;
	}
	
	public static int [] toIntArray(Collection<ValueKey<?>> collection)
	{
		int [] ids = new int[collection.size()];
		
		int index = 0;
		
		for(ValueKey<?> vk : collection)
		{
			ids[index] = vk.getId();
			index++;
		}
		
		return ids;
	}
	
	public static int [] toArray(Collection<Integer> collection)
	{
		int [] ids = new int[collection.size()];
		
		int index = 0;
		
		for(Integer integer : collection)
		{
			ids[index] = integer;
			index++;
		}
		
		return ids;

	}
}
