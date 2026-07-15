<%@ page import="java.util.*,java.io.*,java.sql.*,java.util.Date,java.text.*"  %>
<jsp:useBean id="actreport" scope="session" class="Accuick.ActivityReportClass" />
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../phone_format.jsp" %> 
<%@ include file="vmsfee.jsp" %> 
<%

    String Userid = (String)session.getAttribute("Userid");
    String Username = (String)session.getAttribute("Username");
	String fromDate = request.getParameter("fromDate");
	String toDate = request.getParameter("toDate");

    if(Username == null || Username.equals("null")) response.sendRedirect("../Login.htm");

    //String status = request.getParameter("statusActive");
SimpleDateFormat date = new SimpleDateFormat("MM-dd-yyyy");

Calendar cal = Calendar.getInstance();
cal.add(Calendar.DATE, -30);

if(fromDate == null) { fromDate= date.format(cal.getTime()); toDate = date.format(new Date()); }

    String query=" where we_date >= CONVERT(DATETIME, '"+fromDate+"') AND we_date  <= CONVERT(DATETIME, '"+toDate+"')" ;
   // if(status == null) query = " where status = 1 ";

   // if(status != null && status.equals("1")) query = " where status = 1";
   // if(status != null && status.equals("0")) query = "where  status = 0";


    Accuick.DataBase db = Accuick.DataBase.getInstance();
    Connection conn = null;
    conn = db.getConnection();
    System.out.println("select * from active_contractor_revgm "+query+"  order by we_date");
    PreparedStatement ptst = conn.prepareStatement("select * from active_contractor_revgm "+query+"  order by we_date");

    // PreparedStatement ptst = conn.prepareStatement("select * from active_contractor_latest_1 where positionid='J5F005667' ");
    ResultSet rs =null, rs2=null;

    actreport.setBody("");

    PreparedStatement ptst2 =conn.prepareStatement("select compname,id from company where deleteflag=0");
    rs2 =ptst2.executeQuery();

		
%>
<?xml version="1.0" encoding="UTF-8" ?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Active Contractor RevGM</title>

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
        .bg-secondary td{
            color: white !important;
        }
        .bg-secondary td a{
            color: #ffc107 !important;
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
        }.ui-datepicker-trigger img {
            width: 20px;
            height: 20px;
        }
        .ui-datepicker-trigger.btn {
            box-shadow: none !important;
            position: relative;
            left: -39px;
            top: -5px;
        }
        #fromDate, #toDate{
            min-width: 95%;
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
        function dateChange(param) {
            if( param == 'fromDate'){
                let todayDate = new Date();
                let dd = String(todayDate.getDate()).padStart(2, '0');
                let mm = String(todayDate.getMonth() + 1).padStart(2, '0');
                let yyyy = todayDate.getFullYear();
                let today = mm + '-' + dd + '-' + yyyy;
            }
            if( param == 'toDate'){
                let monthAgoDate = new Date();
                monthAgoDate.setMonth(monthAgoDate.getMonth() - 1);
                let dd1 = String(monthAgoDate.getDate()).padStart(2, '0');
                let mm1 = String(monthAgoDate.getMonth() + 1).padStart(2, '0');
                let yyyy1 = monthAgoDate.getFullYear();
                let monthAgo = mm1 + '-' + dd1 + '-' + yyyy1;
            }
        }
        function search() {
            if($('#fromDate').val() == ''){
                $('#errorMsg').html('Please select From Date')
                $('.errorToast').toast({delay: 3000});
                $('.errorToast').toast('show');
                $('#fromDate').parent().find('input').focus();
                return false
            }
            else if($('#toDate').val() == ''){
                $('#errorMsg').html('Please select To Date')
                $('.errorToast').toast({delay: 3000});
                $('.errorToast').toast('show');
                $('#toDate').parent().find('input').focus();
                return false
            }
            const date1 = new Date($('#fromDate').val());
            const date2 = new Date($('#toDate').val());
            const diffTime = Math.abs(date2 - date1);
            const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24)); 
            if(diffDays > 32){
                alert('Selected date range exceeds 32 days.');
                return
            } else{
                window.location.href = 'active_contractor_revgm.jsp?fromDate=' + $('#fromDate').val() + '&toDate=' + $('#toDate').val();
            }
        }
        $(document).ready(function(){
            let todayDate = new Date();
            let monthAgoDate = new Date();
            monthAgoDate.setMonth(monthAgoDate.getMonth() - 1);
            let dd = String(todayDate.getDate()).padStart(2, '0');
            let mm = String(todayDate.getMonth() + 1).padStart(2, '0');
            let yyyy = todayDate.getFullYear();
            let dd1 = String(monthAgoDate.getDate()).padStart(2, '0');
            let mm1 = String(monthAgoDate.getMonth() + 1).padStart(2, '0');
            let yyyy1 = monthAgoDate.getFullYear();
            let today = mm + '-' + dd + '-' + yyyy;
            let monthAgo = mm1 + '-' + dd1 + '-' + yyyy1;
            if('<%=fromDate%>' != null && '<%=fromDate%>' != 'null'){
                $("#fromDate").val('<%=fromDate%>');
            } else{
                $( "#fromDate" ).val(monthAgo);
            }
            if('<%=toDate%>' != null && '<%=toDate%>' != 'null'){
                $("#toDate").val('<%=toDate%>');
            } else{
                $( "#toDate" ).val(today);
            }
            $( "#fromDate" ).datepicker({
                changeMonth: true,
                changeYear: true,
                dateFormat: 'mm-dd-yy',
                showAnim: 'slideDown',
                yearRange: '-10:+0',
                maxDate: new Date(),
                showOn: "both",
                buttonImage: "../bs4/fontawesome/svgs/regular/calendar-alt.svg",
                onSelect: function () {
                    console.log('date changed');
                    // dateChange('fromDate')
                },
                onChangeMonthYear:function(y, m, i){                                
                    var d = i.selectedDay;
                    $(this).datepicker('setDate', new Date(y, m-1, d));
                }
            });
            $( "#toDate" ).datepicker({
                changeMonth: true,
                changeYear: true,
                dateFormat: 'mm-dd-yy',
                showAnim: 'slideDown',
                yearRange: '-10:+0',
                maxDate: new Date(),
                showOn: "both",
                buttonImage: "../bs4/fontawesome/svgs/regular/calendar-alt.svg",
                onSelect: function () {
                    console.log('date changed');
                    // dateChange('toDate')
                },
                onChangeMonthYear:function(y, m, i){                                
                    var d = i.selectedDay;
                    $(this).datepicker('setDate', new Date(y, m-1, d));
                }
            });
            $('.ui-datepicker-trigger').addClass('btn');
            let searchParams = new URLSearchParams(window.location.search);
            if(searchParams.has('statusActive')){
                $('#statusActive').val(searchParams.get('statusActive'));
            }
            $('#Active_Contractors_List tr').on('click', function(){
                $('#Active_Contractors_List tr td .btn').removeClass('btn-outline-warning');
                $('#Active_Contractors_List tr td .btn').addClass('btn-outline-secondary');
                $('#Active_Contractors_List tr').removeClass('bg-secondary');
                $(this).addClass('bg-secondary');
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
                    url: "../Hrdocs/upload_excel_revgm.jsp",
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
        function getData(params) {
            if($('#fromDate').val() == ''){
                $('#errorMsg').html('Please select From Date')
                $('.errorToast').toast({delay: 3000});
                $('.errorToast').toast('show');
                $('#fromDate').parent().find('input').focus();
                return false
            }
            else if($('#toDate').val() == ''){
                $('#errorMsg').html('Please select To Date')
                $('.errorToast').toast({delay: 3000});
                $('.errorToast').toast('show');
                $('#toDate').parent().find('input').focus();
                return false
            }
            // window.location.href = 'call_activity_report_india.jsp?a';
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
                url: "active_contractor_revgm_action.jsp",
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
           
            $('#clientid').val(data.clientid);
            $('#positionid').val(data.positionid);
            $('#payrollname').val(data.payrollname);
            $('#client').val(data.client);
            $('#start_date').val(data.start_date);
            $('#term_date').val(data.term_date);
            $('#rate_date').val(data.rate_date);
            $('#accmanager').val(data.accmanager);
            $('#recr').val(data.recr);
            $('#port_manager').val(data.port_manager);
            $('#port_payout').val(data.port_payout);
            $('#placement_type').val(data.placement_type);
            $('#billrate').val(data.billrate);
			$('#payrate').val(data.payrate);
            $('#status').val(data.status);
            $('#billrate1').val(data.billrate1);
            $('#payrate1').val(data.payrate1);
			$('#billrate2').val(data.billrate2);
            $('#payrate2').val(data.payrate2);
            $('#gross').val(data.gross);
            $('#hours').val(data.hours);
            $('#we_date').val(data.we_date);
			$('#sick_hours').val(data.sick_hours);
			$('#tentative_enddate').val(data.tentative_enddate);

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
                clientid : $('#clientid').val(),
                positionid : $('#positionid').val(),
                payrollname : $('#payrollname').val(),
                client : $('#client').val(),
                start_date : $('#start_date').val(),
                term_date : $('#term_date').val(),
                rate_date : $('#rate_date').val(),
                status : $('#status').val(),
                billrate : $('#billrate').val(),
                payrate : $('#payrate').val(),
				billrate1 : $('#billrate1').val(),
                payrate1 : $('#payrate1').val(),
				billrate2 : $('#billrate2').val(),
                payrate2 : $('#payrate2').val(),
                accmanager : $('#accmanager').val(),
                recr : $('#recr').val(),
                placement_type : $('#placement_type').val(),
				port_manager : $('#port_manager').val(),
				port_payout : $('#port_payout').val(),
				gross : $('#gross').val(),
				hours : $('#hours').val(),
				we_date : $('#we_date').val(),
				sick_hours : $('#sick_hours').val(),
				tentative_enddate : $('#tentative_enddate').val()
            }
            if(activedata.action == 'UPDATE'){
                activedata.actid = $('#actid').val();
            }
            
            //$("#active_formbtn").prop("disabled", true);

            $.ajax({
                type: "Post",
                url: "active_contractor_revgm_action.jsp",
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
			// for (let k = 1; k < count + 1; k++) {
			// 	let delobj = 'V' + k;
			// 	delete wb.Sheets["Sheet JS"][delobj];
			// }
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
        <div class="col-12 text-center">Active Contractors RevGM List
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

<%-- <div class='pt-2 px-4 w-25'> --%>

<div class="row mx-auto mt-2 mb-3">
    <div class="col-2 pr-0">
        <div class="filter form-group" style="margin-bottom:5px;">
            <label for="search" class="m-0">&nbsp;</label>
            <div class="input-group">
                <div class="input-group-prepend">
                <span class="input-group-text"><img src="../bs4/fontawesome/svgs/solid/filter.svg" class="filtersvg"></span>
                </div>
                <input type="text" name="search" class="form-control form-control-sm" placeholder="Filter the list" id="filter">
            </div>
        </div>
    </div>
    <div class="col-2 pr-0">
    </div>
    <div class="col-2 pr-0">
        <div class="form-group">
            <label for="fromDate" class="m-0">From:</label>
            <div class='d-flex'>
                <input type="text" id="fromDate" name="fromDate" placeholder="mm-dd-yyyy" class="form-control form-control-sm date"  >
            </div>
        </div>
    </div>
    <div class="col-2 pr-0">
        <div class="form-group">
            <label for="toDate" class="my-0 ml-1">To:</label>
            <div class=' d-flex'>
                <input type="text" id="toDate" name="toDate" placeholder="mm-dd-yyyy" class="form-control form-control-sm date"  >
            </div>
        </div>
    </div>
    <div class="col-2 pr-0">
        <div class="form-group">
            <label for="toDate" class="my-0 ml-1 w-100 pt-1">&nbsp;</label>
            <button type="button" class="btn btn-info btn-sm" onclick='search()'>Search</button>
        </div>
    </div>
    
</div>
<table id="Active_Contractors_List" class="tablesorter" border="0" cellpadding="5" cellspacing="0" >
    <thead>
        <tr height=30><th></th><th nowrap>Position ID</th><th nowrap>Payroll Name</th><th nowrap>Start Date</th><th nowrap>Term Date</th><th nowrap>Rate Change Date</th><th nowrap>Accuick Client ID</th><th nowrap>Client Name</th><th nowrap>Account Manager</th><th nowrap>Recruiter</th><th nowrap>Portfolio Manager</th><th nowrap>Portfolio Pay Out</th><th nowrap>Placement Type</th><th nowrap>Bill Rate</th><th nowrap>Pay Rate</th><th nowrap>Status</th><th nowrap>Corrected Bill Rate (Formula)</th><th nowrap>Adjusted Pay Rate (Formula)</th><th nowrap>Corrected Bill Rate</th><th nowrap>Adjusted Pay Rate</th><th nowrap>Gross Margin</th><th nowrap>Hours</th><th nowrap>WE Date</th><th nowrap>Sick Hours</th><th nowrap>Tentative Enddate</th><th>Actions</th></tr>
    </thead>
    <tbody>

<%

String body="";
rs = ptst.executeQuery();
int count=1;

while(rs.next()){
	out.println("<tr>");
	out.println("<td>"+ count++ +"</td>");
	out.println("<td nowrap align=center>"+rs.getString(2)+"</td>"); // positionid
	out.println("<td nowrap align=left>"+rs.getString(3)+"</td>"); // payroll name
	out.println("<td nowrap>"+getDate (rs.getString(4))+"</td>"); // start date
	out.println("<td nowrap>"+getDate(rs.getString(5))+"</td>"); // term date
	out.println("<td nowrap>"+getDate(rs.getString(6))+"</td>"); // rate date
	out.println("<td nowrap>"+rs.getString(7)+"</td>");  // client ID
    out.println("<td nowrap>"+rs.getString(8)+"</td>");  // client
	out.println("<td nowrap>"+rs.getString(9)+"</td>");  // acc manager
	out.println("<td nowrap>"+rs.getString(10)+"</td>");  // recruiter
	out.println("<td nowrap>"+rs.getString(11)+"</td>");  // portfolio manager
	out.println("<td nowrap>"+ rs.getString(12)+"</td>");  // portfolio payout
	out.println("<td nowrap>"+ rs.getString(13)+"</td>");  // placement type
	out.println("<td nowrap>$"+ rs.getString(14)+"</td>");  // billrate
	out.println("<td nowrap>$"+rs.getString(15)+"</td>");  // payrate
	out.println("<td nowrap>"+rs.getString(16)+"</td>");  // status
	out.println("<td nowrap>"+ rs.getString(17)+"</td>");  // corrected bill rate formula
	out.println("<td nowrap>"+rs.getString(18)+"</td>");  // adjusted payrate formaul
	out.println("<td nowrap>$"+getRound(rs.getString(19))+"</td>");  // corected billrate
	out.println("<td nowrap>$"+getRound(rs.getString(20))+"</td>");  //adjusted payrate
	out.println("<td nowrap>$ "+getRound(rs.getString(21))+"</td>");  //gross
	out.println("<td nowrap>"+rs.getString(22)+"</td>");  //hours
	out.println("<td nowrap>"+getDate(rs.getString(23))+"</td>");  //WeekEnd date
	out.println("<td nowrap>"+rs.getString(24)+"</td>");  // sick hours
	out.println("<td nowrap>"+getDate(rs.getString(26))+"</td>");  // tentative enddate

	out.println("<td><button type='button' class='btn btn-outline-secondary btn-sm py-0 update' onclick='openUpdate("+rs.getString(1)+")'>Update</button></td>");
	out.println("</tr>");
	body += "<tr><td>"+rs.getString(2)+"</td><td>"+rs.getString(3)+"</td><td>"+getDate (rs.getString(4))+"</td><td>"+getDate(rs.getString(5))+"</td><td>"+getDate(rs.getString(6))+"</td><td>"+rs.getString(7)+"</td><td>"+rs.getString(8)+"</td><td>"+rs.getString(9)+"</td><td>"+rs.getString(10)+"</td><td>"+rs.getString(11)+"</td><td>"+rs.getString(12)+"</td><td>"+rs.getString(13)+"</td><td> $ "+rs.getString(14)+"</td><td>$ "+rs.getString(15)+"</td><td>"+rs.getString(16)+"</td><td>"+rs.getString(17)+"</td><td>"+rs.getString(18)+"</td><td>$"+getRound(rs.getString(19))+"</td><td>$"+getRound(rs.getString(20))+"</td><td nowrap>$ "+getRound(rs.getString(21))+"</td><td nowrap>"+rs.getString(22)+"</td><td nowrap>"+getDate(rs.getString(23))+"</td><td nowrap>"+rs.getString(24)+"</td><td nowrap>"+getDate(rs.getString(26))+"</td></tr>";
}
%>
	</tbody>
	</table>
<%
	String excel = "<table width=100% cellspacing=0 cellpadding=0  align=center  border=1 valign=top  ><thead>        <tr height=30><th></th><th nowrap>Position ID</th><th nowrap>Payroll Name</th><th nowrap>Start Date</th><th nowrap>Term Date</th><th nowrap>Rate Date</th><th nowrap>Accuick Client ID</th><th nowrap>Client</th><th nowrap>Account Manager</th><th nowrap>Recruiter</th><th nowrap>Portfolio Manager</th><th nowrap>Portfolio Pay Out</th><th nowrap>Placement Type</th><th nowrap>Bill Rate</th><th nowrap>Pay Rate</th><th nowrap>Status</th><th nowrap>Corrected Bill Rate (Formula)</th><th nowrap>Adjusted Pay Rate (Formula)</th><th nowrap>Corrected Bill Rate</th><th nowrap>Adjusted Pay Rate</th><th nowrap>Gross Margin</th><th nowrap>Hours</th><th nowrap>WE Date</th><th nowrap>Sick Hours</th><th nowrap>Tentative Endddate</th></tr>    </thead>    <tbody><tbody>"+body+"</tbody></table>";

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
                            <label for="phone2">Start Date</label>
                            <input type="text" class="form-control form-control-sm" id="start_date" name="start_date">
                        </div>
                        <div class="form-group col-4">
                            <label for="email">Term Date</label>
                            <input type="text" class="form-control form-control-sm" id="term_date" name="term_date">
                        </div>
                        <div class="form-group col-4">
                            <label for="taxterm">Rate Change Date</label>
                            <input type="text" class="form-control form-control-sm" id="rate_date" name="rate_date">
                        </div>
						<div class="form-group col-4">
                            <label for="phone1">Accuick Client ID:</label>
                            <input type="text" class="form-control form-control-sm" id="clientid" name="clientid">
                        </div>
                        <div class="form-group col-4">
                            <label for="client">Client:</label>
                            <input type="text" class="form-control form-control-sm" id="client" name="client">
                            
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
                            <label for="jobtitle">Portfolio Manager:</label>
                            <input type="text" class="form-control form-control-sm" id="port_manager" name="port_manager">
                        </div>
                        <div class="form-group col-4">
                            <label for="reqid">Portfolio Pay Out</label>
                            <input type="text" class="form-control form-control-sm" id="port_payout" name="port_payout">
                        </div>
						<div class="form-group col-4">
                            <label for="status">Placement Type : </label>
                            <select type="text" class="form-control form-control-sm" id="placement_type" name="placement_type">
                                <option value="Relationship">Relationship</option>
                                <option value="P2R">P2R</option>
								<option value="Portal (FMC)">Portal (FMC)</option>
                            </select>
                        </div>
						<div class="form-group col-4">
                            <label for="recr">Status:</label>
                            <input type="text" class="form-control form-control-sm" id="status" name="status">
                        </div>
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
                            <label for="billrate">Corrected Bill Rate (Formula)	:</label>
                            
                            <input type="text" class="form-control form-control-sm" id="billrate1" name="billrate1">
                        </div>
                        <div class="form-group col-4">
                            <label for="payrate">Adjusted Pay Rate (Formula):</label>
                            
                            <input type="text" class="form-control form-control-sm" id="payrate1" name="payrate1">
                        </div>

						 <div class="form-group col-4">
                            <label for="billrate">Corrected Bill Rate:</label>
                            <div class="input-group mb-0">
                                <div class="input-group-prepend">
                                <span class="input-group-text py-0">$</span>
                                </div>
                                <input type="text" class="form-control form-control-sm" id="billrate2" name="billrate2">
                            </div>
                        </div>
                        <div class="form-group col-4">
                            <label for="payrate">Adjusted Pay Rate:</label>
                            <div class="input-group mb-0">
                                <div class="input-group-prepend">
                                <span class="input-group-text py-0">$</span>
                                </div>
                                <input type="text" class="form-control form-control-sm" id="payrate2" name="payrate2">
                            </div>
                        </div>

						<div class="form-group col-4">
                            <label for="reqid">Gross Margin</label>
                            <input type="text" class="form-control form-control-sm" id="gross" name="gross">
                        </div>

						<div class="form-group col-4">
                            <label for="reqid">Hours</label>
                            <input type="text" class="form-control form-control-sm" id="hours" name="hours">
                        </div>

						<div class="form-group col-4">
                            <label for="reqid">WE Date</label>
                            <input type="text" class="form-control form-control-sm" id="we_date" name="we_date">
                        </div>

						<div class="form-group col-4">
                            <label for="reqid">Sick Hours</label>
                            <input type="text" class="form-control form-control-sm" id="sick_hours" name="sick_hours">
                        </div>
						<div class="form-group col-4">
                            <label for="reqid">Tentative Enddate</label>
                            <input type="text" class="form-control form-control-sm" id="tentative_enddate" name="tentative_enddate">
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