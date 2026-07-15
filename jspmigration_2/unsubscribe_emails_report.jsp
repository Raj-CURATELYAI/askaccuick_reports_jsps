<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="X-UA-Compatible" content="ie=edge">

<title>Unsubscribed Email Report</title>

<link rel="stylesheet" href="../bs4/css/bootstrap.min.css">
<script src="../bs4/jquery.min.js"></script>
<script src="../bs4/js/bootstrap.bundle.min.js"></script>

<link rel="stylesheet" href="../bs4/jquery-ui/jquery-ui.min.css">
<script src="../bs4/jquery-ui/jquery-ui.min.js"></script>
<script src="../bs4/custom/js/goToHome.js?v=344"></script>
<%


String Username = (String)session.getAttribute("Username");
if(Username == null || Username.equals("null")) response.sendRedirect("../Login.htm");

    String fromdate =request.getParameter("fromdate");
	String todate =request.getParameter("todate");
	String summDeta = request.getParameter("summDeta");
	String action = request.getParameter("action");

	String query="";	

	query = query.trim();
	
    System.out.println("query --> "+ query);

    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
	SimpleDateFormat sdf1 = new SimpleDateFormat("MM-dd-yyyy");
	SimpleDateFormat sdf2= new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
	SimpleDateFormat sdf3 = new SimpleDateFormat("MM-dd-yyyy HH:mm");

    if(fromdate == null ) fromdate = sdf1.format(new Date());
    if(fromdate == null || fromdate.equals("null") || fromdate.equals("")) fromdate = sdf.format(new Date());

	if(todate == null ) todate = sdf1.format(new Date());
    if(todate == null || todate.equals("null") || todate.equals("")) todate = sdf.format(new Date());
    
	if(summDeta == null ) summDeta = "";


    DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null,ptst1=null,ptst2=null;
    ResultSet rs = null,rs1=null,rs2=null;
	
	try{
		con = db.getConnection();
		ptst = con.prepareStatement("select p.first +' '+ p.last , jobtitle, city, state, modifydt,cid  from UnsubscribeEmails u , people p where  p.email=u.emailid  and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, modifydt))) >= '"+fromdate+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, modifydt ))) <= '"+todate+"' order by modifydt desc");

		 ptst1 = con.prepareStatement("select count(emailid)   from UnsubscribeEmails u , people p where  p.email=u.emailid  and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, modifydt))) >= '"+fromdate+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, modifydt ))) <= '"+todate+"' ");

		 ptst2 = con.prepareStatement("select title from people_work_exp where cid=? order by enddate desc");

	}catch(Exception e){System.out.println(e); }

		
%>

<script language='JavaScript'>
    
    $(document).ready(function(){  
        var fromdate = "<%=fromdate%>"
        $( "#fromdate" ).datepicker({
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

		var todate = "<%=todate%>"
        $( "#todate" ).datepicker({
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

		
        $('.ui-datepicker-trigger').addClass('btn');


        if('<%=fromdate%>'  != null){
            $('#fromdate').val('<%=fromdate%>')
        } else{
            $('#fromdate').datepicker("setDate", new Date(date.substring(6, 10),Number(date.substring(0, 2)) - 1,date.substring(3, 5)) );
        }
        if('<%=todate%>'  != null){
            $('#todate').val('<%=todate%>')
        } else{
            $('#todate').datepicker("setDate", new Date(todate.substring(6, 10),Number(todate.substring(0, 2)) - 1,todate.substring(3, 5)) );
        }
        $('.spinDiv').hide();
        if('<%=summDeta%>'  == 'summary'){
            $('#summary').prop('checked', true);
            $('#summaryTable').show();
        }
        if('<%=summDeta%>'  == 'detailed'){
            $('#detailed').prop('checked', true);
            $('#detailedTable').show();
        }      
        
        $('#myForm').on('submit', function(e){
            e.preventDefault();
            this.submit();
        });
    });
</script>
<style>
    .custom-control-label{
        cursor:pointer;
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
    body {
        font-family: Verdana,Arial,Helvetica,sans-serif!important;
        font-size: 13px;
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
        <div class="col-12 text-center">Unsubscribed Email Report
            <a href='javascript:void(0)' target='AccuickHome' id='accuickHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <a href='../Home1.jsp' target='AccuickHome' id='noHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <button type="button" id='dropBtn' class="btn btn-sm text-white border-white dropdown-toggle float-right py-0" data-toggle="dropdown">Open Tabs</button>
            <div id="linksDrop" class="dropdown-menu"></div>
		</div>
    </div>
    <div class='container-fluid px-5 py-3'>
        <form id='myForm' name='myForm'>
		<input type=hidden name='action' id='action' value='Search'>

        
        <div class="d-flex justify-content-center mx-auto mt-2 mb-3">
            <label for="date" class="m-0 pt-1" style="min-width: 45px;"> Date  :</label>
            <div class="px-1 posrel">
                <input type="text" id="fromdate" name="fromdate" class="form-control form-control-sm" required placeholder='From' >
            </div>
            <div class="px-1 posrel">
                <input type="text" id="todate" name="todate" class="form-control form-control-sm" required placeholder='To' >
            </div>

            <div class="pr-1 pl-3">
                <div class="custom-control custom-radio custom-control-inline">
                    <input type="radio" class="custom-control-input" id="summary" name="summDeta" value="summary">
                    <label class="custom-control-label pt-1" for="summary" selected>Summary</label>
                </div>
                <div class="custom-control custom-radio custom-control-inline">
                    <input type="radio" class="custom-control-input" id="detailed" name="summDeta" value="detailed">
                    <label class="custom-control-label pt-1" for="detailed">Detailed</label>
                </div>
            </div>
            
            <button type="submit" class="btn btn-info btn-sm ml-2" style="min-width: 90px;">Get Data</button>
        </div>
        </form>
<%if(action != null && action.equals("Search")) { %> 

	<% if(summDeta.equals("summary")) { %>
        <div class="tablerow" id='summaryTable'>
            <div class='mt-3 d-flex justify-content-center'>
                <label class='text-secondary mr-1'>Unsubscribed emails  #: </label>
				<%
					rs = ptst1.executeQuery();
					if(rs.next()) out.println("<b>"+rs.getString(1)+"</b>");
				%>
                <span></span>
            </div>
        </div>
		<% } if(summDeta.equals("detailed")) { %>
        <div class="tablerow row m-0 " id='detailedTable'>
            <div class="col-12">
                <table width=100% cellspacing=0 cellpadding=0 class='table table-sm'>
                    <tr height=30px>
                        <th>Candidate</th>
                        <th>JobTitle</th>
                        <th>City</th>
                        <th>State</th>
                        <th>Date/Time</th>
                    </tr>
					<%
					String jobtitle="",candid="";

						rs = ptst.executeQuery();
						while(rs.next()) {
							jobtitle = rs.getString(2);
							candid =rs.getString(6);

							ptst2.setString(1,candid);
							rs1 = ptst2.executeQuery();
							if(rs1.next()) jobtitle= rs1.getString(1);

							
							out.println("<tr height=25px> <td>"+ getName( rs.getString(1) ) +"</td><td>"+ jobtitle +"</td><td>"+rs.getString(3) +"</td><td>"+rs.getString(4).toUpperCase()+"</td><td nowrap>"+sdf3.format(sdf2.parse(rs.getString(5))) +"</td></tr>");
						}
					%>
               
                </table>
            </div>
        </div>

    </div>
	<% } %>
    <div class='spinDiv'>
        <div class="spinner-border text-info"></div>
    </div>

	<% } %>
</body>
</html>
<%!
public String getName(String name){

	String value="";
			value = name.toLowerCase();
		String val[] = value.split(" ");
		value="";
		for(String v: val) value += getName1(v)+" ";
		
	return value.trim();
}
public String getName1(String name){
	String value="";
	name = name.toLowerCase().trim();
		if(name.length()>0) value = String.valueOf(name.charAt(0)).toUpperCase()+name.substring(1);
	return value;
}
%>