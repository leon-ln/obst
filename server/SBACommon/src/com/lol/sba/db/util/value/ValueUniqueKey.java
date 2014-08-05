package com.lol.sba.db.util.value;

import com.lol.sba.db.util.Read;

/*
 * Empty interface.
 * 
 * If a Value instance implements this interface it explicitly tells the DatabaseWriter to load
 * its data into the Value of insert results in an update and no new primary key is created for 
 * the Value.
 */
public interface ValueUniqueKey<T> extends Value<T>
{
	public Read<T> getLoadByUnique();
	
	public void merge(T v);

}
