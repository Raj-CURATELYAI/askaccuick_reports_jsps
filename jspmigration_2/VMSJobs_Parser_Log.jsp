<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="X-UA-Compatible" content="ie=edge">

<link rel="stylesheet" href="bootstrap4/css/bootstrap.min.css">
<script src="bootstrap/js/jquery.min.js"></script>
<script src="bootstrap4/js/bootstrap.min.js"></script>

<link rel="stylesheet" href="assets/jquery-ui/jquery-ui.min.css">
<script src="assets/jquery-ui/jquery-ui.min.js"></script>
<style>
.colorTr, #job_parsing tr:hover{
    background-color: #eeeeee;
}.filterimg {
    width: 16px;
    height: 16px;
}
</style>
<%

    String date =request.getParameter("date");
	String date1 =request.getParameter("date1");
	String action = request.getParameter("status");

	String query="";

    SimpleDateFormat sdf= new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
	SimpleDateFormat sdf1 = new SimpleDateFormat("MM-dd-yyyy");
	SimpleDateFormat sdf2 = new SimpleDateFormat("hh:mm a");
	SimpleDateFormat sdf3 = new SimpleDateFormat("MM-dd-yyyy hh:mm a");

    if(date == null ) date = sdf1.format(new Date());;
    if(date == null || date.equals("null") || date.equals("")) date = sdf.format(new Date());

	if(date1 == null ) date1 = sdf1.format(new Date());;
    if(date1 == null || date1.equals("null") || date1.equals("")) date1 = sdf.format(new Date());


    DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null;
    ResultSet rs = null,rs1=null;

	if(action != null ){
			if(action.equals("")) query="";
			if(action.equals("1")) query= " and message !='' ";

			if(action.equals("0")) query= " and ( message ='' or message  like '%not found')";
			if(action.equals("2")) query= " and message ='Resolved' ";
			if(action.equals("3")) query= " and message ='ignored' ";
	}

    try{
        con = db.getConnection();
        ptst = con.prepareStatement("select * from outlook_log  WITH (NOLOCK) where   deleteflag=0 and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, savedt))) >= '"+date+"'  and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, savedt))) <= '"+date1+"' "+query+" order by savedt desc, clientname asc");


%>

<script language='JavaScript'>
    function addmanager(compid,jobid,compname){
        //window.open('VMSJobs_HiringManager_Save.jsp?compid='+compid+'&jobid='+jobid+'&compname='+compname,'','');
        $('#compid').val(compid);
        $('#jobid').val(jobid);
        $('#compname').val(compname);
    }
    
    $(document).ready(function(){
		$("#filter").on("keyup", function () {
			var value = $(this).val().toLowerCase();
			$("#job_parsing tbody tr").filter(function () {
				$(this).toggle($(this).text().toLowerCase().indexOf(value) > -1)
			});
		});
        $('#job_parsing tr').on('click', function(){
            $('#job_parsing tr').removeClass('colorTr');
            $(this).addClass('colorTr');
        });
        var date = "<%=date%>"
        $( "#date" ).datepicker({
            changeMonth: true,
            changeYear: true,
            dateFormat: 'mm-dd-yy',
            showAnim: 'slideDown',
            yearRange: '-10:+0',
            maxDate: new Date(),
            showOn: "both",
            buttonImage: "bootstrap4/fontawesome/svgs/regular/calendar-alt.svg",
            onChangeMonthYear:function(y, m, i){                                
                var d = i.selectedDay;
                $(this).datepicker('setDate', new Date(y, m-1, d));
            }
        });
        $('#date').datepicker("setDate", new Date(date.substring(6, 10),Number(date.substring(0, 2)) - 1,date.substring(3, 5)) );
        $('.ui-datepicker-trigger').addClass('btn');

		var date1 = "<%=date1%>"
        $( "#date1" ).datepicker({
            changeMonth: true,
            changeYear: true,
            dateFormat: 'mm-dd-yy',
            showAnim: 'slideDown',
            yearRange: '-10:+0',
            maxDate: new Date(),
            showOn: "both",
            buttonImage: "bootstrap4/fontawesome/svgs/regular/calendar-alt.svg",
            onChangeMonthYear:function(y, m, i){                                
                var d = i.selectedDay;
                $(this).datepicker('setDate', new Date(y, m-1, d));
            }
        });
        $('#date1').datepicker("setDate", new Date(date1.substring(6, 10),Number(date1.substring(0, 2)) - 1,date1.substring(3, 5)) );
        $('.ui-datepicker-trigger').addClass('btn');

        <%
            if(action != null){
                out.println("$('#status').val('"+action+"');");   
            }
        %>
        $('#saveBtn').on('click',function(){
            var logids = [];
            $.each($("input[name='chk']:checked"), function(){
                logids.push($(this).val());
            });
            if(!logids.length) alert('Please Select at least One Checkbox');
            else {
                $('#span_msg').html('');
                var ValueToPass = "logids=" + logids.join();
                $.ajax({ 
                    type: "POST",
                    url: "VMSJobs_Parser_Log_Save.jsp",
                    data: ValueToPass
                }).done(function( html ) {
                    location.reload();
                });


            }
        });

    });

	function f(id){

		alert(id);
	}
</script>
<style>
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
    }::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-track{box-shadow:inset 0 0 5px grey;border-radius:10px}::-webkit-scrollbar-thumb{background:#d1d1d1;border-radius:10px}::-webkit-scrollbar-thumb:hover{background:#8f8e8e}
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
    #date, #date1{
        min-width: 150px;
    }
    .ui-datepicker-trigger{
        position: absolute;
        right: 0px;
        top: -2px;
    }
    .ui-datepicker-trigger.btn{
        box-shadow: none !important;
    }
    .ui-datepicker-trigger img{
        width: 20px;
        height: 20px;
    }
</style>
</head>
<body>
    <div class='container-fluid px-5 py-3'>
    <form>
    <div class="d-flex justify-content-end mt-2 mb-3">
        <div class="text-right my-auto ">
            <label for="date" class="m-0">From Date :</label>
        </div>
        <div class="px-1" style='position:relative'>
            <input type="text" id="date" name="date" class="form-control form-control-sm" required >
        </div>

        <div class="text-right my-auto ml-4">
            <label for="date" class="m-0">To Date :</label>
        </div>
        <div class="px-1" style='position:relative'>
            <input type="text" id="date1" name="date1" class="form-control form-control-sm" required >
        </div>

        <div class="text-right my-auto ml-4">
            <label for="date" class="m-0">Status :</label>
        </div>
        <div class="px-1">
            <select class='form-control form-control-sm' name='status' id='status'>
                <option value=''>All</option>
                <option value='1'>Success</option>
                <option value='0'>Fail</option>
				 <option value='2'>Resolved</option>
				 <option value='3'>Ignored</option>
                </select>
        </div>

        <div class="text-left my-auto ml-5 pl-2">
            <button type="submit" class="btn btn-info btn-sm">Get Data</button>
        </div>
    </div>
    </form>
    <div class='d-flex justify-content-start my-2'>
        <div class="input-group col-2 p-0">
            <div class="input-group-prepend">
                <span class="input-group-text" style="height: 31px;"><img class="filterimg" src="bootstrap4\fontawesome\svgs\solid\filter.svg"></span>
            </div>
            <input type="text" name="search" class="form-control form-control-sm" placeholder="Filter the list" id="filter">
        </div>
    </div>
    <div class="row m-0">
        <div class="col-12">
            <table cellspacing=0 id='job_parsing' cellpadding=0 class='table table-sm'>
            <thead><tr height=30px><!--<th>Auto</th>--><th align=left>Company</th><th>Client Job ID</th><th align=left width=150px>Subject</th><th align=left>Action</th><th align=center>Parsing Time</th><th>Received Date</th><th align=center><button type="button" class="btn btn-info btn-sm" id="saveBtn">Save</button></th></tr>
            </thead>
            <tbody>
            <%

                String reqno="",company="",subject="",msg="",status="",img="",senddt="",modifydt="", check="";
				boolean flag =false ;

                rs = ptst.executeQuery();
                while(rs.next()){
						flag = rs.getBoolean(8);

						company = rs.getString(2);
						reqno = rs.getString(4);
						subject = rs.getString(5);
						msg =rs.getString(9);
						check = rs.getString(8);

						if(subject.length()>80) subject = subject.substring(0,80)+"...";

						if(check != null && check.equals("0")) check="checked";

						
						senddt = sdf3.format(sdf.parse(rs.getString(10)));
						if(senddt.indexOf("1900") != -1) senddt="";

						modifydt = sdf2.format(sdf.parse(rs.getString(7)));
						if(msg.equals("Resolved"))  modifydt = sdf3.format(sdf.parse(rs.getString(12)));

						if(check.equals("checked")) {
                            out.println("<tr height=25px class='text-primary'>");
                        }
						else if(msg.equals("") || msg.indexOf("not found") != -1) {
                            out.println("<tr height=25px class='text-danger'>");
                        } 
						else {
                            out.println("<tr height=25px>");
                        } 

					if(msg.length()>20) msg =msg.substring(0,20)+"..";
                    //out.println("<tr height=25px>");
					
					out.println("<td nowrap>"+company+"</td>"); // company
					out.println("<td nowrap>"+reqno+"</td>"); // accuick jobid
					out.println("<td nowrap title=\""+ rs.getString(5)+"\">"+subject+"</td>"); // client jobid
					out.println("<td nowrap>"+msg+"</td>"); // jobtitle
					out.println("<td nowrap align=center>"+modifydt+"</td>"); // jobtitle
					out.println("<td nowrap>"+senddt+"</td>"); // received date
					out.println("<td align=center><input type=checkbox name='chk' class='checkbox' value='"+rs.getString(1)+"' "+ check+ "> </td>");

					//if(msg.equals("")) out.println("<td><input type=button value='Fixed' onclick='f("+rs.getString(1)+")'></td>"); // outlook id
					//else out.println("<td></td>");
					
					out.println("</tr>");
                }

                }catch(Exception e){System.out.println(e); }

            %>
            <tbody>
            </table>
        </div>
    </div>

    

<%!
public String replaceNull(String val){
		
		if(val == null || val.equals("null") || val.equals("0")) val ="";
		return val;
}
public String replaceDate(String val){
		
		if(val == null || val.equals("null") || val.equals("0") || val.indexOf("1900") != -1) val ="";
		else val = val.substring(0,val.indexOf(" ")).trim();
		return val;
}
public String getBillRate(String rate){
	String value="";
		try{

			DecimalFormat df2 = new DecimalFormat("####.##");
			if(rate !=null && !rate.equals("null")) 	value = "$"+ df2.format(Double.parseDouble(rate));

			

			
		}catch(Exception e){System.out.println(e);  }

			
			value = value.replaceAll("\\$0"," ").trim();
			


	return value;
}
%>