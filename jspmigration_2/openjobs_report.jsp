<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<title>Open Jobs Report</title>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="X-UA-Compatible" content="ie=edge">

<link rel="stylesheet" href="../bs4/css/bootstrap.min.css">
<script src="../bs4/jquery.min.js"></script>
<script src="../bs4/js/bootstrap.bundle.min.js"></script>

<link rel="stylesheet" href="../bs4/jquery-ui/jquery-ui.min.css">
<script src="../bs4/jquery-ui/jquery-ui.min.js"></script>

    <script src="../bs4/plugin/tokenize2.min.js"></script>
    <link rel="stylesheet" href="../bs4/plugin/tokenize2.css">
<script type="text/javascript" src="./excel1/shim.min.js"></script>

<script type="text/javascript" src="./excel1/xlsx.full.min.js"></script>

<script type="text/javascript" src="./excel1/Blob.js"></script>
<script type="text/javascript" src="./excel1/FileSaver.js"></script>
<script src="../bs4/custom/js/goToHome.js?v=344"></script>
<%

   
	String company = request.getParameter("company");
	String compid = request.getParameter("compid");
	String action = request.getParameter("action");
	String olderThan = request.getParameter("olderThan");
	String parseType = request.getParameter("parseType");
	String date1 = request.getParameter("date1");
	String date2 = request.getParameter("date2");

	String olderThanTemp = "";
	if(company == null || company.equals("null")) company="";
	if(compid == null || compid.equals("null")) compid="";
	
	String Username = (String)session.getAttribute("Username");
	if(Username == null) response.sendRedirect("../Login.htm");


    DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null,ptst1=null,ptst2=null;
    ResultSet rs = null,rs1=null,rs2=null;
	ArrayList <String> users = new ArrayList<String>();

	String query="";

	if(!compid.equals("") ) query = " and j.id="+compid;
	if(parseType != null && parseType.equals("2")) query += " and j.user10_logical=1";
	if(parseType != null && parseType.equals("3")) query += " and j.user10_logical=0";
	if((date1 != null && !date1.equals("")) && (date2 != null && !date2.equals("")) ) query += " and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date1+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date2+"' "; 

	if(olderThan != null &&  !olderThan.equals("") && !olderThan.equals("custom") ) {
        olderThanTemp =" and  datediff(day, j.dateenter, getDate()) >"+olderThan;
    }

    try{
			con = db.getConnection();
			System.out.println("select reference, req_number,job_title,  j.dateenter, jobaccountManager,jobscounselor , datediff(day, j.dateenter, getDate()) , primaryrec , status, compname from jobs j , company c where c.id=j.id and  status in ( 'Re-Opened' , '1: Open Req' )  and  datediff(day, j.dateenter, getDate()) >"+olderThanTemp+" "+query+" order by  datediff(day, j.dateenter, getDate()) desc ");
			ptst = con.prepareStatement("select reference, req_number,job_title,  j.dateenter, jobaccountManager,jobscounselor , datediff(day, j.dateenter, getDate()) , primaryrec , j.status, compname from jobs j , company c where c.id=j.id  and   j.deleteflag=0 and  j.notworking !=1 and j.status in ( 'Re-Opened' , '1: Open Req' )  "+olderThanTemp+" "+query+" order by  compname,  datediff(day, j.dateenter, getDate()) desc ");

			ptst1 = con.prepareStatement("select mhusers_id, fullname, username from mhusers   order by fullname");
			rs = ptst1.executeQuery();
			while(rs.next()) users.add(rs.getString(1)+","+replaceNull(rs.getString(2)).replaceAll(","," ")+","+rs.getString(3));

			ptst2 = con.prepareStatement("select compname, id from company where deleteflag=0");
			rs2 =ptst2.executeQuery();

			
			

	}catch(Exception e){System.out.println(e); }
%>
<script language='JavaScript'>
    $(document).ready(function(){
        // stopspin();
        // var companyNames = [
        //     <% 
		// 	 rs2 = ptst2.executeQuery();
		// 	 while(rs2.next())
        //     out.println(" { label:\""+rs2.getString(1)+"\",id:\""+rs2.getString(2)+"\"},");%>
        // ];
        // var compflag = true;
        // $("#company").autocomplete({
        //     source: function(request, response) {
        //         var results = $.ui.autocomplete.filter(companyNames, request.term);
        //         response(results.slice(0, 8));
        //     },
        //     select: function( event, ui ) {
        //         $( "#company" ).val( ui.item.label );
        //         $( "#comptemp" ).val( ui.item.label );
        //         $( "#compid" ).val( ui.item.id );                
        //         compflag = false;
        //         return false;
        //     },
        //     change: function(event,ui){
        //         if($( "#comptemp" ).val() != $( "#company" ).val()){
        //             $( "#company" ).val( '' );
        //         }
        //     }
        // });            
        
        if('<%=company%>' != null && '<%=company%>' != 'null' && '<%=company%>' != ''){
            $( "#company" ).val( '<%=company%>' );
            $('#compid').append('<option value="<%=compid%>" selected><%=company%></option>')
        }

		// if('<%=compid%>' != null){
        //     $( "#compid" ).val( '<%=compid%>' );
        // }

        
		if('<%=olderThan%>' != null && '<%=olderThan%>' != 'null' && '<%=olderThan%>' != ''){
            $( "#olderThan" ).val( '<%=olderThan%>' );
			if( '<%=olderThan%>' == 'custom' ){
				$('.datesDivs').show();
				$("#date1").prop('required',true);
				$("#date2").prop('required',true);
				$( "#date1" ).val( '<%=date1%>' );
				$( "#date2" ).val( '<%=date2%>' );
			} else {
				$('.datesDivs').hide();
				$("#date1").prop('required',false);
				$("#date2").prop('required',false);
			}
        }
		$('#olderThan').on('change', function() {
			if( this.value == 'custom' ){
				$('.datesDivs').show();
				$("#date1").prop('required',true);
				$("#date2").prop('required',true);
				let todayDate = new Date();
				let dd = String(todayDate.getDate()).padStart(2, '0');
				let dd1 = String(todayDate.getDate() - 1).padStart(2, '0');
				let mm = String(todayDate.getMonth() + 1).padStart(2, '0');
				let yyyy = todayDate.getFullYear();

				let today = mm + '-' + dd + '-' + yyyy;
				let yesterday = mm + '-' + dd1 + '-' + yyyy;
				$( "#date1" ).val(yesterday);
				$( "#date2" ).val(today);
			} else {
				$('.datesDivs').hide();
				$("#date1").prop('required',false);
				$("#date2").prop('required',false);
				$( "#date1" ).val('');
				$( "#date2" ).val('');
			}
		});
        
			
        var date1 = "<%=date1%>"
        $( "#date1" ).datepicker({
            changeMonth: true,
            changeYear: true,
            dateFormat: 'mm-dd-yy',
            showAnim: 'slideDown',
            yearRange: '-4:+0',
            maxDate: new Date(),
            showOn: "both",
            buttonImage: "../bs4/fontawesome/svgs/regular/calendar-alt.svg",
            onChangeMonthYear:function(y, m, i){                                
                var d = i.selectedDay;
                $(this).datepicker('setDate', new Date(y, m-1, d));
            },
            onSelect: function (selected) {
                var dt = new Date(selected);
                dt.setDate(dt.getDate() - 1);
                $("#date2").datepicker("option", "minDate", dt);
                $('.ui-datepicker-trigger').addClass('btn');
            }
        });
        if(date1){
            $('#date1').datepicker("setDate", new Date(date1.substring(6, 10),Number(date1.substring(0, 2)) - 1,date1.substring(3, 5)) );
        }
        var date2 = "<%=date2%>"
        $( "#date2" ).datepicker({
            changeMonth: true,
            changeYear: true,
            dateFormat: 'mm-dd-yy',
            showAnim: 'slideDown',
            yearRange: '-4:+0',
            maxDate: new Date(),
            showOn: "both",
            buttonImage: "../bs4/fontawesome/svgs/regular/calendar-alt.svg",
            onChangeMonthYear:function(y, m, i){                                
                var d = i.selectedDay;
                $(this).datepicker('setDate', new Date(y, m-1, d));
            },
            onSelect: function (selected) {
                let dt = new Date(selected);
                dt.setDate(dt.getDate() + 1);
                $("#date1").datepicker("option", "maxDate", dt);
                $('.ui-datepicker-trigger').addClass('btn');
            }
        });
        if(date2){
            $('#date2').datepicker("setDate", new Date(date2.substring(6, 10),Number(date2.substring(0, 2)) - 1,date2.substring(3, 5)) );
        }
        $('.ui-datepicker-trigger').addClass('btn');

        
        if('<%=parseType%>' != null && '<%=parseType%>' != 'null' && '<%=parseType%>' != ''){
            $( "#parseType" ).val( '<%=parseType%>' );
        }
        
        $('.tablerow').show();
        $('#myForm').on('submit', function(e){
            e.preventDefault();
            this.submit();
        });
        // $("#chkall").click(function () {
        //     $('.jobidcheck').not(this).prop('checked', this.checked);
        // });
        $("#chkall").change(function() {
            if (this.checked) {
                $(".jobidcheck:visible").each(function() {
                    this.checked=true;
                });
                $('#closeAllJobs, #pipelineAllJobs').prop('disabled', false)
            } else {
                $(".jobidcheck").each(function() {
                    this.checked=false;
                });
                $('#closeAllJobs, #pipelineAllJobs').prop('disabled', true)
            }
        });
        $(".jobidcheck").click(function () {
            if ($(this).is(":checked")) {
                var isAllChecked = 0;

                $(".jobidcheck").each(function() {
                    if (!this.checked)
                        isAllChecked = 1;
                });

                if (isAllChecked == 0) {
                    $("#chkall").prop("checked", true);
                }     
            }
            else {
                $("#chkall").prop("checked", false);
            }
            ($('input[name="jobidcheck"]:checked').length > 0) ? $('#closeAllJobs,#pipelineAllJobs').prop('disabled', false) : $('#closeAllJobs,#pipelineAllJobs').prop('disabled', true);
            
        });
        $("#filter").on("keyup", function () {
            var value = $(this).val().toLowerCase();
            $("#my_table tbody tr").filter(function () {
                $(this).toggle($(this).text().toLowerCase().indexOf(value) > -1)
            });
        });
        $('#compid').tokenize2({            
            tokensMaxItems: 1,
            dataSource: 'json/getCompanies_JSON.jsp'
        });
        $('#compid').on('tokenize:tokens:add', function(e, value, id){
            $('#company').val(id);
        });
        $('#compid').on('tokenize:tokens:remove', function(e, value, id){
            $('#company').val('');
        });
        
		var colCount = $('#my_table thead tr th').length;
		let eleTH =`<tr>`;
		for (let g = 1; g < colCount - 1; g++) {
			eleTH += `<th>`+$('#my_table thead tr th').eq(g).text()+`</th>`;
		}
		eleTH += `</tr>`;
		$('#excelTable thead').append(eleTH);

		for (let k = 0; k < $('#my_table tbody tr').length; k++) {			
			let eleTD =`<tr>`;
			for (let g = 1; g < colCount - 1; g++) {
                eleTD += `<td>`+$('#my_table tbody tr').eq(k).find('td').eq(g).text()+`</td>`;
			}
			eleTD += `</tr>`;
			$('#excelTable tbody').append(eleTD);
		}
		if($('#my_table tbody tr').length){
			$('.downloadExcel').show();
		} else {
			$('.downloadExcel').hide();
		}
    });
    function confirmDelJob(val, val1){
        let tempVal = (val1 == "1") ? "Close" : "Pipeline";
        if (confirm("Are you sure you want to " + tempVal + " the Jobid '"+val+"' ?")) {
            closejob(val, val1);
        } else {
            return false;
        }
    }
    function closejob(val,val1){
        $.ajax({
            type: "Post",
            url: "openjobs_report_close.jsp",
            data: { 
                jobid : val,
                username : '<%=Username%>',
				status : val1
            },
            success: function(data) {
                if (data.trim().indexOf("Success") != -1) {
                    $('#'+val).remove();
                    $('#totjobs').text(Number($('#totjobs').text()) - 1)
                }
            },
            error: function(e) {
                
            }
        });
    }
	function closejobsall(val){
        let checkArr = [];
        $("input:checkbox[name='jobidcheck']:checked").each(function(){
            checkArr.push($(this).val());
        });
        $.ajax({
            type: "Post",
            url: "openjobs_report_close_all.jsp",
            data: { 
                jobids : checkArr.join(),
				status : val,
                username : '<%=Username%>' 
            },
            success: function(data) {
                if (data.trim().indexOf("Success") != -1) {
                    window.location.href =  window.location.href;
                }
            },
            error: function(e) {
                
            }
        });
    }
    function downloadExcel(type, fn, dl) {
			
		let sheetName = $( "#compid option:selected" ).text() + ' ' + $('#olderThan option:selected').text() + ' ' + $('#parseType option:selected').text();

		var elt = document.getElementById('excelTable');
		var wb = XLSX.utils.table_to_book(elt, { sheet: "Sheet JS", raw : true });
		
		return dl ?
			XLSX.write(wb, { bookType: type, bookSST: true, type: 'base64' }) :
			XLSX.writeFile(wb, fn || (sheetName +'.' + (type || 'xlsx')));

    }
</script>
<style>
    .spinDiv{
        top: 48%;
        left: 48%;
        position: absolute;
        display:none;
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
    }
    table .btn {
        padding: 0px 8px;
    }
    body {font-family: Verdana,Arial,Helvetica,sans-serif!important;font-size: 11px;}::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-thumb{border:3px solid rgba(0,0,0,0);background-color:#9DAABF;background-clip:padding-box;border-radius:80px}::-webkit-scrollbar-thumb:hover{background-color:#27303E}*{scrollbar-color: light;scrollbar-width: thin}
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
    .btn:disabled:hover{
        cursor: no-drop
    }
    .table tbody tr:last-child td{
        border-bottom:1px solid #dee2e6;
    }
    .table tbody tr:first-child th{
        border-top:0px;
    }
    /* #date{
        width: 71%;
        float: left;
        min-width: 150px;
    }
	#date1{
        width: 71%;
        float: left;
        min-width: 150px;
    } */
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
    .ui-datepicker{
        z-index: 1000 !important;
    }
    .form-control{
        width: 20%;
        min-width: 130px;
        max-width: 130px;
    }
    .filterimg {
        width: 16px;
        height: 16px;
    }.tokenize>.tokens-container {
        width: 200px;
    }
    .table-sm td:nth-child(5){
        white-space: nowrap;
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
    #myForm{
        position: sticky;
        top: -16px;
        background-color: white;
        z-index: 999;
    }
    #excelDiv{
        position: sticky;
        top: 55px;
        background-color: white;
        z-index: 999;
    }
	.datesDivs{
		display: none;
	}.ui-datepicker-trigger img {
		width: 20px;
		height: 20px;
	}
	.ui-datepicker-trigger.btn {
		box-shadow: none !important;
		position: relative;
        left: 70%;
        top: -32px;
	}
	#myForm .form-control{
		max-width: 175px !important;
		min-width: 175px !important;
        margin-right: 22px;
	}
	.form-inline label {
		display: inline-block !important;
	}
</style>
</head>
<body>
    <div id="mainHead" class="row">
        <div class="col-12 text-center">Open Jobs Report
            <a href='javascript:void(0)' target='AccuickHome' id='accuickHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <a href='../Home1.jsp' target='AccuickHome' id='noHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <button type="button" id='dropBtn' class="btn btn-sm text-white border-white dropdown-toggle float-right py-0" data-toggle="dropdown">Open Tabs</button>
            <div id="linksDrop" class="dropdown-menu"></div>
		</div>
    </div>
    <div class='container-fluid px-5 py-3' style="overflow: auto;height: calc(100vh - 40px);">
	<input type=hidden name='comptemp' id='comptemp' >
    <form id='myForm' name='myForm'>
        <input type=hidden name='company' id='company' >
        <input type=hidden name='action' id='action' value='Search'>

        <div class='d-flex justify-content-between ml-5'>
                   
            <div class='d-flex justify-content-center'>
                <span class='ml-3 pt-2' style="min-width: 70px;">Total Jobs : </span><span class='mr-3 pt-2' id='totjobs'></span>
            </div>            
            <div class='d-flex justify-content-end'>
                <div class="form-group mb-0">
                    <label class='ml-3 mr-1 pt-2'>Company</label> 
                    <select name='compid' id='compid' class='form-control form-control-sm mb-2'  placeholder='Select the  company' multiple size='1' style="overflow: hidden;"></select>
                </div>
                <%-- <input type="text" id="company" name="company" class="form-control form-control-sm"  placeholder='Enter the  company' > --%>
                <div class="form-group mb-0">
                    <label class='ml-3 mr-1 pt-2' style="min-width: 60px;">Older than</label>
                    <select class='form-control form-control-sm' name='olderThan' id='olderThan'>
                        <option value='10' >10 Days</option>
                        <option value='30'>30 Days</option>
                        <option value='60'>60 Days</option>
                        <option value='90' selected>90 Days</option>
                        <option value='custom'>Custom</option>
                    </select>
                </div>
                <div class="form-group mb-0 datesDivs">
                    <label for="date1" class='ml-3 mr-1 pt-2' style="min-width: 60px;">From:</label>
                    <input type="text" id="date1" name="date1" placeholder="mm-dd-yyyy" class="form-control form-control-sm date"  >
                </div>
                <div class="form-group mb-0 datesDivs">
                    <label for="date2" class='ml-3 mr-1 pt-2' style="min-width: 60px;">to:</label>
                    <input type="text" id="date2" name="date2" placeholder="mm-dd-yyyy" class="form-control form-control-sm date"  >
                </div>
                <div class="form-group mb-0">
                    <label class='ml-3 mr-1 pt-2' style="min-width: 75px;">Parsing type</label>
                    <select class='form-control form-control-sm mr-5' name='parseType' id='parseType'>
                        <option value='1' selected>All Jobs</option>
                        <option value='2'>Auto Parser</option>
                        <option value='3'>Manually Entered</option>
                    </select>
                </div>
                <div class="form-group mb-0">
                    <label class='ml-3 mr-1 pt-2' style="min-width: 75px;">&nbsp;</label>
                    <button type="submit" class="btn btn-info btn-sm" style='min-width:90px'>Get Data</button>
                </div>
            </div>
        </div> 
    </form>
    <div class='d-flex justify-content-between ml-5 mt-3 mb-1' id='excelDiv'>
        <div class='d-flex justify-content-start'>
            <div>
                <button type="button" class="btn btn-info btn-sm closeAllJobs" id="closeAllJobs" onclick='closejobsall(1)' disabled>Close Selected Jobs</button>
            </div> &nbsp;&nbsp;
            <div>
                <button type="button" class="btn btn-info btn-sm pipelineAllJobs" id="pipelineAllJobs" onclick='closejobsall(2)' disabled>Pipeline Selected Jobs</button>
            </div>
        </div>
        <div class="d-flex">
            <a class='downloadExcel mr-2 btn btn-sm btn-outline-info float-right mb-2 ml-3' onclick='downloadExcel()' style="width: 212px;">
                Export to Excel
            </a>
            <div class="input-group p-0">
                <div class="input-group-prepend">
                    <span class="input-group-text" style="height: 31px;"><img class="filterimg" src="../bs4\fontawesome\svgs\solid\filter.svg"></span>
                </div>
                <input type="text" name="search" class="form-control form-control-sm" placeholder="Filter the list" id="filter">
            </div>
        </div>
    </div>
        

	<% int count=0; if(action != null && action.equals("Search") ) {  %>
    <div class="row m-0">
        <div class="col-12">
            <table width=100% cellspacing=0 cellpadding=0 class='table table-sm' id='my_table'>
            <thead>
            <tr height=30px><th><input type=checkbox name='chkall' id='chkall'></th><th align=left width=10% >Accuick JobID</th><th width=10% >Client JobID</th><th width=20% >JobTitle</th> <th>Company</th><th width=20% >Recruiter</th><th width=10% >Acc. Manager</th><th width=10% >Date (Days)</th><th width=10% >Job Status</th><th width=5% colspan=2 >Action</th></tr>
            </thead>
            <tbody>
            <%

                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd Hh:mm:ss");
				SimpleDateFormat sdf1 = new SimpleDateFormat("MM-dd-yyyy");

				
                rs = ptst.executeQuery();
				
                while(rs.next()){
				   try{

				   count++;
				   out.println("<tr id='"+ rs.getString(1) +"'><td><input type=checkbox name='jobidcheck' class='jobidcheck' value='"+ rs.getString(1)+"'></td><td>"+ rs.getString(1) +"</td> <td>"+  rs.getString(2) +"</td>");
				   out.println("<td>"+ rs.getString(3)+"</td> <td>"+rs.getString(10)+"</td><td>"+ getRecr(users,rs.getString(6) ,rs.getString(8) ) +"</td> <td>"+ getFullname(users,rs.getString(5)) +"</td> <td>"+ sdf1.format(sdf.parse(rs.getString(4))) +" ( "+ rs.getString(7)+") </td><td>"+rs.getString(9)+"</td><td><input type=button name='clkButton' id='clkButton' value='Close' onclick='confirmDelJob("+rs.getString(1)+",1)' class='btn btn-info btn-sm'> </td><td><input type=button name='clkButton' id='clkButton' value='Pipeline' onclick='confirmDelJob("+rs.getString(1)+",2)' class='btn btn-info btn-sm'> </td>");
				   out.println("</tr>");
                

                }catch(Exception e){System.out.println(e); }
				}

            %>
            </tbody>
            </table>
			<table class='d-none' id='excelTable'>
				<thead>
				</thead>
				<tbody>
				</tbody>
			</table>
        </div>
    </div>
	<% } %>
    <div class='spinDiv'>
        <div class="spinner-border text-info"></div>
    </div>

    </div>
</body>
</html>
<script language='JavaScript'>
document.getElementById("totjobs").innerHTML='<%=count%>';
</script>
<%!
public String replaceNull(String val){
		
		if(val == null || val.equals("null") || val.equals("Select an outcome") || val.equals("0")) val ="";
		return val;
}
public String getRecr(ArrayList<String> users, String recr, String prime){
	String value="";
		for(String r: recr.split(",")){
			if(r.length()>2  ) {
			if(r.equals(prime)) value += " , "+ getFullname(users,r)+"(P)";
			else  value += " , "+ getFullname(users, r);
			}
		}

		if(value.startsWith(" , ")) value =value.substring(2).trim();
	
	return value;
}
public String getFullname(ArrayList<String> users, String userid){
	String value="";
	if(userid != null && !userid.equals("null") && !userid.equals("")) {
		for(String u : users ){
			if(u.split(",")[2].toLowerCase().equals(userid.toLowerCase())) { value = u.split(",")[1].trim(); break; }
		}
	}
	if(value.equals("")) value=userid;
	return value;
}
%>