<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Coverage90by24 Report</title>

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
                window.location.href = 'aimatch_jobs_activity_report.jsp?fromDate=' + $('#fromDate').val() + '&toDate=' + $('#toDate').val();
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
            // if('=fromDate%>' != null && '=fromDate%>' != 'null'){
            //     $("#fromDate").val('=fromDate%>');
            // } else{
                $( "#fromDate" ).val(monthAgo);
            // }
            // if('=toDate%>' != null && '=toDate%>' != 'null'){
            //     $("#toDate").val('=toDate%>');
            // } else{
                $( "#toDate" ).val(today);
            // }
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
				sick_hours : $('#sick_hours').val()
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
        <div class="col-12 text-center">Coverage90by24 jobs Report
            <a href='javascript:void(0)' target='AccuickHome' id='accuickHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <a href='../Home1.jsp' target='AccuickHome' id='noHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <button type="button" id='dropBtn' class="btn btn-sm text-white border-white dropdown-toggle float-right py-0" data-toggle="dropdown">Open Tabs</button>
            <div id="linksDrop" class="dropdown-menu"></div>
        </div>
    </div>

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
</body>
</html>

