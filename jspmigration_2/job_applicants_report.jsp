<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<%@include file="../status.jsp" %> 
<!DOCTYPE html>
<html lang="en">
<head>
<title> Job Applicants Report</title>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="X-UA-Compatible" content="ie=edge">

<link rel="stylesheet" href="../bs4/css/bootstrap.min.css">
<script src="../bs4/jquery.min.js"></script>
<script src="../bs4/js/bootstrap.bundle.min.js"></script>

<link rel="stylesheet" href="../bs4/jquery-ui/jquery-ui.min.css">
<script src="../bs4/jquery-ui/jquery-ui.min.js"></script>
<%

String Username = (String)session.getAttribute("Username");
if(Username == null || Username.equals("null")) response.sendRedirect("../Login.htm");
    String date =request.getParameter("date");
	String date1 =request.getParameter("date1");
	String company = request.getParameter("company");
	String compid = request.getParameter("compid");
	String date2 =request.getParameter("date2");
	String date3 =request.getParameter("date3");
	String action = request.getParameter("action");

	String query="";

	if(company == null || company.equals("null")) company="";
	if(compid == null || compid.equals("null")) compid="";
	

	if(compid != null && !compid.equals("null") &&  compid.length()>0 ) query = " and j1.id="+compid;
	
	if(date2 != null && date3 !=null && !date2.equals("") && !date3.equals("")) query += " and j1.reference in ( select reference from jobs where  deleteflag=0  and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) >= '"+date2+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT,dateenter))) <= '"+date3+"'  ) ";

	query =query.trim();
	
    System.out.println("query --> "+ query);

    SimpleDateFormat sdf= new SimpleDateFormat("yyyy-MM-dd");
	SimpleDateFormat sdf1 = new SimpleDateFormat("MM-dd-yyyy");
	SimpleDateFormat sdf2= new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
	SimpleDateFormat sdf3 = new SimpleDateFormat("MM-dd-yyyy hh:mm a");

    if(date == null ) date = sdf1.format(new Date());;
    if(date == null || date.equals("null") || date.equals("")) date = sdf.format(new Date());

	if(date1 == null ) date1 = sdf1.format(new Date());;
    if(date1 == null || date1.equals("null") || date1.equals("")) date1 = sdf.format(new Date());

	if(date2 == null )date2 ="";
	if(date3 == null )date3 ="";


    DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null,ptst1=null;
    ResultSet rs = null,rs1=null,rs2=null;


    try{
        con = db.getConnection();

		//out.println("select j1.reference , j.job_title, compname, first + ' '+ last , j1.cid , j1.dateenter, appsource from job_prof j1, jobs j , company c , people p   where j1.id != 0  and j1.cid !=0 and j1.id=c.id and j1.reference= j.reference and  j1.cid=p.cid  and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j1.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j1.dateenter ))) <= '"+date1+"' "+ query +"  order by compname,j1.reference");

        ptst = con.prepareStatement("select j1.reference , j.job_title, compname, first + ' '+ last , j1.cid , j1.dateenter, appsource from job_prof j1, jobs j , company c , people p   where j1.id != 0  and j1.cid !=0 and j1.id=c.id and j1.reference= j.reference and  j1.cid=p.cid  and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j1.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j1.dateenter ))) <= '"+date1+"' "+ query +"  order by compname,j1.reference");

		ptst1 = con.prepareStatement("select status from test.dbo.accopenresumes where jobid=? and candid=?");

        PreparedStatement ptst2 =con.prepareStatement("select compname,id from company where deleteflag=0");
        rs2 =ptst2.executeQuery();

    }catch(Exception e){System.out.println(e); }
		
%>

<script language='JavaScript'>
    
    $(document).ready(function(){  
         var companyNames = [
             <% while(rs2.next())
            out.println(" { label:\""+rs2.getString(1)+"\",id:\""+rs2.getString(2)+"\"},");%>
        ];
        var compflag = true;
        $("#company").autocomplete({
            source: function(request, response) {
                var results = $.ui.autocomplete.filter(companyNames, request.term);
                response(results.slice(0, 8));
            },
            select: function( event, ui ) {
                $( "#company" ).val( ui.item.label );
                $( "#comptemp" ).val( ui.item.label );
                $( "#compid" ).val( ui.item.id );                
                compflag = false;
                return false;
            },
            change: function(event,ui){
                if($( "#comptemp" ).val() != $( "#company" ).val()){
                    $( "#company" ).val( '' );
                    $( "#compid" ).val( '' );
                }
            }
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
            buttonImage: "../bs4/fontawesome/svgs/regular/calendar-alt.svg",
            onChangeMonthYear:function(y, m, i){                                
                var d = i.selectedDay;
                $(this).datepicker('setDate', new Date(y, m-1, d));
            }
        });

		var date1 = "<%=date1%>"
        $( "#date1" ).datepicker({
            changeMonth: true,
            changeYear: true,
            dateFormat: 'mm-dd-yy',
            showAnim: 'slideDown',
            yearRange: '-10:+0',
            maxDate: new Date(),
            showOn: "both",
            buttonImage: "../bs4/fontawesome/svgs/regular/calendar-alt.svg",
            onChangeMonthYear:function(y, m, i){                                
                var d = i.selectedDay;
                $(this).datepicker('setDate', new Date(y, m-1, d));
            }
        });

		
		var date2 = "<%=date2%>"
        $( "#date2" ).datepicker({
            changeMonth: true,
            changeYear: true,
            dateFormat: 'mm-dd-yy',
            showAnim: 'slideDown',
            yearRange: '-10:+0',
            maxDate: new Date(),
            showOn: "both",
            buttonImage: "../bs4/fontawesome/svgs/regular/calendar-alt.svg",
            onChangeMonthYear:function(y, m, i){                                
                var d = i.selectedDay;
                $(this).datepicker('setDate', new Date(y, m-1, d));
            }
        });
        // $('#date2').datepicker("setDate", new Date(date2.substring(6, 10),Number(date2.substring(0, 2)) - 1,date2.substring(3, 5)) );

		var date3 = "<%=date3%>"
        $( "#date3" ).datepicker({
            changeMonth: true,
            changeYear: true,
            dateFormat: 'mm-dd-yy',
            showAnim: 'slideDown',
            yearRange: '-10:+0',
            maxDate: new Date(),
            showOn: "both",
            buttonImage: "../bs4/fontawesome/svgs/regular/calendar-alt.svg",
            onChangeMonthYear:function(y, m, i){                                
                var d = i.selectedDay;
                $(this).datepicker('setDate', new Date(y, m-1, d));
            }
        });
        // $('#date3').datepicker("setDate", new Date(date3.substring(6, 10),Number(date3.substring(0, 2)) - 1,date3.substring(3, 5)) );
        $('.ui-datepicker-trigger').addClass('btn');



        if('<%=company%>' != null){
            $( "#company" ).val( '<%=company%>' );
        }
        
        if('<%=compid%>' != null){
            $( "#compid" ).val( '<%=compid%>' );
        }
        if('<%=date%>'  != null){
            $('#date').val('<%=date%>')
        } else{
            $('#date').datepicker("setDate", new Date(date.substring(6, 10),Number(date.substring(0, 2)) - 1,date.substring(3, 5)) );
        }
        if('<%=date1%>'  != null){
            $('#date1').val('<%=date1%>')
        } else{
            $('#date1').datepicker("setDate", new Date(date1.substring(6, 10),Number(date1.substring(0, 2)) - 1,date1.substring(3, 5)) );
        }
        if('<%=date2%>'  != null){
            $('#date2').val('<%=date2%>')
        }
        if('<%=date3%>'  != null){
            $('#date3').val('<%=date3%>')
        }        
        
        $('.spinDiv').hide();
        $('.tablerow').show();
        $('#myForm').on('submit', function(e){
            e.preventDefault();
            this.submit();
        });
        $("#date2, #date3").change(function(){
            if($("#date2").val() == '' && $("#date3").val() == ''){
                $("#date2").prop('required',false);
                $("#date3").prop('required',false);
            } else {
                $("#date2").prop('required',true);
                $("#date3").prop('required',true);
            }
        });
    });
</script>
<script src="../bs4/custom/js/goToHome.js?v=344"></script>
<style>
    body {
        font-family: Verdana,Arial,Helvetica,sans-serif!important;
        font-size: 13px;
    }
    .spinDiv{
        top: 48%;
        left: 48%;
        position: absolute;
    }
    .tablerow{
        display:none;
        height: calc(100vh - 95px);
        overflow: auto;
    }
    iframe {
        height: 160px;
        width: 100%;
        border: 0;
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
    .hasDatepicker{
        float: left;
        min-width: 150px;
    }
    .ui-datepicker-trigger{
        position: absolute;
        right: 8px;
        top: -2px;
        padding: 2px 0px !important;
    }
    .ui-datepicker-trigger.btn{
        box-shadow: none !important;
    }
    .ui-datepicker-trigger img{
        width: 20px;
        height: 20px;
    }
    .posrel{
        position: relative;
    }
    button[type=submit]{
        width: 75px;
        height: calc(1.5em + .5rem + 2px);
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
        <div class="col-12 text-center">Job Applicants Report
            <a href='javascript:void(0)' target='AccuickHome' id='accuickHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <a href='../Home1.jsp' target='AccuickHome' id='noHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <button type="button" id='dropBtn' class="btn btn-sm text-white border-white dropdown-toggle float-right py-0" data-toggle="dropdown">Open Tabs</button>
            <div id="linksDrop" class="dropdown-menu"></div>
		</div>
    </div>
    <div class='container-fluid px-0 py-3'>
        <input type=hidden name='comptemp' id='comptemp' >
        <form id='myForm' name='myForm'>
        <input type=hidden name='compid' id='compid' >
		<input type=hidden name='action' id='action' value='Search'>

        
        <div class="d-flex justify-content-center mx-auto mt-2 mb-3">
            <label for="date" class="m-0 pt-1" style="min-width: 90px;"> Date Applied :</label>
            <div class="px-1 posrel">
                <input type="text" id="date" name="date" class="form-control form-control-sm" required placeholder='From' >
            </div>
            <div class="px-1 posrel">
                <input type="text" id="date1" name="date1" class="form-control form-control-sm" required placeholder='To' >
            </div>
			<label for="date" class="m-0 pt-1 pl-3" style="min-width: 90px;"> Job Issued :</label>
            <div class="px-1 posrel">
                <input type="text" id="date2" name="date2" class="form-control form-control-sm" placeholder='From' >
            </div>
            <div class="px-1 posrel">
                <input type="text" id="date3" name="date3" class="form-control form-control-sm" placeholder='To' >
            </div>

            <div class="pr-1 pl-3">
                <input type="text" id="company" name="company" class="form-control form-control-sm"  placeholder='Select the company' >
            </div>
            
            <button type="submit" class="btn btn-info btn-sm ml-2" style="min-width: 90px;">Get Data</button>
        </div>
        </form>
		<% if ( action != null && action.equals("Search") ) {  %>
        <div class="tablerow row m-0 px-5">
            <div class="col-12">
                <table width=100% cellspacing=0 cellpadding=0 class='table table-sm'>
                
                <%
            try{
                    
				String jobid="", jobtitle="", compname="", candid="" , candname="", status="",source="",prevjob="";
				boolean flag = true;
				
                rs = ptst.executeQuery();
                while(rs.next()){
                   flag =false;
					status="";

					jobid = rs.getString(1);
					jobtitle = rs.getString(2);
					compname = rs.getString(3);
					candid = rs.getString(5);
					source = rs.getString(7);

					ptst1.setString(1,jobid);
					ptst1.setString(2,candid);
					rs1 =ptst1.executeQuery();
					if(rs1.next()) status =getStatus(rs1.getString(1));
					if(status.equals("")) status="0: External Application";
					
					if(!prevjob.equals(jobid) ) { 
						out.println("<tr height=25px><th colspan=5>"+jobid + " - "+ jobtitle +" - "+ compname +"</th></tr>"); 
						prevjob=jobid; 
						out.println("<tr height=30px bgcolor=#cecece><td width=5px></td><td>Applicant name</td> <td>Date</td><td>Status</td><td>Source</td> </tr>");
						} 

                    out.println("<tr><td>&nbsp;</td><td>"+ rs.getString(4) +"</td><td>"+sdf1.format(sdf.parse(rs.getString(6))) +"</td><td>"+status+"</td><td>"+source+"</td> </tr>");
                }
            

				if(flag) out.println("<tr height=25px><td colspan=5 align=center> records not found </td></tr>"); 

                }catch(Exception e){System.out.println(e); }

                %>
                </table>
            </div>
        </div>
		<% } %>

    </div>
    <div class='spinDiv'>
        <div class="spinner-border text-info"></div>
    </div>
</body>
</html>

<%!
	public String replaceNull(String val){
		
		if(val == null || val.equals("null") || val.equals("Select an outcome")) val ="";
		return val;
}
public String getActivity(String val){

	if(val != null ){
		if(val.equals("1")) val ="Log a call";
		if(val.equals("2")) val ="Log an email";
		if(val.equals("3")) val ="Log a meeting";
	}
	return val;
}
%>