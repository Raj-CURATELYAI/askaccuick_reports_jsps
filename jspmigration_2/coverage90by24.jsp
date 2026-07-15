<%@ page import="java.util.*,java.io.*,java.sql.*,java.util.Date,java.text.*"  %>


<%

    String Userid = (String)session.getAttribute("Userid");
    String Username = (String)session.getAttribute("Username");
	String fromDate = request.getParameter("date");
	String toDate = request.getParameter("date1");
	String director = request.getParameter("director");

    if(Username == null || Username.equals("null")) response.sendRedirect("../Login.htm");

    //String status = request.getParameter("statusActive");
	SimpleDateFormat date = new SimpleDateFormat("MM-dd-yyyy");
    SimpleDateFormat date1 = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

    Calendar cal = Calendar.getInstance();
    cal.add(Calendar.DATE, -30);

    if(fromDate == null) { fromDate= date.format(cal.getTime()); toDate = date.format(new Date()); }




%>
<?xml version="1.0" encoding="UTF-8" ?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Coverage90by24 Report</title>

    <link rel="stylesheet" href="../bs4/css/bootstrap.min.css"> 
    <script src="../bs4/jquery.min.js"></script> 
    <script src="../bs4/js/bootstrap.bundle.min.js"></script>

    <script src="../bs4/plugin/tokenize2.min.js"></script>
    <link rel="stylesheet" href="../bs4/plugin/tokenize2.css">

    <script src="../bs4/jquery-ui/jquery-ui.min.js"></script>
    <link rel="stylesheet" href="../bs4/jquery-ui/jquery-ui.min.css">


    <script type="text/javascript" src="../bs4/jquery.tablesorter.min.js"></script>

    <script type="text/javascript" src="./excel1/shim.min.js"></script>

	<script type="text/javascript" src="./excel1/xlsx.full.min.js"></script>

	<script type="text/javascript" src="./excel1/Blob.js"></script>
	<script type="text/javascript" src="./excel1/FileSaver.js"></script>
	<script src="../bs4/custom/js/goToHome.js?v=344"></script>
  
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
        .spinDiv{
            display: none;
            top: 48%;
            left: 48%;
            position: absolute;
        }
        iframe {
            height: calc(100vh - 133px);
            width: 100%;
            border: 0;
        }
        .iframeDiv{
            display: none;
        }
        .spinner-border{
            width:50px;
            height:50px;
        }
    </style>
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
            // if(diffDays > 32){
            //     alert('Selected date range exceeds 32 days.');
            //     return
            // } else{
            loadspin();
            $('#relationIframe').attr('src', 'coverage90by24_1.jsp?date='+$('#fromDate').val()+'&date1='+$('#toDate').val()+'&director='+$('#director').val());
            // }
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
                yearRange: '-1:+0',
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
                yearRange: '-1:+0',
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
            // $.getJSON('getRecruiters.jsp', function (data) {
            //     var tostring = JSON.stringify(data);
            //     var tojson = JSON.parse(tostring);
                
            //     $("#accmanager").autocomplete({
            //         source: tojson
            //     });
            //     $('#recr').autocomplete({
            //         source: tojson
            //     });
            // });
            
            $('#clientids').tokenize2({
                dataSource: 'getCompanies.jsp',
                placeholder: 'Select Clients'
            });
            
        });
        function loadspin(){
            $('.iframeDiv').hide();
            $('.spinDiv').show();
        }
        function stopspin(){
            $('.spinDiv').hide();
            $('.iframeDiv').show();
        }
        $(document).ready(function(){
            $('iframe').on("load", function() {
                stopspin();
            });
        });

        function Export_Excel(){
            window.open('active_contractor_excel.jsp?exportToExcel=YES','','width=200,height=200');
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
        <div class="col-12 text-center">Coverage90by24 jobs Report
            <a href='javascript:void(0)' target='AccuickHome' id='accuickHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <a href='../Home1.jsp' target='AccuickHome' id='noHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <button type="button" id='dropBtn' class="btn btn-sm text-white border-white dropdown-toggle float-right py-0" data-toggle="dropdown">Open Tabs</button>
            <div id="linksDrop" class="dropdown-menu"></div>
        </div>
    </div>

    <div class="row mx-auto mt-2 mb-3">
        
        <div class="col-2 pr-0">
            <div class="form-group" style="display: none;">
                <label for="clientids" class="my-0 mr-1" >Clients:</label>
                <select name='clientids' id='clientids' multiple class="form-control form-control-sm" size='1'></select>
            </div>
        </div>
		<div class="col-2 pr-0">
            <div class="form-group">
                <label for="director" class="m-0">Director:</label>
                <div class='d-flex'>
                    <select  id="director" name="director" placeholder="select delivery director" class="form-control form-control-sm"  >
					<option value=''>ALL</option>
					<option value='Adityap'>Aditya Pinhgali</option>
					<option value='Madhurao'>Madhusudhan Rao</option>
					<option value='Sboda'>Sham Sunder Boda</option>
					<option value='Shankarm'>Shankar Myadharaveni</option>
					<option value='Someshm'>Somesh Mathur</option>
					<option value='Sourabh'>Sourabh Agrawal</option>	
					
					
					</select>
                </div>
            </div>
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
    <div>
        <div class='spinDiv'>
            <div class="spinner-border text-info"></div>
        </div>
        <div class='iframeDiv'>
            <iframe name='iframe_report1' id='relationIframe'></iframe>
        </div>
    </div>
</body>
</html>

