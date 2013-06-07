<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!doctype html>
<html lang="en">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Obsteric Quiz</title>
<link rel="stylesheet" href="admin.css" />
<script type="text/javascript" src="jquery-1.9.1.min.js"></script>
<script type="text/javascript" src="jquery.form.js"></script>
<script type="text/javascript" src="admin.js"></script>
</head>

<body>
	<div id="outer">

		<header id="top_header">
			<h1>Quiz Admin</h1>
		</header>

		<nav id="top_menu">
			<ul>
				<li><a onClick="showQuizes()">Quizes</a></li>
				<li><a class="ahidden" onClick="showQuizeditor()" style="display: none;">Quiz Editor</a></li>
			</ul>
		</nav>

		<div id="part">
			<section id="quiz_editor" style="display: none;">
				<article id="art">

					<form name="input" id="bigform" action="admin.jsp" method="post">
						<input id="quizname" type="text" name="quizname"> 
						<input id="save" type="submit" name="save" value="Save" />
						<input id="quizid" type="text" name="quizid" style="display: none;">
						<div id="status">
							<table id="borderfree">
								<tr>
									<td>
										<div id="box">
											<table>
												<tr>
													<td><img src="enabled.png" /> <input type="radio"
														name="enablegroup" value="enable" id="radio-enable"> Enable</td>
												</tr>
												<tr>
													<td><img src="disabled.png" /> <input type="radio"
														name="enablegroup" value="disable" id="radio-disable"> Disable</td>
												</tr>
											</table>
										</div>
									</td>
									<td>
										<div id="box">
											<table>
												<tr>
													<td><img src="deployed.png" /> <input type="radio"
														name="deploygroup" value="deploy" id="radio-deploy"> Deploy</td>
												</tr>
												<tr>
													<td><img src="undeployed.png" /> <input type="radio"
														name="deploygroup" value="undeploy" id="radio-undeploy"> Undeploy</td>
												</tr>
											</table>
										</div>
									</td>
								</tr>
							</table>
						</div>
						<div id="quizquestion"></div>
					</form>
				</article>
				<aside>
					<div id="controller"></div>
					<div id="question_list">
						
					</div>

				</aside>
			</section>
			<section id="quizes">
				<article id="art">
					<table id="quiztable">
					<!-- 
						<tr>
							<th>Quizname</th>
							<th>Numquestion</th>
							<th>Status</th>
							<th>Last modified</th>
						</tr>
						<c:forEach items="${quizes}" var="quiz">

							<tr onClick="selectQuiz(${quiz.quizid})">
								<td>${quiz.quizid}</td>
								<td>${quiz.name}</td>
								<td><c:choose>
										<c:when test="${quiz.enabled == true}">
											<img src="enabled.png" alt="Is visible for users if deployed" />
										</c:when>
										<c:otherwise>
											<img src="disabled.png" alt="Is not visible for users" />
										</c:otherwise>
									</c:choose> <c:choose>
										<c:when test="${quiz.deployed == true}">
											<img src="deployed.png" alt="Is visible for users if enabled" />
										</c:when>
										<c:otherwise>
											<img src="undeployed.png" alt="Is not visible for users" />
										</c:otherwise>
									</c:choose></td>
								<td>${quiz.modified}</td>
							</tr>
						</c:forEach>

					 -->
					</table>
				</article>
			</section>

		</div>
		<footer id="foot"> ©2L Development 2012 </footer>


	</div>
</body>
</html>