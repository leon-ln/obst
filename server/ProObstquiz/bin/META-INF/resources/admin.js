
function showQuizeditor()
{
	document.getElementById('quizes').style.display = 'none';
	document.getElementById('quiz_editor').style.display = 'block';
}

function showQuizes()
{
	document.getElementById('quiz_editor').style.display = 'none';
	document.getElementById('quizes').style.display = 'block';
}

function addQuiz()
{
	
	clearQuizQuestions();
	
	$('#radio-deploy').prop('disabled', false);
	$('#radio-undeploy').prop('disabled', false);
	
	var content = $('#question_list');
	content.html('');
			
	$('<ul/>', {'class': 'my-new-list', html: getAddNewQuestion()}).appendTo(content);
	
	$('#quizname').val('New Quiz');
	var enabled = false;
	var deployed = false;
	$('#radio-enable').prop('checked', enabled);
	$('#radio-disable').prop('checked', !enabled);
	$('#radio-deploy').prop('checked', deployed);
	$('#radio-undeploy').prop('checked', !deployed);
	$('#quizid').val(-1);
	
	
	showQuizeditor();
}

function updateQuizTable()
{

	$.getJSON('http://obstrep.2ldev.com/obstquiz2/obstquiz.ap?action=pullquizes', 
			
			function(data) {
				
				var tl = [];
						
				tl.push('<tr><th>Id</th><th>Quiz name</th><th>Status</th><th>Last modified</th></tr>');
		  		
				$.each(data, function(key, val) {
		  			
		  			var quizid = val.quizid;
		  			var name = val.name;
		  			var enabled = val.enabled;
		    		var deployed = val.deployed;
		    		var modified = val.modified;
		    		
		    		tl.push('<tr onClick="selectQuiz('+quizid+')"><td>'+quizid+'</td><td>'+name+'</td>');
		    		tl.push('<td>');
		    		if(enabled)
		    		{
		    			tl.push('<img src="enabled.png" alt="Is visible for users if deployed" />');
		    		}
		    		else
		    		{
		    			tl.push('<img src="disabled.png" alt="Is not visible for users" />');
		    		}
		    		if(deployed)
		    		{
		    			tl.push('<img src="deployed.png" alt="Is visible for users if enabled" />');
		    		}
		    		else
		    		{
		    			tl.push('<img src="undeployed.png" alt="Is not visible for users" />');
		    		}
					tl.push('</td>');
					tl.push('<td>'+modified+'</td>');
					tl.push('</tr>');
		  		});
				
				//Adding a button for adding a new quiz
				tl.push('<tr><td onClick="addQuiz();">Add</td></tr>');
		  		
				var content = $('#quiztable');
		  		content.html('');
		  		
		  		
		 		$('<tbody/>', {
		  				'class': 'my-new-list',
		   				html: tl.join('')
		  			}).appendTo(content);
		 		

			});

}

function clearQuizQuestions()
{
	$('#quizquestion').html('');
}

function drawQuizQuestions()
{
	clearQuizQuestions();
	
	var qq = [];
	qq.push('<input id="questionid" type="text" name="questionid" value="-1" style="display: none;">');
	qq.push('<h3>Question</h3>');
	qq.push('<textarea name="question" id="question"');
	qq.push('	style="width: 100%; height: 100px; padding: 0; border: 1px solid #ccc;"></textarea>');

	qq.push('<h3>Explanation</h3>');
	qq.push('<textarea name="explanation" id="explanation"');
	qq.push('	style="width: 100%; height: 150px; padding: 0; border: 1px solid #ccc;"></textarea>');

	qq.push('<h3>Options</h3>');
	qq.push('<table id="options" border="0px" style="width: 100%;">');
	
	$('#quizquestion').html(qq.join(''));
}

var nextoptionid = -10000;

function appendOption(questionid)
{
	var idanswerkey = 'answer' + questionid + 'ZZZ' + nextoptionid;
	var idoptionkey = 'option' + questionid + 'ZZZ' + nextoptionid;
	
	nextoptionid -= 1;

	var items = [];
	
	items.push('<tr><td>Answer<input id="' + idanswerkey + '" type="checkbox" name="' + idanswerkey + '" value="true"></td>');
	items.push('<td style="width:100%;">');
	items.push('<input style="width:100%;" id="' + idoptionkey + '" type="text" name="' + idoptionkey + '" value="">');
	items.push('</td></tr>');
	
	$('#options tr:last').before(items.join(''));


}

function getAddQuestionOption(questionid)
{
	return '<tr><td onClick="appendOption('+questionid+');">Add</td></tr>';
	//$('#myTable tr:last').after('<tr>...</tr><tr>...</tr>');
}

function newQuestion()
{
	drawQuizQuestions();
	

	 
		var content = $('#options');
		content.html('');
		
		$('<tbody/>', {
				'class': 'my-new-list',
				html: getAddQuestionOption(-1)
			}).appendTo(content);
		
}

function getAddNewQuestion()
{
	return '<li onClick="newQuestion()">Add</li>';
	
}

var lastselected = null;

function selectQuestion(quizid, questionid, caller)
{
	$(".liqselected").attr('class', 'liq');
	$("#qu" + questionid).attr('class', 'liqselected');
	
	console.log('Trying to select question');
	console.log('Trying to call json');
	
	
	
	drawQuizQuestions();
	
	$.getJSON('http://obstrep.2ldev.com/obstquiz2/obstquiz.ap?action=pullquestion&quizid='+quizid+'&questionid='+questionid, 
	
	//Loading Quiz Question
	function(data) {
  		//var items = [];
 
  		$.each(data, function(key, val) {
  			$('#explanation').val(val.explanation);
  			$('#question').val(val.qtext);
  			$('#questionid').val(val.questionid);
  			
  			if($('#radio-deploy').is(':checked'))
  			{
  				$('#explanation').prop('disabled', true);
  	  			$('#question').prop('disabled', true);
  	  			
  	  			$('<input>').attr({
  	  				type: 'hidden',
  	  				id: 'foo',
  	  				name: 'deploygroup',
  	  				value: 'deploy'
  	  			}).appendTo($('#quizquestion'));
  			}
  			
			//items.push('<li onClick="selectQuestion('+ val.questionid +')">Question ' + val.cindex + '</li>');
    			//items.push('<li id="' + val.questionid + '">Question ' + val.cindex + '</li>');
			console.log(val.questionid + '->' + val.cindex);
  		});
 
  		
		//console.log(items.join(''));

	});
	
	//Loading Question options
	$.getJSON('http://obstrep.2ldev.com/obstquiz2/obstquiz.ap?action=pullquestionoptionsbyquestion&questionid='+questionid, 
			
			function(data) {
		  		var items = [];
		  		var index = 1;
		  		var disabled = '';
		  		
		  		if($('#radio-deploy').is(':checked'))
	  			{
		  			disabled = ' disabled';
	  			}
		  		
		  		var optionMap = {};

		  		
		  		$.each(data, function(key, val) {
		  			$('#option'+index).val(val.otext);
		  				
					var idanswerkey = 'answer' + val.questionid + 'ZZZ' + val.optionid;
					var idoptionkey = 'option' + val.questionid + 'ZZZ' + val.optionid;

					optionMap[idoptionkey] = val.otext;
					
					items.push('<tr><td>Answer<input id="' + idanswerkey + '" type="checkbox" name="' + idanswerkey + '" value="true"'+disabled+'></td>');
					items.push('<td style="width:100%;">');
					items.push('<input style="width:100%;" id="' + idoptionkey + '" type="text" name="' + idoptionkey + '"'+disabled+'>'); //'" value="' + val.otext + '"
					items.push('</td></tr>');
					
					
		  		});
		  		
		  		if(!$('#radio-deploy').is(':checked'))
	  			{
		  			items.push(getAddQuestionOption(questionid));
	  			}
		  		
		  		var content = $('#options');
		  		content.html('');
		  		
		  		
		 		$('<tbody/>', {
		  				'class': 'my-new-list',
		   				html: items.join('')
		  			}).appendTo(content);
		 		
				console.log(items.join(''));
				
				for(var key in optionMap)
				{
					$('#' + key).val(optionMap[key]);
					//alert(key + " -> " + p[key]);
				}
				
				//Loading Question Answers
				$.getJSON('http://obstrep.2ldev.com/obstquiz2/obstquiz.ap?action=pullquestionanswersbyquestion&questionid='+questionid, 
						
						function(data) {
					  		var items = [];
					 
					  		$.each(data, function(key, val) {
					  			
					  			var idanswerkey = '#answer' + val.questionid + 'ZZZ' + val.answerid;
					  			$(idanswerkey).prop('checked', true);

					  		});
					 
					  		
							console.log(items.join(''));

						});

			});
	
	
	
	
}

function selectQuiz(id, questionid)
{
	$('#radio-deploy').prop('disabled', false);
	$('#radio-undeploy').prop('disabled', false);
	console.log('Trying to call json');
	
	$(".liqselected").attr('class', 'liq');
	clearQuizQuestions();
	$.getJSON('http://obstrep.2ldev.com/obstquiz2/obstquiz.ap?action=pullquiz&quizid='+id, 
			
			function(data) {
		  		var items = [];
		 
		  		$.each(data, function(key, val) {
		  			$('#quizname').val(val.name);
		  			var enabled = val.enabled;
		    		var deployed = val.deployed;
		    		
		    		console.log(enabled + '   ' + deployed);
		    		
		    		$('#radio-enable').prop('checked', enabled);
					$('#radio-disable').prop('checked', !enabled);
					$('#radio-deploy').prop('checked', deployed);
					$('#radio-undeploy').prop('checked', !deployed);
					$('#quizid').val(val.quizid);
					
					if($('#radio-deploy').is(':checked'))
					{
							$('#radio-deploy').prop('disabled', true);
							$('#radio-undeploy').prop('disabled', true);
							
					}
					console.log(val.questionid + '->' + val.cindex);
					
					
		  		});
		 
		  		$('.ahidden').css("display", "block");
		  		
				console.log(items.join(''));
				
				$.getJSON('http://obstrep.2ldev.com/obstquiz2/obstquiz.ap?action=pullquestionsbyquiz&quizid='+id, 
						
						function(data) {
					  		var items = [];
					 
					  		$.each(data, function(key, val) {
								//items.push('<li onClick="selectQuestion('+ val.quizid +',' +val.questionid +', this)"><div id="liq">Question ' + val.cindex + '</div></li>');
								items.push('<li><div id="qu'+val.questionid+'" class="liq" onClick="selectQuestion('+ val.quizid +',' +val.questionid +', this)">Question ' + val.cindex + '</div></li>');

					  		});
					  		
					  		if(!$('#radio-deploy').is(':checked'))
							{
					  			items.push(getAddNewQuestion());
							}
					  		
					  		var content = $('#question_list');
					  		content.html('');
					  		
					  		
					 		$('<ul/>', {
					  				'class': 'my-new-list',
					   				html: items.join('')
					  			}).appendTo(content);
					 		
					 		 if (typeof questionid === 'undefined') {
					 	        
					 	    }
					 	    else
					 	    {
					 	    	selectQuestion(id, questionid);
					 	    }
					 		 
							console.log(items.join(''));

			});
	
	

	});
	
	
	
	showQuizeditor();
	
}

$.ajaxSetup({
	statusCode: {
	401: function(){
	 
	// Redirec the to the login page.
	location.href = "http://obstrep.2ldev.com/obstquiz2/admin.jsp";
	 
	}
	}
	});

//Hover shim for Internet Explorer 6 and Internet Explorer 7.
$(document.body).on('hover','a',function(){
	$(this).toggleClass('hover');
});

$(document).ready(function() {
	updateQuizTable();
});

//prepare the form when the DOM is ready 
$(document).ready(function() { 
    var options = { 
        //target:        '#output2',   // target element(s) to be updated with server response 
        beforeSubmit:  showRequest,  // pre-submit callback 
        success:       showResponse,  // post-submit callback 
        error: function(request,error){
            alert(error)
            }
        // other available options: 
        //url:       url         // override for form's 'action' attribute 
        //type:      type        // 'get' or 'post', override for form's 'method' attribute 
        //dataType:  null        // 'xml', 'script', or 'json' (expected server response type) 
        //clearForm: true        // clear all form fields after successful submit 
        //resetForm: true        // reset the form after successful submit 
 
        // $.ajax options can be used here too, for example: 
        //timeout:   3000 
    }; 
 
    // bind to the form's submit event 
    $('#bigform').submit(function() { 
        // inside event callbacks 'this' is the DOM element so we first 
        // wrap it in a jQuery object and then invoke ajaxSubmit 
        $(this).ajaxSubmit(options); 
 
        // !!! Important !!! 
        // always return false to prevent standard browser submit and page navigation 
        return false; 
    }); 
}); 
 
// pre-submit callback 
function showRequest(formData, jqForm, options) { 
    // formData is an array; here we use $.param to convert it to a string to display it 
    // but the form plugin does this for you automatically when it submits the data 
    var queryString = $.param(formData); 
 
    console.log(queryString);
    
    // jqForm is a jQuery object encapsulating the form element.  To access the 
    // DOM element for the form do this: 
    // var formElement = jqForm[0]; 
 
    //alert('About to submit: \n\n' + queryString); 
 
    // here we could return false to prevent the form from being submitted; 
    // returning anything other than false will allow the form submit to continue 
    return true; 
} 
 
// post-submit callback 
function showResponse(responseText, statusText, xhr, $form)  { 
    // for normal html responses, the first argument to the success callback 
    // is the XMLHttpRequest object's responseText property 
 
    // if the ajaxSubmit method was passed an Options Object with the dataType 
    // property set to 'xml' then the first argument to the success callback 
    // is the XMLHttpRequest object's responseXML property 
 
    // if the ajaxSubmit method was passed an Options Object with the dataType 
    // property set to 'json' then the first argument to the success callback 
    // is the json data object returned by the server 
	
	//alert('status: ' + statusText + '\n\nresponseText: \n' + responseText + 
    //   '\n\nThe output div should have already been updated with the responseText.'); 
	
	//Response text is in the format quizid:[id] or quizid:[id]ZZZquestionid:[id]
	var ids = responseText.split('ZZZ');
	var quizid = ids[0].split(':')[1];
	if (typeof ids[1] === 'undefined') {
	        
	    }
	    else
	    {
	    	var questionid = ids[1].split(':')[1];
	    }
	
    console.log('quizid:' + quizid + 'questionid:' + questionid);

    selectQuiz(quizid, questionid);
   
    updateQuizTable();
 
 
} 