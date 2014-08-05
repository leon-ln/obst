package com.lol.sba.quiz.common.util;

import java.math.BigInteger;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.security.spec.InvalidKeySpecException;
import java.security.spec.KeySpec;

import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

import org.apache.commons.codec.DecoderException;
import org.apache.commons.codec.binary.Hex;



public class PasswordHasher
{
	private static final SecureRandom random = new SecureRandom();

	private static final String [] CHARS = new
			String[]{"a","b","c","d","e","f","g","h","i","j","k","l","m","n","o","p","q","r","s","t","u","v","w","x","y","z","A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z","0","1","2","3","4","5","6","7","8","9"};

	private static final int ITERATIONS = 5000;
	private static final int KEY_BITS = 256;
	private static final int SALT_BYTES = 16;

	private static final int PASSWORD_NUM_CHARS = 7;

	public static class PasswordHash
	{
		private byte [] salt;
		private byte [] hash;

		public String getSalt()
		{
			return Hex.encodeHexString(this.salt);
		}

		public String getHash()
		{
			return Hex.encodeHexString(this.hash);
		}
	}

	private static PasswordHash hashPassword(String password, byte []
			salt) throws NoSuchAlgorithmException, InvalidKeySpecException
			{
		PasswordHash pass = new PasswordHash();

		KeySpec spec = new PBEKeySpec(password.toCharArray(), salt,
				ITERATIONS, KEY_BITS);
		SecretKeyFactory f = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA1");

		pass.hash = f.generateSecret(spec).getEncoded();
		pass.salt = salt;

		return pass;
			}

	public static String generatePassword()
	{
		StringBuilder sb = new StringBuilder();

		for(int i = 0; i < PASSWORD_NUM_CHARS; i++)
		{
			sb.append(CHARS[random.nextInt(CHARS.length)]);
		}

		return sb.toString();
	}

	public static PasswordHash generatePasswordHash(String password)
	{
		PasswordHash hash = null;

		byte [] salt = new byte[SALT_BYTES];

		random.nextBytes(salt);

		try
		{
			hash = hashPassword(password,salt);
		}
		catch(NoSuchAlgorithmException e)
		{
			e.printStackTrace();
//			Log.log.criticalException("Failed to generate password", e);
		}
		catch(InvalidKeySpecException e)
		{
			e.printStackTrace();
//			Log.log.criticalException("Failed to generate password", e);
		}

		return hash;
	}

	public static boolean isCorrect(String password, String salt, String dbHash)
	{
		boolean success = false;

		if(password != null && salt != null && dbHash != null &&
				!password.isEmpty() && !salt.isEmpty())
		{
			try
			{
				PasswordHash pass = hashPassword(password,
						Hex.decodeHex(salt.toCharArray()));

				if(pass.hash != null)
				{
					success = pass.getHash().equals(dbHash);
				}
			}
			catch(NoSuchAlgorithmException e)
			{
				e.printStackTrace();
//				Log.log.criticalException("Failed to encode password", e);
			}
			catch(InvalidKeySpecException e)
			{
				e.printStackTrace();
//				Log.log.criticalException("Failed to encode password", e);
			}
			catch(DecoderException e)
			{
				e.printStackTrace();
//				Log.log.criticalException("Failed to decode salt to bytes", e);
			}
		}

		return success;
	}

	public static void main(String [] args) throws NoSuchAlgorithmException, InvalidKeySpecException
	{
		PasswordHash pass = null;

		long start = System.currentTimeMillis();

		for(int i = 0; i < 100; i++)
		{
			pass =  generatePasswordHash("123abc");
		}

		long end = System.currentTimeMillis();

		System.out.println((end - start));

		System.out.println("salt: " + pass.getSalt());
		System.out.println("hash: " + pass.getHash());

		System.out.println("hash: " + Hex.encodeHexString(new
				BigInteger("003ff", 16).toByteArray()));
		System.out.println("hash: " + new BigInteger("003ff", 16).toString(16));


		System.err.println("Correct:" + isCorrect("123abc", "7096a44ca1b9f2def20fadca3ecbe7fc", "d5f39039103564b2bd108af965c8113339e7087a6a266a71aa7e4f868340c67e"));
	}
}
