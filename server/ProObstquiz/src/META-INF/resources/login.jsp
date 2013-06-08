<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Quiz Admin</title>
<link rel="stylesheet" href="admin.css" />
</head>
<body>
	<div id="outer">

	<header id="top_header">
		<h1>Quiz Admin</h1>
	</header>


	<div id="part">
		<section id="quiz_editor">
			<article id="artlogin">
			   <div style="align-text: center;">
				<form id="login" name="input" action="admin.jsp" method="post">
					<table>
						<tr>
							<td>
								Username
							</td>
							<td>
								<input style='100px' type='text' name='username'>
							</td>
							<td rowspan="2">
								<input style="padding: 5px" type="submit" value="Lagre" />
							</td>
						</tr>
						<tr>
							<td>
								Password
							</td>
							<td>
								<input style='100px' type='password' name='password'>
								<input style="visibility:hidden;" type="text" name="action" value="login">
							</td>
						</tr>	
											
					</table>

				</form>	
			   </div>		
			</article>
		</section>
	
	</div>
	<footer id="foot">
		©2L Development 2012
	</footer>
	

	</div>
</body>

</html>