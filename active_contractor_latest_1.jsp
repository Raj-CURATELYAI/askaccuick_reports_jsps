<%@ page import="java.util.*,java.io.*,java.sql.*,java.util.Date,java.text.*"  %>
<jsp:useBean id="actreport" scope="session" class="Accuick.ActivityReportClass" />
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../phone_format.jsp" %> 
<%@ include file="vmsfee.jsp" %> 
<%@include file="../Log/Log.jsp"%>
<%

    String Userid = (String)session.getAttribute("Userid");
    String Username = (String)session.getAttribute("Username");

    if(Username == null || Username.equals("null")) response.sendRedirect("../Login.htm");

    String status = request.getParameter("statusActive");

    String query="";
    if(status == null) query = " where status = 1 ";

    if(status != null && status.equals("1")) query = " where status = 1";
    if(status != null && status.equals("0")) query = "where  status = 0";
    
    //query ="where positionid='J5F123660'";

    Accuick.DataBase db = Accuick.DataBase.getInstance();
    Connection conn = null;
    conn = db.getConnection();
    //System.out.println("select * from active_contractor_latest_1 "+query+"  order by client");
    PreparedStatement ptst = conn.prepareStatement("select * from active_contractor_latest_1 "+query+"  order by client");

    // PreparedStatement ptst = conn.prepareStatement("select * from active_contractor_latest_1 where positionid='53B053218' ");
    ResultSet rs =null, rs2=null, rs1=null;

    actreport.setBody("");

    PreparedStatement ptst2 =conn.prepareStatement("select compname,id from company where deleteflag=0");
    rs2 =ptst2.executeQuery();

	 PreparedStatement ptst3 =conn.prepareStatement("select portfolio_manager, portfolio_payout, placement_type, gross , billrate,payrate , tentative_enddate from active_contractor_revgm where positionid=? and name=? and clientid=?  order by we_date desc");
	// PreparedStatement ptst3 =conn.prepareStatement("select portfolio_manager, portfolio_payout, placement_type, gross , billrate,payrate , tentative_enddate from active_contractor_revgm where positionid=? and  clientid=?  order by we_date desc");
	 PreparedStatement ptst4 =conn.prepareStatement("select portfolio_manager, portfolio_payout, placement_type, gross, billrate, payrate , tentative_enddate from active_contractor_revgm where name=? and clientid=? order by we_date desc");

		SaveMsg("Accessed Active Contractor Page");
%>
<?xml version="1.0" encoding="UTF-8" ?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Active Contractor</title>

    <style>
        body {font-family: Verdana,Arial,Helvetica,sans-serif!important;font-size: 11px;}::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-thumb{border:3px solid rgba(0,0,0,0);background-color:#9DAABF;background-clip:padding-box;border-radius:80px}::-webkit-scrollbar-thumb:hover{background-color:#27303E}*{scrollbar-color: light;scrollbar-width: thin}
        .ui-menu .ui-menu-item{
            font-size: 12px !important;
        }
        .ui-menu.ui-autocomplete{
            z-index: 9999;
            max-height: 165px;
            overflow-x: hidden;
            overflow-y: auto;
            border-radius: 3px;
            width: 220px !important;
        }
        tbody tr{
            height:25px;
            
        }
        tbody tr:nth-child(even){
            background: #eeeeee;
        }
        tbody tr:hover{
            background: #a4a4a4;
        }
        td{
            font-family:Verdana, Arial, Helvetica, sans-serif; font-size:11px; font-stretch:expanded; 
            color:#000000;
            padding-left:10px;
        }
        
        th{
            text-align:left;
            background-color:#66a2b3;
            color:#eeeeee;
            height:25px;
            font-family: Verdana, Arial, Helvetica, sans-serif;
            font-size: 11px;
            font-weight: bold;
            text-decoration: none;
        }
        .tablesorter-default .header, .tablesorter-default .tablesorter-header {
            background-position: center right;
            background-image: url(data:image/gif;base64,R0lGODlhFQAJAIAAACMtMP///yH5BAEAAAEALAAAAAAVAAkAAAIXjI+AywnaYnhUMoqt3gZXPmVg94yJVQAAOw==);
            background-repeat: no-repeat;
            cursor: pointer;
            white-space: normal;
            padding: 5px 20px 5px 10px;
        }

        .tablesorter-default thead .headerSortUp, .tablesorter-default thead .tablesorter-headerSortUp, .tablesorter-default thead .tablesorter-headerAsc {
            background-image: url(data:image/gif;base64,R0lGODlhFQAEAIAAACMtMP///yH5BAEAAAEALAAAAAAVAAQAAAINjI8Bya2wnINUMopZAQA7);
            border-bottom: #000 2px solid;
        }

        .tablesorter-default thead .headerSortDown, .tablesorter-default thead .tablesorter-headerSortDown,	.tablesorter-default thead .tablesorter-headerDesc {
            background-image: url(data:image/gif;base64,R0lGODlhFQAEAIAAACMtMP///yH5BAEAAAEALAAAAAAVAAQAAAINjB+gC+jP2ptn0WskLQA7);
            border-bottom: #000 2px solid;
        }
        table{
            width:97%;
            margin:20px;
        }
        .fs-12{
            font-size:12px !important;
        }
        label {
            margin-bottom: 2px !important;
        }
        .form-group {
            margin-bottom: 5px !important;
        }
        .form-control,label {
            font-family: Verdana, Arial, Helvetica, sans-serif !important;
            font-size: 13px !important;
        }.form-control:focus {
            box-shadow: none !important;
        }
        .downloadExcel:hover{
            cursor: pointer;
        }
        .filtersvg {
            width: 10px;
            height: 10px;
        }
        .highbg td{
            color: white !important;
        }
        .highbg td a{
            color: #ffc107 !important;
        }
        .highbg {
            background-color: #7696b3!important;
        }
        img.update, img.delete{
            height: 17px;
            width: 17px;
            cursor: pointer;
        }
        .actions{
            min-width: 100px;
        }
        .loader1{
            display: inline-block;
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
    <%-- <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/jquery/1.9.1/jquery.min.js"></script>  --%>
    <link rel="stylesheet" href="../bs4/css/bootstrap.min.css"> 
    <script src="../bs4/jquery.min.js"></script> 
    <script src="../bs4/js/bootstrap.bundle.min.js"></script>

    <script src="../bs4/jquery-ui/jquery-ui.min.js"></script>
    <link rel="stylesheet" href="../bs4/jquery-ui/jquery-ui.min.css">


    <script type="text/javascript" src="../bs4/jquery.tablesorter.min.js"></script>

    <script type="text/javascript" src="./excel1/shim.min.js"></script>

	<script type="text/javascript" src="./excel1/xlsx.full.min.js"></script>

	<script type="text/javascript" src="./excel1/Blob.js"></script>
	<script type="text/javascript" src="./excel1/FileSaver.js"></script>
	<script src="../bs4/custom/js/goToHome.js?v=344"></script>
  
    <script>
        // document.addEventListener('contextmenu', event => event.preventDefault());
        window.oncontextmenu = function () {
            alert('Mouse right click is Disabled')
            return false;
        }
        $(document).ready(function(){
            let searchParams = new URLSearchParams(window.location.search);
            if(searchParams.has('statusActive')){
                $('#statusActive').val(searchParams.get('statusActive'));
            }
            $('#Active_Contractors_List tr').on('click', function(){
                $('#Active_Contractors_List tr td .btn').removeClass('btn-outline-warning');
                $('#Active_Contractors_List tr td .btn').addClass('btn-outline-secondary');
                $('#Active_Contractors_List tr').removeClass('highbg');
                $(this).addClass('highbg');
                $(this).find('td .btn').removeClass('btn-outline-secondary');
                $(this).find('td .btn').addClass('btn-outline-warning');
            });
            $("#filter").on("keyup", function () {
                var value = $(this).val().toLowerCase();
                $("#Active_Contractors_List tbody tr").filter(function () {
                    $(this).toggle($(this).text().toLowerCase().indexOf(value) > -1)
                });
            });	
            $('#status').on('change', function() {
                if(this.value  == 0){
                    $("#enddate").prop('required',true);
                }
                else{
                    $("#enddate").prop('required',false);
                }
            });
            // $('#statusActive').on('change', function() {
            //     if(this.value  == 0){
            //         $("#enddate").prop('required',true);
            //     }
            //     else{
            //         $("#enddate").prop('required',false);
            //     }
            // });

            
            // $("#table").tablesorter({widgets: ['zebra']});
            $.getJSON('getRecruiters.jsp', function (data) {
                var tostring = JSON.stringify(data);
                var tojson = JSON.parse(tostring);
                
                $("#accmanager").autocomplete({
                    source: tojson
                });
                $('#recr').autocomplete({
                    source: tojson
                });
            });
            var companyNames = [
                <% while(rs2.next())
                out.println(" { label:\""+rs2.getString(1)+"\",id:\""+rs2.getString(2)+"\"},");%>
            ];
            var compflag = true;
            $("#client").autocomplete({
                source: function(request, response) {
                    var results = $.ui.autocomplete.filter(companyNames, request.term);
                    response(results.slice(0, 8));
                },
                select: function( event, ui ) {
                    $( "#client" ).val( ui.item.label );
                    $( "#compid" ).val( ui.item.id );                
                    compflag = false;
                    return false;
                }
            });
            $("#upexcelinput").change(function () {
                if ($(this).val().substr($(this).val().lastIndexOf('.') + 1).toLowerCase() != 'xlsx') {
                    $("#upexcelinput").val(null);
                    alert("Only 'xlsx' format is allowed");
                }
            });
            $("#uploadexcelbtn").click(function(event) {
                event.preventDefault();

                if ($('#upexcelinput').get(0).files.length === 0) {
                    alert('Please Upload file before Submitting')
                    return false
                }

                var uploadexcel = $('#uploadexcel')[0];

                var exceldata = new FormData(uploadexcel);
                
                $("#uploadexcelbtn").prop("disabled", true);
                $('#uploadModal').modal('hide');
                $('#uploadBtn').hide();
                $('.loader').show();

                $.ajax({
                    type: "Post",
                    url: "../Hrdocs/upload_excel_1.jsp",
                    data: exceldata,
                    processData: false,
                    contentType: false,
                    cache: false,
                    success: function(data) {
                        $("#upexcelinput").val(null);
                        let msg= data.trim();
		                if(msg.indexOf("Success") != -1) {
                            $('.loader').hide();
                            $('#uploadBtn').show();
                            alert('File has been uploaded successfully.');
                            location.reload();
                            console.log("SUCCESS : ", data);
                        }
                        else{
                            $("#uploadexcelbtn").prop("disabled", false);
                            alert(msg);
                            $('.loader').hide();
                            $('#uploadBtn').show();
                        }
                    },
                    error: function(e) {
                        $("#upexcelinput").val(null);                        
                        console.log("ERROR : ", e);
                        $("#uploadexcelbtn").prop("disabled", false);
                        $('.loader').hide();
                        $('#uploadBtn').show();
                    }
                });

            });
            
        });
        function openDelete(actid) {
            if (confirm('Are you sure you want to delete?')) {
                openDelete1(actid);
            } else {
                // alert('Why did you press cancel? You should have confirmed');
            }
        }
        function openDelete1(actid) {
            let tempData = {
                actid: actid,
                action: 'DELETE'
            }
            $('#act'+actid+ ' .actions .delete').hide();
            $('#act'+actid+ ' .actions').append(`<div class='loader1 mr-3'>
                <div class="spinner-border"></div>
            </div>`);
            $.ajax({
                type: "POST",
                url: "active_contractor_action.jsp",
                data: tempData,
                success: function(data) {
                    if(msg.indexOf("Success") != -1) {
                        $('#act'+actid).remove();
                        alert('Successfully deleted.');
                    } else{
                        $('#act'+actid+ ' .actions .loader1').remove();
                        $('#act'+actid+ ' .actions .delete').show();
                        alert('An error occurred while deleting. Please try again.');
                    }
                },
                error: function(e) {
                    console.log("ERROR : ", e);
                    $('#act'+actid+ ' .actions .loader1').remove();
                    $('#act'+actid+ ' .actions .delete').show();
                    alert('An error occurred while deleting. Please try again.');
                }
            });
        }
        function openUpdate(actid){
            $('#active_formbtn').text('Update');
            $('#active_form').trigger("reset");
            $('#actid').val(actid);
            activeform = {
                actid: actid,
                action: 'GET'
            }
            $.ajax({
                type: "Get",
                url: "active_contractor_action.jsp",
                data: activeform,
                success: function(data) {
                    if(data.trim().length >= 1){
                        loadData(JSON.parse(data.trim()));
                    }
                    $('.modal-title').text('Update');
                    $('#action').val('UPDATE');
                    $('#contractorModal').modal('show');
                    $("#active_formbtn").prop("disabled", false);
                },
                error: function(e) {
                    console.log("ERROR : ", e);
                    $("#active_formbtn").prop("disabled", false);
                }
            });
            // $('.modal-title').text('Update');
            // $('#contractorModal').modal('show');
        }
        function openAdd(){
            $('#active_formbtn').text('Save');
            $('#active_form').trigger("reset");
            $('#action').val('ADD');
            $('.modal-title').text('Add');
            $('#contractorModal').modal('show');
        }
        function loadData(data){
            $('#candid').val(data.candid);
            $('#compid').val(data.compid);
            $('#reqid').val(data.reqid);
            $('#positionid').val(data.positionid);
            $('#payrollname').val(data.payrollname);
            $('#client').val(data.client);
            $('#phone1').val(data.phone1);
            $('#phone2').val(data.phone2);
            $('#email').val(data.email);
            $('#taxterm').val(data.taxterm);
            $('#jobtitle').val(data.jobtitle);
            $('#jobid').val(data.reqid);
            $('#hiredate').val(data.hiredate);
            $('#enddate').val(data.enddate);
            $('#estenddate').val(data.estenddate);
            $('#status').val(data.status);
            $('#billrate').val(data.billrate);
            $('#payrate').val(data.payrate);
            $('#accmanager').val(data.accmanager);
            $('#recr').val(data.recr);
            $('#placementtype').val(data.placementtype);
			$('#workorder').val(data.workorder);

        }
        function Export_Excel(){
            window.open('active_contractor_excel.jsp?exportToExcel=YES','','width=200,height=200');
        }
        function updateCont(){
            if($("#enddate").val()  == '' && $('#status').val() == 0){
                alert('Please enter Actual End date');
                return false;
            }
            // var active_form = $('#active_form')[0];

            // var activedata = new FormData(active_form);
            var activedata = {
                action : $('#action').val(),
                candid : $('#candid').val(),
                compid : $('#compid').val(),
                jobid : $('#jobid').val(),
                positionid : $('#positionid').val(),
                payrollname : $('#payrollname').val(),
                client : $('#client').val(),
                phone1 : $('#phone1').val(),
                phone2 : $('#phone2').val(),
                email : $('#email').val(),
                taxterm : $('#taxterm').val(),
                //active : $('#active').val(),
                jobtitle : $('#jobtitle').val(),
                reqid : $('#reqid').val(),
                hiredate : $('#hiredate').val(),
                enddate : $('#enddate').val(),
                estenddate : $('#estenddate').val(),
                status : $('#status').val(),
                billrate : $('#billrate').val(),
                payrate : $('#payrate').val(),
                accmanager : $('#accmanager').val(),
                recr : $('#recr').val(),
                placementtype : $('#placementtype').val(),
				workorder : $('#workorder').val()
            }
            if(activedata.action == 'UPDATE'){
                activedata.actid = $('#actid').val();
            }
            
            //$("#active_formbtn").prop("disabled", true);

            $.ajax({
                type: "Post",
                url: "active_contractor_action.jsp",
                data: activedata,
                success: function(data) {
                    if (data.trim().indexOf("Success") != -1) {
                        $('.modal-title').text('Add');
                        $('#contractorModal').modal('hide');
                        // $("#active_formbtn").prop("disabled", false);
                        location.reload();
                    }
                },
                error: function(e) {
                    console.log("ERROR : ", e);
                    $('#contractorModal').modal('hide');
                    // $("#active_formbtn").prop("disabled", false);
                }
            });
        }
        function downloadExcel1(type, fn, dl) {
			var elt = document.getElementById('Active_Contractors_List');
			var wb = XLSX.utils.table_to_book(elt, { sheet: "Sheet JS" });
			var count = ((Object.keys(wb.Sheets["Sheet JS"]).length - 1) / 21) - 1;
			for (let k = 1; k < count + 1; k++) {
				let delobj = 'V' + k;
				delete wb.Sheets["Sheet JS"][delobj];
			}
			for (let k = 2; k < count + 1; k++) {
				let billupobj = 'P' + k;
                if(wb.Sheets["Sheet JS"][billupobj]){
                    wb.Sheets["Sheet JS"][billupobj].v = "$"+wb.Sheets["Sheet JS"][billupobj].v;
                    let payupobj = 'Q' + k;
                    wb.Sheets["Sheet JS"][payupobj].v = "$"+wb.Sheets["Sheet JS"][payupobj].v;
                    let grossupobj = 'R' + k;
                    wb.Sheets["Sheet JS"][grossupobj].v = wb.Sheets["Sheet JS"][grossupobj].v + '%';
                }
			}
			return dl ?
				XLSX.write(wb, { bookType: type, bookSST: true, type: 'base64' }) :
				XLSX.writeFile(wb, fn || ('Active_Contractors_List.' + (type || 'xlsx')));
		}
    </script>
</head>
<body>
    <div id="mainHead" class="row">
        <div class="col-12 text-center">Active Contractors List
            <a href='javascript:void(0)' target='AccuickHome' id='accuickHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <a href='../Home1.jsp' target='AccuickHome' id='noHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <button type="button" id='dropBtn' class="btn btn-sm text-white border-white dropdown-toggle float-right py-0" data-toggle="dropdown">Open Tabs</button>
            <div id="linksDrop" class="dropdown-menu"></div>
        </div>
    </div>



<div class="d-flex justify-content-between py-2 px-4">
    <div class='small'>
        <span class='text-secondary pr-1'>Total Count: </span>
        <span id='totcount' class="pr-1"></span>
    </div>

    <div class="d-flex justify-content-end">
        <div>
            <button type='button' class='btn btn-outline-secondary btn-sm py-0 fs-12 mr-3' onclick='openAdd()'>Add</button>
        </div>
		<form name='form1'>
        <div class="form-inline mr-5">
            <label class='text-secondary' for="statusActive">Status:</label>
            <select class="form-control form-control-sm mx-2" id="statusActive" name="statusActive" onchange="form1.submit()">
				<option value="" > ALL </option>
                <option value="1" selected>Active</option>
                <option value="0">In-Active</option>
            </select>
        </div>
		</form>
        <div>
            <button type="button" id='uploadBtn' class='btn btn-outline-secondary btn-sm py-0 fs-12 mr-3' data-toggle="modal" data-target="#uploadModal">
                Upload
            </button>
        </div>
        
        <div class='loader mr-4' style='display:none;'>
            <div class="spinner-border text-info"></div>
        </div>
        <a class='downloadExcel mr-2' onclick='downloadExcel1()'>
            <img src='../images/xls.jpg' title='Export to Excel' border=0 width=18px height=18px>
        </a>
    </div>
</div>
<%-- <center><h3>Active Contractors List</h3></center> --%>

<div class='pt-2 px-4 w-25'>
    <div class="filter form-group" style="margin-bottom:5px;">
        <div class="input-group">
            <div class="input-group-prepend">
            <span class="input-group-text"><img src="../bs4/fontawesome/svgs/solid/filter.svg" class="filtersvg"></span>
            </div>
            <input type="text" name="search" class="form-control form-control-sm" placeholder="Filter the list" id="filter">
        </div>
    </div>
</div>
<table id="Active_Contractors_List" class="tablesorter" border="0" cellpadding="5" cellspacing="0" >
    <thead>
        <tr height=30><th></th><th nowrap>Position ID</th><th nowrap>Payroll Name</th><th nowrap>Accuick Client ID</th><th nowrap>Client</th><th nowrap>Personal Mobile</th><th nowrap>Home Phone</th><th nowrap>Personal Email</th><th nowrap>Tax Term</th><th nowrap>JobTitle</th><th nowrap>Client JobID</th><th nowrap>WorkOrder</th><th nowrap>Hire Date</th><th nowrap>Actual End Date</th><!--<th nowrap>Estimated End Date</th>--><th nowrap>Tentative EndDate</th><th nowrap>Status</th><th nowrap>Bill Rate</th><th nowrap>Pay Rate</th><th nowrap>Gross</th><th nowrap>Account Manager</th><th nowrap>Recruiter</th><th nowrap>Portfolio Manager</th><th nowrap>Portfolio Pay Out</th><th nowrap>Placement Type</th><th>Actions</th></tr>
    </thead>
    <tbody>

<%


rs = ptst.executeQuery();
int count=1;
String body="",gross="", workorder="", portfilio_manager="", portfilio_payout="", placement_type="" , gross1="0.0", billrate1="", payrate1="", tentative_enddate="";
while(rs.next()){
	//System.out.println("Positionid --> "+ rs.getString(2));
	//System.out.println("Positionid --> "+ rs.getString(2));
	//System.out.println("name --> "+ rs.getString(4));
	//System.out.println("client --> "+ rs.getString(6));
	portfilio_manager=""; portfilio_payout=""; placement_type=""; gross1="0.0"; tentative_enddate=""; billrate1=""; payrate1="";
//System.out.println("select portfolio_manager, portfolio_payout, placement_type, gross , billrate,payrate , tentative_enddate from active_contractor_revgm where positionid='"+rs.getString(2)+"' and name='"+rs.getString(4)+"' and clientid="+rs.getString(6)+"  order by we_date desc");
   // ptst3 =conn.prepareStatement("select portfolio_manager, portfolio_payout, placement_type, gross , billrate,payrate , tentative_enddate from active_contractor_revgm where positionid='"+rs.getString(2)+"' and name='"+rs.getString(4)+"' and clientid="+rs.getString(6)+"  order by we_date desc");
		ptst3.setString(1,rs.getString(2));
		ptst3.setString(2,rs.getString(4));
		ptst3.setString(3,rs.getString(6));
		rs1 = ptst3.executeQuery();
		if(rs1.next()){ portfilio_manager= rs1.getString(1); portfilio_payout =rs1.getString(2); placement_type =rs1.getString(3); gross1 =getRound(rs1.getString(4)); billrate1 =getRound(rs1.getString(5)); payrate1 =getRound(rs1.getString(6)); tentative_enddate = rs1.getString(7);
		}
	

	//gross = getGross(rs.getString(21),rs.getString(22),rs.getString(6),rs.getString(10));
	//gross =  rs.getString(23);
	if(gross1.startsWith("-"))  gross1="<font color=red>"+gross1+"</font>";
	out.println("<tr height=25 id='act"+rs.getString(1)+"'>");
	out.println("<td>"+ count++ +"</td><td>"+rs.getString(2)+"</td>");
	if(!rs.getString(3).equals("0"))
	out.println("<td nowrap><a href='https://www4.accuick.com/Accuick3/Candidate/Candidate.jsp?Cid="+rs.getString(3)+"&Userid="+Userid+"&Username="+Username+"&jobid="+rs.getString("jobid")+"' target='"+rs.getString(3)+"'>"+rs.getString(4)+"</a></td>");
	else out.println("<td>"+rs.getString(4)+"</td>");

	out.println("<td nowrap align=center>"+rs.getString(6)+"</td>");
	out.println("<td nowrap align=left>"+rs.getString(5)+"</td>");
	out.println("<td nowrap>"+getPhone (rs.getString(7))+"</td>"); // personal mobile
	out.println("<td nowrap>"+getPhone(rs.getString(8))+"</td>"); // home phone
	out.println("<td nowrap>"+rs.getString(9)+"</td>"); // personal email
	out.println("<td nowrap>"+rs.getString(10)+"</td>");  // taxterm
    out.println("<td nowrap>"+rs.getString(13)+"</td>");  // job title
	out.println("<td nowrap>"+rs.getString(11)+"</td>");  // reqno
	out.println("<td nowrap>"+rs.getString(24)+"</td>");  // workorder
	out.println("<td nowrap>"+getDate(rs.getString(14))+"</td>");  // hiredate
	out.println("<td nowrap>"+ getDate(rs.getString(15))+"</td>");  // enddate
	//out.println("<td nowrap>"+ getDate(rs.getString(16))+"</td>");  // est enddate
	out.println("<td nowrap>"+ getDate(tentative_enddate)+"</td>");  // tentative enddate
	out.println("<td nowrap>"+ getActive(rs.getString(17))+"</td>");  // status
	//out.println("<td nowrap>$"+rs.getString(21)+"</td>");  // billrate
	//out.println("<td nowrap>$"+rs.getString(22)+"</td>");  // payrate

	out.println("<td nowrap>$"+billrate1+"</td>");  // billrate from rebgm
	out.println("<td nowrap>$"+payrate1+"</td>");  // payrate frrom rev gm

	out.println("<td nowrap>"+ gross1+"</td>");  // grossmargin from revgm
	out.println("<td nowrap>"+rs.getString(18)+"</td>");  // accmngr
	out.println("<td nowrap>"+rs.getString(19)+"</td>");  // recr
	//out.println("<td nowrap>"+rs.getString(20)+"</td>");  // type
	

	out.println("<td nowrap>"+portfilio_manager+"</td>");  // portfilio_manager
	out.println("<td nowrap>"+portfilio_payout+"</td>");  // portfilio_payout
	out.println("<td nowrap>"+placement_type+"</td>");  // placement_type


	out.println("<td class='actions'><img class='mr-3 update' onclick='openUpdate("+rs.getString(1)+")' src='../bs4/fontawesome/svgs/solid/pen_col.svg'><img class='delete' src='../bs4/fontawesome/svgs/regular/trash-alt_col.svg' onclick='openDelete("+rs.getString(1)+")'></td>");
	// out.println("<td><button type='button' class='btn btn-outline-secondary btn-sm py-0 update' onclick='openUpdate("+rs.getString(1)+")'>Edit</button></td>");
	out.println("</tr>");
	body += "<tr><td>"+rs.getString(2)+"</td><td>"+rs.getString(4)+"</td><td>"+rs.getString(5)+"</td><td>"+rs.getString(7)+"</td><td>"+rs.getString(8)+"</td><td>"+rs.getString(9)+"</td><td>"+rs.getString(10)+"</td><td>"+rs.getString(13)+"</td><td>"+rs.getString(11)+"</td><td>"+rs.getString(24)+"</td><td>"+getDate(rs.getString(14))+"</td><td>"+getDate(rs.getString(15))+"</td><td>"+getDate(rs.getString(16))+"</td><td>"+getActive(rs.getString(17))+"</td><td>$"+rs.getString(21)+"</td><td>$"+rs.getString(22)+"</td><td>"+rs.getString(18)+"</td><td>"+rs.getString(19)+"</td><td>"+rs.getString(20)+"</td></tr>";
}
%>
	</tbody>
	</table>
<%
	String excel = "<table width=100% cellspacing=0 cellpadding=0  align=center  border=1 valign=top  ><thead>        <tr height=30><th nowrap>Position ID</th><th nowrap>Payroll Name</th><th nowrap>Client</th><th nowrap>Personal Mobile</th><th nowrap>Home Phone</th><th nowrap>Personal Email</th><th nowrap>Tax Term</th><th nowrap>JobTitle</th><th nowrap>Client JobID</th><th nowrap>Workorder</th><th nowrap>Hire Date</th><th nowrap>Actual End Date</th><th nowrap>Estimated End Date</th><th nowrap>Status</th><th nowrap>Bill Rate</th><th nowrap>Pay Rate</th><th nowrap>Gross Margin</th><th nowrap>Account Manager</th><th nowrap>Recruiter</th><th nowrap>Placement Type</th></tr>    </thead>    <tbody><tbody>"+body+"</tbody></table>";

	actreport.setBody(excel);
%>
<div class="modal" id="contractorModal">
    <div class="modal-dialog modal-lg mt-4">
        <form name='active_form' id='active_form'>
            <div class="modal-content">
                <div class="modal-header py-1">
                    <h6 class="modal-title">Update</h6>
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                </div>
                <div class="modal-body py-1">
                    <input type='hidden' name='actid' id='actid'>
                    <input type='hidden' name='action' id='action'>
                    <input type='hidden' name='compid' id='compid'>
                    <input type='hidden' name='jobid' id='jobid'>
                    <div class="row mx-0 my-1 px-2">
                        <div class="form-group col-4">
                            <label for="positionid">Position ID:</label>
                            <input type="text" class="form-control form-control-sm" id="positionid" name="positionid">
                        </div>
                        <div class="form-group col-4">
                            <label for="payrollname">Payroll Name:</label>
                            <input type="text" class="form-control form-control-sm" id="payrollname" name="payrollname">
                        </div>
                        <div class="form-group col-4">
                            <label for="client">Client:</label>
                            <input type="text" class="form-control form-control-sm" id="client" name="client">
                            <script>
                                jQuery(function(){
                                    $("#txtCompname").autocomplete("list.jsp");
                                });
                            </script> 
                        </div>
                        <div class="form-group col-4">
                            <label for="phone1">Personal Mobile:</label>
                            <input type="text" class="form-control form-control-sm" id="phone1" name="phone1">
                        </div>
                        <div class="form-group col-4">
                            <label for="phone2">Home Phone:</label>
                            <input type="text" class="form-control form-control-sm" id="phone2" name="phone2">
                        </div>
                        <div class="form-group col-4">
                            <label for="email">Personal Email:</label>
                            <input type="text" class="form-control form-control-sm" id="email" name="email">
                        </div>
                        <div class="form-group col-4">
                            <label for="taxterm">Tax Term:</label>
                            <select type="text" class="form-control form-control-sm" id="taxterm" name="taxterm">
                                <option value="W2">W2</option>
                                <option value="C2C">C2C</option>
                            </select>
                        </div>
						<div class="form-group col-4">
                            <label for="status">Position Status : </label>
                            <select type="text" class="form-control form-control-sm" id="status" name="status">
                                <option value="1">Active</option>
                                <option value="0">InActive</option>
                            </select>
                        </div>
                        <div class="form-group col-4">
                            <label for="jobtitle">Job Title Description:</label>
                            <input type="text" class="form-control form-control-sm" id="jobtitle" name="jobtitle">
                        </div>
                        <div class="form-group col-4">
                            <label for="reqid">Job ID:</label>
                            <input type="text" class="form-control form-control-sm" id="reqid" name="reqid">
                        </div>
						<div class="form-group col-4">
                            <label for="reqid">Workorder:</label>
                            <input type="text" class="form-control form-control-sm" id="workorder" name="reqid">
                        </div>
                        <div class="form-group col-4">
                            <label for="hiredate">Hire Date/Rehire Date:</label>
                            <input type="date" class="form-control form-control-sm" id="hiredate" name="hiredate">
                        </div>
                        <div class="form-group col-4">
                            <label for="enddate">Actual End date:</label>
                            <input type="date" class="form-control form-control-sm" id="enddate" name="enddate">
                        </div>
                        <div class="form-group col-4">
                            <label for="estenddate">Estimated End date:</label>
                            <input type="date" class="form-control form-control-sm" id="estenddate" name="estenddate">
                        </div>
                        <%-- <div class="form-group col-4">
                            <label for="status">Position Status:</label>
                            <input type="text" class="form-control form-control-sm" id="status" name="status">
                        </div> --%>
                        <div class="form-group col-4">
                            <label for="billrate">Bill Rate:</label>
                            <div class="input-group mb-0">
                                <div class="input-group-prepend">
                                <span class="input-group-text py-0">$</span>
                                </div>
                                <input type="text" class="form-control form-control-sm" id="billrate" name="billrate">
                            </div>
                        </div>
                        <div class="form-group col-4">
                            <label for="payrate">Pay Rate:</label>
                            <div class="input-group mb-0">
                                <div class="input-group-prepend">
                                <span class="input-group-text py-0">$</span>
                                </div>
                                <input type="text" class="form-control form-control-sm" id="payrate" name="payrate">
                            </div>
                        </div>
                        <div class="form-group col-4">
                            <label for="accmanager">Account Manager:</label>
                            <input type="text" class="form-control form-control-sm" id="accmanager" name="accmanager">
                        </div>
                        <div class="form-group col-4">
                            <label for="recr">Recruiter:</label>
                            <input type="text" class="form-control form-control-sm" id="recr" name="recr">
                        </div>
                        <div class="form-group col-4">
                            <label for="placementtype">Placement type:</label>
                            <select type="text" class="form-control form-control-sm" id="placementtype" name="placementtype">
                                <option value="Pass Through">Pass Through</option>
                                <option value="Recruited">Recruited</option>
                            </select>
                        </div>
                        <div class="form-group col-4">
                            <label for="candid">Candidate ID:</label>
                            <input type="text" class="form-control form-control-sm" id="candid" name="candid">
                        </div>
                    </div>
                </div>
                <div class="modal-footer py-2">
                    <button type="button" class="btn btn-outline-primary btn-sm py-0 my-0 mx-2" onclick='updateCont()' id='active_formbtn'>Save</button>
                    <button type="button" class="btn btn-outline-danger btn-sm py-0 my-0 mx-2" data-dismiss="modal">Close</button>
                </div>

            </div>
        </form>
    </div>
</div>
<div class="modal" id="uploadModal">
    <div class="modal-dialog">
        <form  name='uploadexcel' id='uploadexcel' method="POST" action='upload_excel_1.jsp' enctype="multipart/form-data">
            <div class="modal-content">
                <div class="modal-header py-1">
                    <h6 class="modal-title">Upload Data</h6>
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                </div>
                <div class="modal-body py-1">                    
                    <div class="d-flex justify-content-center pt-4 pb-2">
                        <div class="">
                            <div class='d-flex justify-content-center pb-4'>
                                <input type="file" class="" id="upexcelinput" name='upexcelinput' value='Browse' accept=".xlsx" required>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer py-2">
                     <button type='button' id='uploadexcelbtn' name='uploadexcelbtn' class="btn btn-sm btn-light">Upload</button>
                    <button type="button" class="btn btn-outline-danger btn-sm py-0 my-0 mx-2" data-dismiss="modal">Close</button>
                </div>
            </div>
        </form>
    </div>
</div>
	</body>
</html>
<script language='JavaScript'>
document.getElementById("totcount").innerHTML = "<%= (count-1) %>";
</script>
<%!
public String getDate(String date){
	String value=date;
	SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
	SimpleDateFormat sdf1 = new SimpleDateFormat("MM-dd-yyyy");
		
		if(value.indexOf("1900") != -1) value="";
		if(!value.equals("")){
			try{
			value = sdf1.format(sdf.parse(value));
			}catch(Exception e){System.out.println(e); }
		}

	return value;
}

public String getActive(String val){
	String value="";
				if(val != null && val.equals("1")) value="Active"; else value="InActive";
	return value;
}



%>