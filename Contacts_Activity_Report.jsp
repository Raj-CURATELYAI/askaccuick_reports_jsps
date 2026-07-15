<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<%@include file="../Log/Log.jsp"%>
<!DOCTYPE html>
<html lang="en">
<head>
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

<%


	String Username = (String)session.getAttribute("Username");
	if(Username == null) response.sendRedirect("../Login.htm");

    String date =request.getParameter("date");
	String date1 =request.getParameter("date1");
	String company = request.getParameter("company");
	String recr = request.getParameter("recr");
	String recrId = request.getParameter("recrId");
	String recrName = request.getParameter("recrName");

	String acttype = request.getParameter("acttype");
	String action = request.getParameter("action");

	String query="";

	if(company == null || company.equals("null")) company="";
	if(company == null || company.equals("null")) company="";
	if(recr == null || recr.equals("null")) recr="";
	if(recrId == null || recrId.equals("null")) recrId="";
	if(recrName == null || recrName.equals("null")) recrName="";
	if(acttype == null || acttype.equals("null")) acttype="";

	if(company != null && !company.equals("null") &&  company.length()>0 ) query = " and c.id="+company;
	if(recr != null && recr.length()>0 ) query += " and a.modifyby="+recr;

	if(recrId != null && recrId.length()>0 ) query += " and a.modifyby in ("+recrId+")";

	if(acttype != null && !acttype.equals("")) query += " and a.activitytype="+acttype;

	query =query.trim();
	
    System.out.println("query --> "+ query);

    SimpleDateFormat sdf= new SimpleDateFormat("yyyy-MM-dd");
	SimpleDateFormat sdf1 = new SimpleDateFormat("MM-dd-yyyy");
	SimpleDateFormat sdf2= new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

    if(date == null ) date = sdf1.format(new Date());;
    if(date == null || date.equals("null") || date.equals("")) date = sdf.format(new Date());

	if(date1 == null ) date1 = sdf1.format(new Date());;
    if(date1 == null || date1.equals("null") || date1.equals("")) date1 = sdf.format(new Date());


    DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null,ptst1=null;
    ResultSet rs = null,rs1=null,rs2=null;

System.out.println("select contid, contname, compname, activitytype, outcome, activity_dt, descr,  m.fullname from contacts_activity a with (nolock) , employment e with (nolock), company c with (nolock), mhusers m where   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a.activity_dt))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a.activity_dt))) <= '"+date1+"' and a.contid=e.employment_id  and e.id=c.id and a.deleteflag=0 and m.mhusers_id=a.modifyby "+query+"  order by a.activity_dt desc");

    try{
        con = db.getConnection();
        ptst = con.prepareStatement("select contid, contname, compname, activitytype, outcome, activity_dt, descr,  m.fullname from contacts_activity a with (nolock) , employment e with (nolock), company c with (nolock), mhusers m where   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a.activity_dt))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a.activity_dt))) <= '"+date1+"' and a.contid=e.employment_id  and e.id=c.id and a.deleteflag=0 and m.mhusers_id=a.modifyby "+query+"  order by a.activity_dt desc");

		ptst1 = con.prepareStatement("select mhusers_id, fullname from mhusers m with (nolock) , userpermissions u with (nolock)  where m.mhusers_id=u.userid and  deleteflag=0 and role in ('SM','RM','SD') order by fullname");

        PreparedStatement ptst2 =con.prepareStatement("select compname,id from company with (nolock) where deleteflag=0");
        rs2 =ptst2.executeQuery();

		}catch(Exception e){System.out.println(e); }
		
		SaveMsg("Accessed Sales Activity Detailed Report Page");
%>

<script language='JavaScript'>
    

var dateFromJsp = '<%=date%>';
var date1FromJsp = '<%=date1%>';
var companyFromJsp = '<%=company%>';
var recrFromJsp = '<%=recr%>';
var recrIdFromJsp = '<%=recrId%>';
var recrNameFromJsp = '<%=recrName%>';
var acttypeFromJsp = '<%=acttype%>';

</script>
<script src="js/Contacts_Activity_Report.js?v=2"></script>
<link rel="stylesheet" href='assets/css/Contacts_Activity_Report_2.min.css?v=2sa456'>
</head>
<body>
    <div class='container-fluid px-5 py-3'>
    <form id='myForm' name='myForm'>
    <input type=hidden name='action' id='action' value='Search'>

    <div class="d-flex mx-auto mt-2 mb-3">
        <div class="text-right pt-1 pr-0" style="width: 100px; min-width: 100px; margin-right: 8px;">
        <label for="date" class="m-0">Select Date :</label></div>
        <div class="pr-0" style="width: 150px; min-width: 150px; margin-right: 8px; position: relative;">
            <input type="text" id="date" name="date" class="form-control form-control-sm" required >
        </div>
		<div class="pr-0" style="width: 150px; min-width: 150px; margin-right: 16px; position: relative;">
            <input type="text" id="date1" name="date1" class="form-control form-control-sm" required >
        </div>
		<div class="pr-0" style="width: 220px; min-width: 220px; margin-right: 16px;" id="companyDiv">
            <select type="text" id="company" name="company" class="form-control form-control-sm" multiple>
            </select>
        </div>
		<div class="pr-0" style="width: auto; margin-right: 20px;" id="recruiterDiv">
            <select type="text" id="recr" name="recr" class="form-control form-control-sm"  placeholder='Select the Account manager' required multiple>
			<option value="46">Manish Karani</option>
			<%
				rs =ptst1.executeQuery();
				while(rs.next()) out.println("<option value='"+ rs.getString(1)+"'>"+rs.getString(2).replaceAll(","," ")+"</option>");
			%>
			</select>
            <input type='hidden' name='recrName' id='recrName' value='<%=recrName%>'>
            <input type='hidden' name='recrId' id='recrId' value='<%=recrId%>'>
        </div>
        <div class="pr-0" style="width: auto; margin-right: 20px;">
            <select type="text" id="acttype" name="acttype" class="form-control form-control-sm">
            <%-- <option value='' disabled selected>Select the Activity Type</option> --%>
            <!--<option value='1'>Log a call</option>
            <option value='2'>Log an email</option>
            <option value='3'>Log a meeting</option>-->
            <option value='1' selected>Call</option>
            <option value='2'>Email</option>
            <option value='3'>Meeting</option>
            </select>
        </div>
        <div>
            <button type="button" class="btn btn-info btn-sm ml-2" onclick="getData()">Get Data</button>
        </div>
        </div>
        <div class='d-flex justify-content-end '>
            <a class='downloadExcel mr-2 btn btn-sm btn-outline-info float-right mb-2 ml-3' onclick='downloadExcel()'>
                Export to Excel
            </a>
        </div>
        </form>
		<% if ( action != null && action.equals("Search") ) {  %>
        <div class="tablerow row m-0">
            <div class="col-12">
                <table width=100% cellspacing=0 cellpadding=0 class='table table-sm' id='myTable'>
                <thead>
                <tr height=30px><th align=left width=12% >Contact Name</th><th width=15% > Company</th><th width=10% >Activity</th>
				
				<% 
					if( acttype.equals("") || acttype.equals("1"))  out.println("<th align=left width=10% >Outcome</th>");
					else if(acttype != null && acttype.equals("3"))  out.println("<th align=left width=10% >Assosiated Job</th>");
				%>
				
				<th width=10% >Date</th><th>Comments</th><th width=10% >Recruiter</th></tr>
                </thead>
                <tbody>
                <%
        try{
                    
            if(recr != null ) {
				String actionType = "";
                rs = ptst.executeQuery();
                while(rs.next()){
                    actionType = "";
                    if( acttype.equals("2")){
                        actionType = "email";
                    }

                    out.println("<tr height=25px> <td>"+rs.getString(2)+"</td> <td>"+rs.getString(3)+"</td> <td>"+getActivity(rs.getString(4))+"</td>");
						
					if( acttype.equals("") || acttype.equals("1")  || acttype.equals("3"))  out.println("<td>"+replaceNull(rs.getString(5))+"</td>");
						
					out.println("<td nowrap>"+sdf1.format(sdf2.parse(rs.getString(6)))+"</td>");
					if(!rs.getString(4).equals("2")) out.println("<td class='comments "+actionType+"'>"+rs.getString(7).replaceAll("<img ","<img loading='lazy' ")+"</td>");
					else out.println("<td>email</td>");
                    //out.println("<td class='comments "+actionType+"'>"+rs.getString(7).replaceAll("<img ","<img loading='lazy' ")+"</td>");
					out.println("<td>"+rs.getString(8).replaceAll(","," ")+"</td></tr>");
                }
            }
                }catch(Exception e){System.out.println(e); }

                %>
                </tbody>
                </table>
            </div>
        </div>
		<% } %>

    </div>
    <div class='spinDiv'>
        <div class="spinner-border text-info"></div>
    </div>

    </div>
    <script>
        var companyNames = [
            <% while(rs2.next())
            out.println(" { label:\""+rs2.getString(1)+"\",id:\""+rs2.getString(2)+"\"},");%>
        ];
    </script>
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
		if(val.equals("3") || val.equals("4") ) val ="Log a meeting";
		if(val.equals("5")  ) val ="Log a reqcall";
	}
	return val;
}
%>