package com.ll.obstrep.session;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.ll.obstrep.servlet.Obstrep;

public class BlackedListCase {

	public static ArrayList<Integer> getBlackList()
	{
		ArrayList<Integer> blacklist = new ArrayList<Integer>();

		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;

		try {
			con = DriverManager.getConnection(Obstrep.url, Obstrep.user, Obstrep.pwd);

			st = con.prepareStatement("SELECT * FROM TestCase WHRE active=0");

			rs = st.executeQuery();

			while (rs.next()) {
				blacklist.add(rs.getInt("tescase_id"));
			}

		} catch (SQLException ex) {
			Logger lgr = Logger.getLogger("");
			lgr.log(Level.SEVERE, ex.getMessage(), ex);

		} finally {
			try {
				if (rs != null) {
					rs.close();
				}
				if (st != null) {
					st.close();
				}
				if (con != null) {
					con.close();
				}

			} catch (SQLException ex) {
				Logger lgr = Logger.getLogger("");
				lgr.log(Level.WARNING, ex.getMessage(), ex);
			}
		}

		return blacklist;    


	}
}
