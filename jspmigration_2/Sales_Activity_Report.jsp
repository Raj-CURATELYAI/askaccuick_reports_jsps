<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<%@include file="../Log/Log.jsp"%>
<%

	String Username = (String)session.getAttribute("Username");
	if(Username == null) response.sendRedirect("../Login.htm");
SaveMsg("Accessed Sales Activity Reports Page");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<title> Sales Activty Report </title>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="X-UA-Compatible" content="ie=edge">

<link rel="stylesheet" href="../bs4/css/bootstrap.min.css">
<script src="../bs4/jquery.min.js"></script>
<script src="../bs4/js/bootstrap.bundle.min.js"></script>
<script src="../bs4/custom/js/goToHome.js?v=344"></script>

<link rel="stylesheet" href="../bs4/jquery-ui/jquery-ui.min.css">
<script src="../bs4/jquery-ui/jquery-ui.min.js"></script>
<script>
    function loadspin(){
        $('.iframeDiv').hide();
        $('.spinDiv').show();
    }
    function stopspin(){
        $('.spinDiv').hide();
        $('.iframeDiv').show();
    }
    $(document).ready(function(){
        $(".contBtn").click(function(){
            loadspin();
            $('.contBtn').addClass('btn-outline-info').removeClass('btn-info');
            $(this).removeClass('btn-outline-info').addClass('btn-info');
        });
        $('#iframe_report').on("load", function() {
            stopspin();
        });
        
		document.getElementById('popUpIframe').addEventListener( "load", function(e) {
			$('#modalSpin').hide();
			$('#popUpIframe').show();
		});
    });
	function openModal(src, headName) {
		$('#modalIframe .modal-header h5').text(headName);
		$('#popUpIframe').hide();
		$('#modalSpin').show();
		$('#modalIframe').modal();
		$('#popUpIframe').attr('src', src);
	}
    
</script>
<style>
    #iframe_report {
        border: 0;
        height: calc(100vh - 90px);
        width: 100%;
    }
    a.btn-outline-info{
        color: #17a2b8 !important;
    }
    a.btn-outline-info:hover{
        color:#ffffff !important;
    }
    a.btn-info{
        color: #ffffff !important;
    }
    .btn:focus{
        box-shadow: none !important;
    }
    .spinDiv{
        display: none;
        top: 48%;
        left: 48%;
        position: absolute;
    }
    .iframeDiv{
        display: none;
    }
    .spinner-border{
        width:50px;
        height:50px;
    }
    ::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-thumb{border:3px solid rgba(0,0,0,0);background-color:#9DAABF;background-clip:padding-box;border-radius:80px}::-webkit-scrollbar-thumb:hover{background-color:#27303E}*{scrollbar-color: light;scrollbar-width: thin}
    body {
        font-family: Verdana,Arial,Helvetica,sans-serif!important;
        font-size: 11px;
    }
    #mainHead {
        height: 31px;
        margin-bottom: 5px;
        border-radius: 5px;
        background: linear-gradient(to right,#0083c5 0,#2cb0f3 80%);
        color: #fff;
        font-size: 13px;
        padding-top: 6px;
        margin: 3px 15px;
    }
    #accuickHomeBtn, #noHomeBtn, #dropBtn{
        display:none;
    }
	#modalSpin {
		position: absolute;
		top: 45%;
		left: 45%;
		width: 50px;
		height: 50px;
	}
	#popUpIframe{
		width: 100%;
		height: 60vh;
		border: 0px;
	}
	#popUpIframe .modal-body{
		min-height: 60vh;
	}
</style>
</head>
<body>
    <div id="mainHead" class="row">
        <div class="col-12 text-center">Sales Activty Report 
            <a href='javascript:void(0)' target='AccuickHome' id='accuickHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <a href='../Home1.jsp' target='AccuickHome' id='noHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <button type="button" id='dropBtn' class="btn btn-sm text-white border-white dropdown-toggle float-right py-0" data-toggle="dropdown">Open Tabs</button>
            <div id="linksDrop" class="dropdown-menu"></div>
        </div>
    </div>
    <div class='py-2 pl-3 d-flex justify-content-center bg-light'>
        <!--<a href='Contacts_Activity_Report.jsp' target='iframe_report' class="contBtn btn btn-sm btn-outline-info ml-3">Account Manager - Detailed</a>
        <a href='Contacts_Activity_Report_1.jsp' target='iframe_report' class="contBtn btn btn-sm btn-outline-info ml-3">Summary</a>
        <a href='Contacts_Activity_Report_2.jsp' target='iframe_report' class="contBtn btn btn-sm btn-outline-info ml-3">Account Manager - Summary</a>-->

		<a href='Contacts_Activity_Report.jsp' target='iframe_report' class="contBtn btn btn-sm btn-outline-info ml-3">Sales Activity - Detailed</a>
        
        <a href='Contacts_Activity_Report_2.jsp' target='iframe_report' class="contBtn btn btn-sm btn-outline-info ml-3">Sales Activity - Summary</a>

		 <a href='Contacts_Activity_Date_Report.jsp' target='iframe_report' class="contBtn btn btn-sm btn-outline-info ml-3">Contact Activity - Date</a>

    </div>
    <div class='spinDiv'>
        <div class="spinner-border text-info"></div>
    </div>
    <div class='iframeDiv'>
        <iframe name='iframe_report' id='iframe_report'></iframe>
    </div>
    
	<div class="modal" id="modalIframe">
		<div class="modal-dialog modal-xl">
			<div class="modal-content">

			<div class="modal-header">
				<h5 class="modal-title">Analysis Report</h5>
				<button type="button" class="close" data-dismiss="modal">&times;</button>
			</div>

			<div class="modal-body" style="min-height: 60vh;">
				<iframe src='' class='popUpIframe' id='popUpIframe' style='display: block'></iframe>
				<div class="spinner-border text-info" id='modalSpin'></div>
			</div>

			<div class="modal-footer">
				<button type="button" class="btn btn-sm btn-danger" data-dismiss="modal">Close</button>
			</div>

			</div>
		</div>
	</div>
</body>