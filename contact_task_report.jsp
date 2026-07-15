<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<%@include file="../Log/Log.jsp"%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<meta http-equiv="X-UA-Compatible" content="ie=edge">
	<title>Contact Task Report</title>
	<link rel="stylesheet" href="../bs4/css/bootstrap.min.css">
	<script src="../bs4/jquery.min.js"></script>
	<script src="../bs4/js/bootstrap.bundle.min.js"></script>

	<link rel="stylesheet" href="../bs4/jquery-ui/jquery-ui.min.css">
	<script src="../bs4/jquery-ui/jquery-ui.min.js"></script>

    <script type="text/javascript" src="./excel1/shim.min.js"></script>

	<script type="text/javascript" src="./excel1/xlsx.full.min.js"></script>

	<script type="text/javascript" src="./excel1/Blob.js"></script>
	<script type="text/javascript" src="./excel1/FileSaver.js"></script>
	<script src="../bs4/custom/js/goToHome.js?v=344"></script>
	<script src="../bs4/custom/js/downloadExcel.js?v=345"></script>



<%
	 DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null,ptst1=null,ptst3=null,ptst4=null, ptst2=null, ptst6=null;
    ResultSet rs = null,rs1=null,rs2=null;
	ArrayList <String> users = new ArrayList<String>();

    try{
        con = db.getConnection();        

		ptst = con.prepareStatement("select mhusers_id, fullname, username from mhusers m , userpermissions u  where m.mhusers_id=u.userid and  deleteflag=0 and role in ('SM','RM','SD')  order by fullname");
		rs = ptst.executeQuery();
		while(rs.next()) users.add(rs.getString(1)+","+rs.getString(2).replaceAll(","," ")+","+rs.getString(3));
		
		// past
		ptst1 = con.prepareStatement("SELECT  count(duedate) from contact_task with(nolock) where isclose=0 and type='task' and modifyuser =? and DATEDIFF(day, duedate,getdate()) >0 ");
		// present
		ptst2 = con.prepareStatement("SELECT  count(duedate) from contact_task with(nolock) where isclose=0 and type='task' and modifyuser =? and DATEDIFF(day, duedate,getdate()) =0 ");
		//future
		ptst3 = con.prepareStatement("SELECT  count(duedate) from contact_task with(nolock) where isclose=0 and type='task' and modifyuser =? and DATEDIFF(day, duedate,getdate()) <0 ");
		// complted
		ptst4 = con.prepareStatement("SELECT  count(duedate) from contact_task with(nolock) where isclose=1 and type='task' and modifyuser =? ");

	}catch(Exception e){System.out.println(e); }
%>
<style>

    ::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-thumb{border:3px solid rgba(0,0,0,0);background-color:#9DAABF;background-clip:padding-box;border-radius:80px}::-webkit-scrollbar-thumb:hover{background-color:#27303E}*{scrollbar-color: light;scrollbar-width: thin}

    body {
        font-family: Verdana, Arial, Helvetica, sans-serif !important;
		font-size: 13px;
    }
	.text{
		font-size: 11px;
	}
	a.link {
		color: #007bff !important;
		cursor: pointer !important;
	}
	a.link:hover {
		text-decoration: underline !important;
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
    iframe {
        height: calc(100vh - 90px);
        width: 100%;
        border: 0;
		display: none;
    }
	#reportSpin {
		position: absolute;
		top: 45%;
		left: 45%;
		width: 50px;
		height: 50px;
	}
	#reportIframe{
		width: 100%;
		height: 60vh;
		border: 0px;
	}
	#report .modal-body{
		min-height: 60vh;
	}
	.modal-title{
		text-transform: capitalize;
	}
	#my_table tbody tr:hover {
		background-color: #eee!important;
	}
	.container-fluid{
		overflow: auto;
    	height: calc(100vh - 40px);
	}
</style>
<script language='JavaScript'>

    $(document).ready(function(){
	});
</script>
</head>
<body>
    <div id="mainHead" class="row">
        <div class="col-12 text-center">Contact Task Report
            <a href='javascript:void(0)' target='AccuickHome' id='accuickHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <a href='../Home1.jsp' target='AccuickHome' id='noHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <button type="button" id='dropBtn' class="btn btn-sm text-white border-white dropdown-toggle float-right py-0" data-toggle="dropdown">Open Tabs</button>
            <div id="linksDrop" class="dropdown-menu"></div>
		</div>
    </div>
    <div class='container-fluid pl-5 pr-0 py-3'>

		<%
			out.println("<table class='table table-sm' id='my_table' > ");
			out.println("<tr height=30px><th align=left>Account Manager</th><th class='text-center'>Today</th><th class='text-center'>Future</td><th class='text-center'>Past Due</th><th class='text-center'>Completed</th></tr>");
			for(String u : users ){
				out.println("<tr height=25px>");
					out.println("<td>"+u.split(",")[1]+"</td>");

					// ../Contact+Task_Report_Popup.jsp?status=present&recrname=u.split(",")[2]
					ptst2.setString(1,u.split(",")[2]);
					rs =ptst2.executeQuery();
					if(rs.next()) out.println("<td align=center><a class='link' onclick='openReport(\"present\",\" "+ u.split(",")[2] + " \",\" "+ u.split(",")[1] + " \")'>"+rs.getString(1)+"</a></td>"); else out.println("<td></td>");

					// ../Contact+Task_Report_Popup.jsp?status=future&recrname=u.split(",")[2]
					ptst3.setString(1,u.split(",")[2]);
					rs =ptst3.executeQuery();
					if(rs.next()) out.println("<td align=center><a class='link' onclick='openReport(\"future\",\" "+ u.split(",")[2] + " \",\" "+ u.split(",")[1] + " \")'>"+rs.getString(1)+"</a></td>"); else out.println("<td></td>");

					// ../Contact_Task_Report_Popup.jsp?status=past&recrname=u.split(",")[2]
					ptst1.setString(1,u.split(",")[2]);
					rs =ptst1.executeQuery();
					if(rs.next()) out.println("<td align=center><a class='link' onclick='openReport(\"past\",\" "+ u.split(",")[2] + " \",\" "+ u.split(",")[1] + " \")'>"+rs.getString(1)+"</a></td>"); else out.println("<td></td>");

					// ../Contact+Task_Report_Popup.jsp?status=completed&recrname=u.split(",")[2]
					ptst4.setString(1,u.split(",")[2]);
					rs =ptst4.executeQuery();
					if(rs.next()) out.println("<td align=center><a class='link' onclick='openReport(\"completed\",\" "+ u.split(",")[2] + " \",\" "+ u.split(",")[1] + " \")'>"+rs.getString(1)+"</a></td>"); else out.println("<td></td>");

				out.println("</tr>");
			}
			out.println("</table>");


		%>
	</div>
	<div class="modal" id="report">
		<div class="modal-dialog" style="width:400px !important">
			<div class="modal-content">
				<div class="modal-header py-2">
					<h6 class="modal-title"></h6>
					<button type="button" class="close" data-dismiss="modal">&times;</button>
				</div>
				<div class="modal-body pr-0">
					<iframe src='' class='reportIframe' id='reportIframe' style='display: block'></iframe>
					<div class="spinner-border text-info" id='reportSpin'></div>
				</div>
				<div class="modal-footer py-1">
					<button type="button" class="btn btn-sm btn-danger" data-dismiss="modal">Close</button>
				</div>
			</div>
		</div>
	</div>
	<script>
		function openReport(status, recr, name) {
			$('#report .modal-header h6').text(name + ' - ' + status);
			$('#reportIframe').hide();
			$('#reportSpin').show();
			$('#report').modal();
			$('#reportIframe').attr('src', '../Contact_Task_Report_Popup.jsp?status='+status+'&recrname='+recr.trim());
		}
		document.getElementById('reportIframe').addEventListener( "load", function(e) {
			$('#reportSpin').hide();
			$('#reportIframe').show();
		});
	</script>
</body>
</html>