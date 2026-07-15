<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<%@ include file="vmsfee.jsp" %> 
<%@include file="../Log/Log.jsp"%>
<!DOCTYPE html>
<html lang="en">
<head><title>MYGM Headcount Report</title>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="X-UA-Compatible" content="ie=edge">

<link rel="stylesheet" href="../bs4/css/bootstrap.min.css">
<script src="../bs4/jquery.min.js"></script>
<script src="../bs4/js/bootstrap.bundle.min.js"></script>

<script src="../bs4/plugin/tokenize2.min.js"></script>
<link rel="stylesheet" href="../bs4/plugin/tokenize2.css">

<link rel="stylesheet" href="../bs4/jquery-ui/jquery-ui.min.css">
<script src="../bs4/jquery-ui/jquery-ui.min.js"></script>

<script type="text/javascript" src="./excel1/shim.min.js"></script>

<script type="text/javascript" src="./excel1/xlsx.full.min.js"></script>

<script type="text/javascript" src="./excel1/Blob.js"></script>
<script type="text/javascript" src="./excel1/FileSaver.js"></script>
<script src="../bs4/custom/js/goToHome.js?v=344"></script>

<%

    
	String company = request.getParameter("company");
	String compid = request.getParameter("compid");
	String recr = request.getParameter("recr");
	String action = request.getParameter("action");
	String status = request.getParameter("statusActive");
	String Userid = (String)session.getAttribute("Userid");
      String Username = (String)session.getAttribute("Username");
	String fullname = (String)session.getAttribute("fullname");	
	String role = (String)session.getAttribute("role");

	//recr = "Conor O'Brien";
	recr =fullname;
	String fname="",lname="", assign_users="";
	Date d1 = null , d2= null;
	

	if(recr != null && recr.indexOf(" ") != -1) {
		if(recr.indexOf("'") != -1) recr=recr.replaceAll("'","''");
		fname =recr.substring(0,recr.indexOf(" ")).trim();
		lname = recr.substring(recr.indexOf(" ")+1).trim();
	}

	if(Username == null || Username.equals("null")) response.sendRedirect("../Login.htm");

		String query="", query1="";
		if((status == null || status.equals("null") || status.equals("")) ) query = " where status = 1 ";

		if(status != null && status.equals("1")) query = " where status = 1";
		if(status != null && status.equals("0")) query = "where  status = 0";

	

	if(company == null || company.equals("null") || company.equals("") || company.equals("All")) { company=""; compid=""; }
	if(status == null || status.equals("null") || status.equals("")) { status=""; }

	if(company != null && !company.equals("null") &&  company.length()>0 ) { query += " and client in ('"+company.replaceAll(",","','")+"')";  query1 = " and client in ('"+company.replaceAll(",","','")+"')"; }
	
	
	//out.println("query --> "+ query);


    SimpleDateFormat sdf= new SimpleDateFormat("yyyy-MM-dd");
	SimpleDateFormat sdf1 = new SimpleDateFormat("MM-dd-yyyy");
	SimpleDateFormat sdf2= new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

    


    DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null,ptst1=null,ptst2=null,ptst3=null,ptst4=null, ptst5=null, ptst6=null , ptst7=null, ptst8=null;
    ResultSet rs = null,rs1=null,rs2=null;
	ArrayList <String> users = new ArrayList<String>();
	ArrayList <String> recrs = new ArrayList<String>();

    try{
        con = db.getConnection();

		ptst4 = con.prepareStatement("select distinct accmanager from active_contractor_latest_1  where accmanager  !='' union  select distinct recr from active_contractor_latest_1 where recr != '' ");
		rs =ptst4.executeQuery();
		recrs = getRecruiters(rs);
		
	//	ptst3 = con.prepareStatement("select distinct fullname  from UserPermissions u, mhusers m where m.deleteflag=0 and  m.mhusers_id=u.userid and (branch='"+Username+"' or  manager='"+Username+"' or director='"+Username+"' or vp='"+Username+"')");
//out.println("select m.deleteflag  from UserPermissions u, mhusers m where fullname=? and  m.mhusers_id=u.userid and (branch='"+Username+"' or  manager='"+Username+"' or director='"+Username+"' or vp='"+Username+"')");
	ptst3 = con.prepareStatement("select m.deleteflag  from UserPermissions u, mhusers m where fullname=? and  m.mhusers_id=u.userid and (branch='"+Username+"' or  manager='"+Username+"' or director='"+Username+"' or vp='"+Username+"')");

	//	out.println("role --->"+ role);
	if(recr != null && !recr.equals("") ) { 
		 query += " and (  ";
		query += "  accmanager like '%"+fullname+"%' or recr like '%"+fullname+"%' ";
		
		if(role.equals("DD") || role.equals("SD") || role.equals("M") || role.equals("SM") || role.equals("RM") ||  role.equals("AM") || role.equals("VP") || role.equals("TL") || role.equals("DM") ){
			for(String r : recrs ){
				ptst3.setString(1,r);
				rs =ptst3.executeQuery();
				if(rs.next()) {
						query += " or accmanager like '%"+r+"%' or recr like '%"+r+"%' ";
						if(rs.getString(1).equals("1")) assign_users += ", <font color=red>"+r+"</font>";
						else assign_users += ", "+r;
				}
			}// end for
		}

		query += " )";
	}
	query =query.trim();
//out.println("query --> "+ query);
	if(assign_users.indexOf(",") != -1) assign_users = assign_users.substring(1);




        ptst = con.prepareStatement("select * from active_contractor_latest_1 "+query+" order by client , hiredate desc ");
//System.out.println(
		ptst1 = con.prepareStatement("select distinct client from active_contractor_latest_1  "+query+"  order by client");
		ptst2 = con.prepareStatement("select distinct accmanager from active_contractor_latest_1   order by accmanager");

		ptst7 = con.prepareStatement("select gross  from active_contractor_revgm where  name=? and clientid=?  order by we_date desc");

		ptst8 = con.prepareStatement("select gross_margin , term_date from active_contractor_perm where accmngr like '%"+fullname+"%'  "+query1);
		
		
		
		users = addUser(ptst2.executeQuery());

		//System.out.println("select * from active_contractor_latest_1 "+query+" order by client ");

		//if(recr != null && !recr.equals("") ) { ptst.setString(1,recr); ptst.setString(2,recr);  ptst1.setString(1,recr); ptst1.setString(2,recr); }

					//System.out.println("hi4567");
	}catch(Exception e) {System.out.println(e); }

	int active_recr=0,active_pass=0, perm_count=0;
	Double total_gm=0.0,gm_recr=0.0,gm_pass=0.0,recr_avg=0.0,pass_avg=0.0 , recr_bill=0.0, recr_pay=0.0 ,recr_gmp=0.0, pass_gmp=0.0 , perm_gross=0.0;
	DecimalFormat df = new DecimalFormat("###0.00");


	SaveMsg("Accessed MY GM and Headcount Page");
		d2 = new Date();
	 	rs = ptst8.executeQuery();
		 while(rs.next()){ 
			try{
				d1 = sdf.parse(rs.getString(2));
				if(d1.after(d2)) {
					perm_count++; perm_gross += Double.parseDouble(rs.getString(1));
				}
		  } catch(Exception e){System.out.println(e);}
		   }

		   //System.out.println("perm_count -->"+perm_count);
%>

<script language='JavaScript'>
	// document.addEventListener('contextmenu', event => event.preventDefault());
	window.oncontextmenu = function () {
		alert('Mouse right click is Disabled')
		return false;
	}
	
        //alert('<%=company%>');
    $(document).ready(function(){
        
         
        var compflag = true;
                
		
        
        if('<%=compid%>' != null){
            $( "#compid" ).val( '<%=compid%>' );
        }
        
		if('<%=status%>' != null){
            $( "#statusActive" ).val( '<%=status%>' );
        }
        //$("#company").on("keyup", function(){
        //    dosomething();
        //})
        $('.spinDiv').hide();
        $('.tablerow').show();
        $('#myForm').on('submit', function(e){
            e.preventDefault();
           
            this.submit();
        });
		$("#filter").on("keyup", function () {
			var value = $(this).val().toLowerCase();
			$("#Active_Contractors_List tbody tr").filter(function () {
				$(this).toggle($(this).text().toLowerCase().indexOf(value) > -1)
			});
		});
		$('#company').tokenize2({
			dropdownMaxItems: 200,
			placeholder: 'Select Companies'
		})
		 
        if('<%=company%>' != null){
			let compString = '<%=company%>';
			let companies = compString.split(',');
			companies = companies.filter(Boolean);
			for (let i = 0; i < companies.length; i++) {
				// $('#company option[value="'+companies[i]+'"]').attr('selected', true)
				// $('#company option[value=' + companies[i] + ']').attr('selected', true);
				$('#company').tokenize2().trigger('tokenize:tokens:add', [companies[i], companies[i], true]);				
			}
			// if(!companies.length){
			// 	$('#company').tokenize2().trigger('tokenize:tokens:add', ['All', 'All', true]);
			// }
		}
		// var allToken = true;
		// $('#company').on('tokenize:tokens:add', function(e, value){
		// 	if(((value == 'All') && allToken) || ($('#company').val().includes('All') && value != 'All')){
		// 		allToken = false;
		// 		$('#company').tokenize2().trigger('tokenize:clear')
		// 		$('#company').tokenize2().trigger('tokenize:tokens:add', ['All', 'All', true]);
		// 	} else{
		// 		allToken = true;
		// 	}			
		// });
		$('#company').on('tokenize:tokens:added', function(){
			$(this).tokenize2().input.blur();
			$(this).tokenize2().input.focus();
		});
		$('#company').on('tokenize:select', function(container){
			$(this).tokenize2().trigger('tokenize:search', [$(this).tokenize2().input.val()]);
		});
		if($('#Active_Contractors_List tbody tr').length){
			$('.downloadExcel').show();
		} else{
            $('.downloadExcel').hide();
        }
	});
	function getData() {
		let companies = $('#company').val();
		companies.forEach(function(item, i) {
			companies[i] = item.replace("&", "%26");
		})
		// companies = (companies == 'All') ? '' : companies;
		//let recrval = ( $('#recr').val() ) ? '&recr='+$('#recr').val() : '';
		window.location = 'active_mygm_headcount_report.jsp?compid=&action=Search&company='+companies.join()+'&statusActive='+$('#statusActive').val();
	}
    function downloadExcel(type, fn, dl) {
			
		let sheetName = 'MYGM Active Head Count Report';

		var elt = document.getElementById('Active_Contractors_List');
		var wb = XLSX.utils.table_to_book(elt, { sheet: 'Report', raw : true });
		
		return dl ?
			XLSX.write(wb, { bookType: type, bookSST: true, type: 'base64' }) :
			XLSX.writeFile(wb, fn || (sheetName +'.' + (type || 'xlsx')));

    }
</script>
<style>
	.filtersvg {
		width: 16px;
		height: 16px;
	}
    .spinDiv{
        top: 48%;
        left: 48%;
        position: absolute;
    }
    .tablerow{
        display:none;
    }
    iframe {
        height: 160px;
        width: 100%;
        border: 0;
    }
    body{
        font-size:14px;
    }
    .btn {
        padding: 2px 8px;
    }::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-thumb{border:3px solid rgba(0,0,0,0);background-color:#9DAABF;background-clip:padding-box;border-radius:80px}::-webkit-scrollbar-thumb:hover{background-color:#27303E}*{scrollbar-color: light;scrollbar-width: thin}
    .toast {
        position: fixed;
        bottom: 10px;
        right: 10px;
        width: 250px;
    }
    .form-control:focus{
        box-shadow:0 0 0 0.08rem rgba(0, 123, 255, 0.25);
    }
    .btn.focus, .btn:focus {
        box-shadow: 0 0 0 0.1rem rgba(108,117,125,.5);
    }
    .table tbody tr:last-child td{
        border-bottom:1px solid #dee2e6;
    }
    .table tbody tr:first-child th{
        border-top:0px;
    }
    #date{
        width: 71%;
        float: left;
        min-width: 150px;
    }
	#date1{
        width: 71%;
        float: left;
        min-width: 150px;
    }
    .ui-datepicker-trigger{
        position: absolute;
        right: 41px;
        top: -2px;
    }
    .ui-datepicker-trigger.btn{
        box-shadow: none !important;
    }
    .ui-datepicker-trigger img{
        width: 20px;
        height: 20px;
    }
	.cards .card{
		height: 150px;
		width: 250px;
		min-width: 250px;
	}
	.tokenize>.tokens-container{
		text-align: left
	}
	.token-search{
		min-width: 75px !important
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
    #accuickHomeBtn,#noHomeBtn, #dropBtn{
        display: none;
    }
</style>
</head>
<body>
    <div id="mainHead" class="row">
        <div class="col-12 text-center">MY GM Headcount Report
            <a href='javascript:void(0)' target='AccuickHome' id='accuickHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <a href='../Home1.jsp' target='AccuickHome' id='noHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <button type="button" id='dropBtn' class="btn btn-sm text-white border-white dropdown-toggle float-right py-0" data-toggle="dropdown">Open Tabs</button>
            <div id="linksDrop" class="dropdown-menu"></div>
		</div>
    </div>
    <div class='container-fluid px-5 py-3'>
	<input type=hidden name='comptemp' id='comptemp' >
    <form id='myForm' name='myForm'>
		<input type=hidden name='compid' id='compid' >
		<input type=hidden name='action' id='action' value='Search'>
		
		<div class="row mx-auto mt-2 mb-3 text-center">
			
			<div class="col-4 pr-0">
				<select  id="company" name="company" class="form-control form-control-sm"  placeholder='Select the  company' multiple size="1">
				<%-- <option value="All">ALL</option> --%>
				<%
									
					rs =ptst1.executeQuery();
					while(rs.next()) out.println("<option value='"+ rs.getString(1)+"'>"+rs.getString(1)+"</option>");
					
				%>
				</select>
			</div>
			
			<div class="col-2 text-left">
				<button type="button" class="btn btn-info btn-sm" onclick="getData()">Get Data</button>
			</div>
		</div>
		<div class="d-flex justify-content-start my-2 cards">
			<div class="card mx-3">
				<div class="card-header text-center align-content-center">
					<h6 class='mb-0'>Active HeadCount</h6>
				</div>
				<div class="card-body pt-3">
					<div class='font-weight-bold text-info text-center pb-1' id='active_total'>&nbsp;</div>
					<div class='pb-2 d-flex justify-content-around card-text text-secondary'>
						<div>Recruited</div>
						<div>Passthru</div>
					</div>
					<div class='py-1 d-flex justify-content-around card-text'>
						<div class='font-weight-bold text-info' id='active_recr'>&nbsp;</div>
						<div class='font-weight-bold text-info' id='active_pass'>&nbsp;</div>
					</div>
				</div>
			</div>
			<div class="card mx-3">
				<div class="card-header text-center align-content-center">
					<h6 class='mb-0'>Weekly GM</h6>
				</div>
				<div class="card-body">
						
						<div class='font-weight-bold text-info text-center pb-1' id='total_gm'>&nbsp;</div>
					<div class='pb-2 d-flex justify-content-around card-text text-secondary'>
						<div>Recruited</div>
						<div>Passthru</div>
					</div>
					<div class='py-1 d-flex justify-content-around card-text'>
						<div class='font-weight-bold text-info' id='gm_recr'>&nbsp;</div>
						<div class='font-weight-bold text-info' id='gm_pass'>&nbsp;</div>
					</div>
				</div>
			</div>

			<div class="card mx-3">
				<div class="card-header text-center align-content-center">
					<h6 class='mb-0'>Active Perm</h6>
				</div>
				<div class="card-body">
						
						
					<div class='pb-2 d-flex justify-content-around card-text text-secondary'>
						<div>Count</div>
						<div>Gross</div>
					</div>
					<div class='py-1 d-flex justify-content-around card-text'>
						<div class='font-weight-bold text-info' id='perm_count'>&nbsp;</div>
						<div class='font-weight-bold text-info' id='perm_gross'>&nbsp;</div>
					</div>
				</div>
			</div>
			
			<%
				if(!assign_users.equals("")){
					out.println("<div class='card mx-3' style='width: calc( 100vw - 600px);height: auto;'>");
						out.println("<div class='card-header text-center align-content-center'>");
							out.println("<h6 class='mb-0'>Recruiters</h6>");
						out.println("</div>");
						out.println("<div class='card-body'>");
							out.println("<div> "+ assign_users +"</div>");
						out.println("</div>");
					out.println("</div>");
				}
			%>

			<%
			// if(!assign_users.equals("")) out.println("<div> Assigned Users : "+ assign_users +"</div>");
			%>
			<!--	<div class="card mx-3">
				<div class="card-header text-center align-content-center">
					<h6 class='mb-0'>Average Hourly GM</h6>
				</div>
				<div class="card-body">
					<div class='pb-2 d-flex justify-content-around card-text text-secondary'>
						<div>Recruited</div>
						<div>Passthru</div>
					</div>
					<div class='py-1 d-flex justify-content-around card-text'>
						<div class='font-weight-bold text-info' id='recr_avg'>&nbsp;</div>
						<div class='font-weight-bold text-info' id='pass_avg'>&nbsp;</div>
					</div>
				</div>
			</div>
			<div class="card mx-3">
				<div class="card-header text-center align-content-center">
					<h6 class='mb-0'>GM%</h6>
				</div>
				<div class="card-body">
					<div class='pb-2 d-flex justify-content-around card-text text-secondary'>
						<div>Recruited</div>
						<div>Passthru</div>
					</div>
					<div class='py-1 d-flex justify-content-around card-text'>
						<div class='font-weight-bold text-info' id='recr_gmp'>&nbsp;</div>
						<div class='font-weight-bold text-info' id='pass_gmp'>&nbsp;</div>
					</div>
				</div>
			</div>
			<div class="card mx-3">
				<div class="card-header text-center align-content-center">
					<h6 class='mb-0'>Avg Bill vs Avg Pay</h6>
				</div>
				<div class="card-body">
					<div class='pb-2 d-flex justify-content-around card-text'>
						<div>Recruited</div>
					</div>
					<div class='py-1 d-flex justify-content-around card-text'>
						<div>
							<span class='font-weight-bold text-info' id='recr_bill'>&nbsp;</span>
							<span class='px-1'>VS</span>
							<span class='font-weight-bold text-info' id='recr_pay'>&nbsp;</span>
						</div>
					</div>
				</div>
			</div>-->
		</div>


		<div class="form-inline mr-5">
			<label class='text-secondary' for="statusActive">Status:</label>
			<select class="form-control form-control-sm mx-2" id="statusActive" name="statusActive" onchange="getData()">
				<%-- <option value="" selected> ALL </option> --%>
				<option value="1">Active</option>
				<option value="0">In-Active</option>
			</select>
		</div>

    </form>
	<% if(action != null && action.equals("Search") ) {  %>
    <center><h3>MY GM Headcount Report</h3></center>
<div class='row mx-0'>
	<div class='pt-2 px-4 col-3'>
		<div class="filter form-group" style="margin-bottom:5px;">
			<div class="input-group">
				<div class="input-group-prepend">
				<span class="input-group-text"><img src="../bs4/fontawesome/svgs/solid/filter.svg" class="filtersvg"></span>
				</div>
				<input type="text" name="search" class="form-control form-control-sm" placeholder="Filter the list" id="filter">
			</div>
		</div>
	</div>
	<div class='col-9 pt-2 '>
		<a class='downloadExcel mr-2 btn btn-sm btn-outline-info float-right mb-2' onclick='downloadExcel()'>
			Export to Excel
		</a>
	</div>
	
</div>
<table id="Active_Contractors_List" class="tablesorter" border="0" cellpadding="5" cellspacing="0" >
    <thead>
        <tr height=30><th></th><!--<th nowrap>Position ID</th>--><th nowrap>Payroll Name</th><th nowrap>Client</th><!--<th nowrap>Personal Mobile</th><th nowrap>Home Phone</th><th nowrap>Personal Email</th>--><th nowrap>Tax Term</th><th nowrap>JobTitle</th><th nowrap>Client JobID</th><th nowrap>Workorder</th><th nowrap>Hire Date</th><!--<th nowrap>Actual End Date</th>--><th nowrap>Estimated End Date</th><th nowrap>Status</th><th nowrap>Bill Rate</th><th nowrap>Pay Rate</th><!--<th nowrap>Gross</th>--><th nowrap>Account Manager</th><th nowrap>Recruiter</th><th nowrap>Placement Type</th></tr>
    </thead>
    <tbody>

<%
//System.out.println("hi");

rs = ptst.executeQuery();
int count=1;
String body="",gross="";
while(rs.next()){
	//System.out.println("Positionid --> "+ rs.getString(2));

//	gross = getGross(rs.getString(21),rs.getString(22),rs.getString(6),rs.getString(10));
	  ptst7.setString(1,rs.getString(4)); ptst7.setString(2,rs.getString(6));
	rs1 =ptst7.executeQuery(); if(rs1.next()) gross = rs1.getString(1);
	//System.out.println("Hi1");

	//gross =  rs.getString(23);
	if(gross.startsWith("-"))  gross="<font color=red>"+gross+"</font>";
	if(getActive(rs.getString(17)).equals("Active"))
	out.println("<tr height=25>");
	out.println("<td>"+ count++ +"</td><!--<td>"+rs.getString(2)+"</td>-->");
	if(!rs.getString(3).equals("0"))
	out.println("<td nowrap><a href='../../Accuick3/Candidate/Candidate.jsp?Cid="+rs.getString(3)+"&Userid="+Userid+"&Username="+Username+"' target='"+rs.getString(3)+"'>"+rs.getString(4)+"</a></td>");
	else out.println("<td>"+rs.getString(4)+"</td>");

	out.println("<td nowrap align=left>"+rs.getString(5)+"</td>");
	//out.println("<td nowrap>"+rs.getString(7)+"</td>");
	//out.println("<td nowrap>"+rs.getString(8)+"</td>");
	//out.println("<td nowrap>"+rs.getString(9)+"</td>");
	out.println("<td nowrap>"+rs.getString(10)+"</td>");  // taxterm
    out.println("<td nowrap >"+rs.getString(13)+"</td>");  // job title
	out.println("<td nowrap>"+rs.getString(11)+"</td>");  // reqno
	out.println("<td nowrap>"+rs.getString(24)+"</td>");  // workorder
	out.println("<td nowrap>"+getDate(rs.getString(14))+"</td>");  // hiredate
	//out.println("<td nowrap>"+ getDate(rs.getString(15))+"</td>");  // enddate
	out.println("<td nowrap>"+ getDate(rs.getString(16))+"</td>");  // est enddate
	out.println("<td nowrap>"+ getActive(rs.getString(17))+"</td>");  // status
	out.println("<td nowrap>$"+rs.getString(21)+"</td>");  // billrate
	out.println("<td nowrap>$"+rs.getString(22)+"</td>");  // payrate
	//out.println("<td nowrap>"+gross+"%</td>");  // grossmargin
	out.println("<td >"+rs.getString(18)+"</td>");  // accmngr
	out.println("<td nowrap>"+rs.getString(19)+"</td>");  // recr
	out.println("<td nowrap>"+rs.getString(20)+"</td>");  // type
	
	out.println("</tr>");
	
	if(rs.getString(17).equals("1")){
		if(rs.getString(20).equals("Recruited")) { 
			active_recr++;
			if(!rs.getString(21).equals("") && !rs.getString(21).equals("0")) 	recr_bill += rs.getDouble(21);
			if(!rs.getString(22).equals("") && !rs.getString(22).equals("0")) recr_pay += rs.getDouble(22);

			if(!rs.getString(21).equals("") && !rs.getString(22).equals("") && !rs.getString(21).equals("0") && !rs.getString(22).equals("0")) {
				recr_avg += Double.parseDouble(gross); //getGM(rs.getString(21),rs.getString(22),rs.getString(6),rs.getString(10));
				gm_recr += Double.parseDouble(gross);//getGM(rs.getString(21),rs.getString(22),rs.getString(6),rs.getString(10));
				recr_gmp += Double.parseDouble(gross);////Double.parseDouble(getGross(rs.getString(21),rs.getString(22),rs.getString(6),rs.getString(10)));
			}
		}
		if(rs.getString(20).indexOf("Pass") != -1){
			active_pass++;
			if(!rs.getString(21).equals("") && !rs.getString(22).equals("") && !rs.getString(21).equals("0") && !rs.getString(22).equals("0")) {
			pass_avg += Double.parseDouble(gross);// getGM(rs.getString(21),rs.getString(22),rs.getString(6),rs.getString(10));
			gm_pass += Double.parseDouble(gross); //getGM(rs.getString(21),rs.getString(22),rs.getString(6),rs.getString(10));
			pass_gmp += Double.parseDouble(gross);// Double.parseDouble(getGross(rs.getString(21),rs.getString(22),rs.getString(6),rs.getString(10)));
			}
		}
		if(!rs.getString(21).equals("") && !rs.getString(22).equals("") && !rs.getString(21).equals("0") && !rs.getString(22).equals("0")) {
		total_gm += Double.parseDouble(gross); //getGM(rs.getString(21),rs.getString(22),rs.getString(6),rs.getString(10));
		}
	}
}
%>
	</tbody>
	</table>
<% } %>

	</body>
</html>

<script language='JavaScript'>
	document.getElementById('active_recr').innerHTML = '<%=active_recr%>';
	document.getElementById('active_pass').innerHTML = '<%= active_pass %>';
	document.getElementById('active_total').innerHTML = '<%= (active_recr + active_pass) %>';
	document.getElementById('total_gm').innerHTML = '<%=getFormat(total_gm*40)%>';
	document.getElementById('gm_recr').innerHTML = '<%=getFormat(gm_recr*40)%>';
	document.getElementById('gm_pass').innerHTML = '<%=getFormat(gm_pass*40)%>';

	document.getElementById('perm_count').innerHTML = '<%= perm_count %>';
	document.getElementById('perm_gross').innerHTML = '<%=getFormat(perm_gross)%>';


	//document.getElementById('recr_avg').innerHTML = '<%=getFormat(recr_avg/active_recr)%>';
	//document.getElementById('pass_avg').innerHTML = '<%=getFormat(pass_avg/active_pass)%>';

	//document.getElementById('recr_gmp').innerHTML = '<%=getFormat(recr_gmp/active_recr)%>';
	//document.getElementById('pass_gmp').innerHTML = '<%=getFormat(pass_gmp/active_pass)%>';

	//document.getElementById('recr_bill').innerHTML = '<%=getFormat(recr_bill/active_recr)%>';
	//document.getElementById('recr_pay').innerHTML = '<%=getFormat(recr_pay/active_recr)%>';


</script>

<%!

public String getFormat(Double val) {
	DecimalFormat df = new DecimalFormat("###0.00");
	String value="0";
	try{
		if(val.isNaN() == false) value = df.format(val);
	}catch(Exception e){System.out.println(e); }
//System.out.println("val --> "+ val +" value --> "+ value);
	return value;

}
public String getDate(String date){
	String value=date;
		
		if(value.indexOf("1900") != -1) value="";

	return value;
}

public String getActive(String val){
	String value="";
				if(val != null && val.equals("1")) value="Active"; else value="InActive";
	return value;
}
/*
public  String getGross(String billrate, String payrate, String compid , String taxterm ){
	String value="";
		String vms = getVMSFee(compid);
		System.out.println("vms --> " +vms);
		double burden = 0.0, adbillrate=0.0;

		DecimalFormat df = new DecimalFormat("###0.00");
		//df.setMaximumFractionDigits(2);
		
		System.out.println("billrate1 --> "+ billrate +" payrate1 --> "+ payrate);
		
		if(!billrate.equals("") && !payrate.equals("") && !billrate.equals("0") && !payrate.equals("0")) {

		if(vms.equals("")) vms="0";
		if(!vms.equals("") && !billrate.equals("") && !payrate.equals("0") ) {

			if(taxterm.equals("W2")) burden = Double.parseDouble(payrate)*1.20;
			if(taxterm.equals("C2C")) burden = Double.parseDouble(payrate)*1.05;

			if(compid.equals("9626") && taxterm.equals("W2")) burden = Double.parseDouble(payrate)*1.15;
			if(compid.equals("9581") && taxterm.equals("W2")) burden = Double.parseDouble(payrate)*1.45;

			//vms =  getDecimal(100/(100 -  Double.parseDouble(vms)));
			vms =  getDecimal1( (100 +  Double.parseDouble(vms))/100 );
			//System.out.println("vms1 --> " +vms);

			adbillrate  =  Double.parseDouble(billrate) / Double.parseDouble(vms);

System.out.println("burden --> "+  burden);
System.out.println("corrected billrate --> "+   adbillrate );
//System.out.println("gross --> "+ (  adbillrate - burden ));
			value =  String.valueOf(df.format( adbillrate   - burden )) ;
			value =  String.valueOf(Math.round ( ( Double.parseDouble(value)/Double.parseDouble(billrate) ) * 100 ) );

			if(value.startsWith("-")) value="0";
		}
		}// end if billrate
//System.out.println("billrate --> "+ billrate +" payrate --> "+ payrate +" vmsfee --> "+ vms +" gross -->"+ value);
	return value;
}
public  Double getGM(String billrate, String payrate, String compid , String taxterm ){
	Double value=0.0;
		String vms = getVMSFee(compid);
		//System.out.println("vms --> " +vms);
		double burden = 0.0, adbillrate=0.0;

		DecimalFormat df = new DecimalFormat("###0.00");
		//df.setMaximumFractionDigits(2);
		
		System.out.println("billrate --> "+ billrate +" payrate --> "+ payrate);

		if(!billrate.equals("") && !payrate.equals("") && !billrate.equals("0") && !payrate.equals("0")) {

		if(vms.equals("")) vms="0";
		if(!vms.equals("") && !billrate.equals("") && !payrate.equals("0") ) {

			if(taxterm.equals("W2")) burden = Double.parseDouble(payrate)*1.20;
			if(taxterm.equals("C2C")) burden = Double.parseDouble(payrate)*1.05;

			if(compid.equals("9626") && taxterm.equals("W2")) burden = Double.parseDouble(payrate)*1.15;
			if(compid.equals("9581") && taxterm.equals("W2")) burden = Double.parseDouble(payrate)*1.45;

		//	vms =  getDecimal(100/(100 -  Double.parseDouble(vms)));

		vms =  getDecimal1( (100 +  Double.parseDouble(vms))/100 );
			

			adbillrate  =  Double.parseDouble(billrate) / Double.parseDouble(vms);


			value =   adbillrate   - burden  ; 
			
			if(String.valueOf(value).startsWith("-")) value=0.0;
			
		}
		}// end if billrate payrate

	return value;
}
public String getDecimal(Double d){
	String val = String.valueOf(d);
	System.out.println("val --> "+ val);
	int start=0,end=0;
			start = val.indexOf(".");
			if(start != -1 && !val.equals("1.0")){
				try{
					val = val.substring(0,start+4);
				}catch(Exception e){System.out.println(e); }
			}
	return val;
}

public String getDecimal1(Double d){
	String val = String.valueOf(d);
	int start=0,end=0;
			start = val.indexOf(".");
			if(start != -1){
				try{
					val = val.substring(0,start+5);
				}catch(Exception e){System.out.println(e); }
			}
	return val;
}
public   String getVMSFee(String client){
		String value="";
				if(client.equals("9399")) value="0";
if(client.equals("3146")) value="2.25";
if(client.equals("10068")) value="0";
if(client.equals("12338")) value="3.5";
if(client.equals("12544")) value="3.314";
if(client.equals("12812")) value="3";
if(client.equals("11680")) value="2.75";
if(client.equals("10276")) value="1.99";
if(client.equals("9626")) value="2";
if(client.equals("12363")) value="3.25";
if(client.equals("12238")) value="2.65";
if(client.equals("12509")) value="5";
if(client.equals("9743")) value="0";
if(client.equals("9957")) value="3.9";
if(client.equals("12366")) value="2.7";
if(client.equals("12508")) value="2.7";
if(client.equals("12235")) value="3";
if(client.equals("790")) value="3";
if(client.equals("12244")) value="0";
if(client.equals("10061")) value="3";
if(client.equals("3404")) value="2.25";
if(client.equals("13172")) value="0";
if(client.equals("12150")) value="3.5";
if(client.equals("12496")) value="5";
if(client.equals("12997")) value="2.8";
if(client.equals("1069")) value="0";
if(client.equals("610")) value="0";
if(client.equals("12956")) value="3";
if(client.equals("10812")) value="1.99";
if(client.equals("11406")) value="0";
if(client.equals("10594")) value="0";
if(client.equals("12247")) value="2.25";
if(client.equals("9581")) value="0";
if(client.equals("10583")) value="2.4";
if(client.equals("12345")) value="4";
if(client.equals("12341")) value="1.99";
if(client.equals("12345")) value="0";
if(client.equals("12955")) value="3";
if(client.equals("12152")) value="3";
if(client.equals("12368")) value="1.55";
if(client.equals("1906")) value="13.225";
if(client.equals("13116")) value="3";
if(client.equals("10307")) value="2";
if(client.equals("11543")) value="0";
if(client.equals("12943")) value="5";
if(client.equals("10765")) value="2.5";
if(client.equals("12380")) value="3.85";
if(client.equals("12343")) value="3.31";
if(client.equals("12348")) value="3";
if(client.equals("12520")) value="5";
if(client.equals("12355")) value="1.95";
if(client.equals("11866")) value="3.75";
if(client.equals("12000")) value="3.95";
if(client.equals("12470")) value="3";
if(client.equals("12349")) value="3";
if(client.equals("3390")) value="3.5";
if(client.equals("12659")) value="3.5";
if(client.equals("10459")) value="7";
if(client.equals("12351")) value="0";
if(client.equals("11846")) value="0";
if(client.equals("9597")) value="2.8";
if(client.equals("13110")) value="3.2";
if(client.equals("2612")) value="3";
if(client.equals("13142")) value="3.314";
if(client.equals("9881")) value="3";
if(client.equals("12502")) value="1.95";
if(client.equals("11358")) value="2";
if(client.equals("2584")) value="2.5";
if(client.equals("12242")) value="4";
if(client.equals("11936")) value="3";
if(client.equals("11717")) value="0";
if(client.equals("12335")) value="3.95";
if(client.equals("11617")) value="0";
if(client.equals("11356")) value="3";

		return value;
	}
*/
	public ArrayList<String> addUser(ResultSet rs){

		ArrayList <String> users = new ArrayList<String>();
		String user="";
		try{
				while(rs.next()){
					user = rs.getString(1);
					if(user.indexOf("/") != -1) { users.add(user.substring(0,user.indexOf("/"))); users.add(user.substring(user.indexOf("/")+1));  }
					else users.add(user);
				}

				Set<String> s = new LinkedHashSet<String>(users); 
				users = new ArrayList<String>();
				users.addAll(s);
		}catch(Exception e){System.out.println(e); }
	
		return users;
	}

	public ArrayList<String> getRecruiters(ResultSet rs){

		ArrayList <String> users = new ArrayList<String>();
		String user="";
		try{
				while(rs.next()){
					user = rs.getString(1);
					if(user.indexOf("/") != -1) { users.add(user.substring(0,user.indexOf("/"))); users.add(user.substring(user.indexOf("/")+1));  }
					else users.add(user);
				}

				Set<String> s = new LinkedHashSet<String>(users); 
				users = new ArrayList<String>();
				users.addAll(s);
		}catch(Exception e){System.out.println(e); }
	
		return users;
	}
%>