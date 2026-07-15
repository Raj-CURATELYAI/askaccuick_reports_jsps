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
	String recrName = request.getParameter("recrName");
	String recrId = request.getParameter("recrId");
	String action = request.getParameter("action");

	String query="", query1="", jquery="", cquery="";

	if(company == null || company.equals("null") || company.equals("")) { company=""; }

	if(company != null && !company.equals("null") &&  company.length()>0 ) { query = " and c.id="+company; jquery=" and j.id="+company;  cquery=" and e.id="+company; }
	if(recrId != null && !recrId.equals("") ) query1 = " and mhusers_id in ("+recrId+") " ;
	query =query.trim();
	
    System.out.println("query --> "+ query);
    System.out.println("jquery --> "+ jquery);

    SimpleDateFormat sdf= new SimpleDateFormat("yyyy-MM-dd");
	SimpleDateFormat sdf1 = new SimpleDateFormat("MM-dd-yyyy");
	SimpleDateFormat sdf2= new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

    if(date == null ) date = sdf1.format(new Date());;
    if(date == null || date.equals("null") || date.equals("")) date = sdf.format(new Date());

	if(date1 == null ) date1 = sdf1.format(new Date());;
    if(date1 == null || date1.equals("null") || date1.equals("")) date1 = sdf.format(new Date());


    DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null,ptst1=null,ptst3=null,ptst4=null, ptst5=null, ptst6=null, ptst7=null;
    ResultSet rs = null,rs1=null,rs2=null;
	ArrayList <String> users = new ArrayList<String>();
	CallableStatement cs = null;


    try{
        con = db.getConnection();
        ptst = con.prepareStatement("select count(contid) from contacts_activity a, employment e , company c , mhusers m where   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a.activity_dt))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a.activity_dt))) <= '"+date1+"' and a.contid=e.employment_id  and e.id=c.id and a.deleteflag=0 and m.mhusers_id=a.modifyby and a.modifyby=?   and activitytype=? "+query);

		ptst1 = con.prepareStatement("select mhusers_id, fullname, username from mhusers m , userpermissions u  where m.mhusers_id=u.userid and  deleteflag=0 and role in ('SM','RM','SD') "+ query1+"  order by fullname");
		//users.add("46,Manish Karani,mkarani");
		rs = ptst1.executeQuery();
		while(rs.next()) users.add(rs.getString(1)+","+rs.getString(2).replaceAll(","," ")+","+rs.getString(3));

		ptst6 = con.prepareStatement("select mhusers_id, fullname from mhusers m , userpermissions u  where m.mhusers_id=u.userid and  deleteflag=0 and role in ('SM','RM','SD')   order by fullname");

        PreparedStatement ptst2 =con.prepareStatement("select compname,id from company where deleteflag=0");
        rs2 =ptst2.executeQuery();


		ptst3 = con.prepareStatement("select count(reference) from jobs j , company c where CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and j.id=c.id and j.deleteflag=0 and j.jobaccountManager=? "+jquery);
		
		ptst4 = con.prepareStatement("select count(e.cid) from people p, employment e , company c where CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, p.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, p.dateenter))) <= '"+date1+"' and e.id=c.id  and  e.cid=p.cid and p.deleteflag=0 and p.enterby=? "+cquery);

    //System.out.println("select count(r.id) from  test.dbo.accopenresumes r , jobs j, company c where CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, r.modify_dt))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, r.modify_dt))) <= '"+date1+"' and r.jobid=j.reference and c.id=j.id and j.jobaccountManager=? and r.status=? "+jquery);

		ptst5 = con.prepareStatement("select count(r.id) from  test.dbo.accopenresumes r , jobs j, company c , test.dbo.accstatuslog a1 where a1.statusid= r.id and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) <= '"+date1+"' and r.jobid=j.reference and c.id=j.id and j.jobaccountManager=? and a1.status=? "+jquery);
	}catch(Exception e) {System.out.println(e); }

	ptst7 = con.prepareStatement("select sum(total_calls) from ringcentral_callreport where  userid=? and   CONVERT(DATE,  crdate) >= '"+date+"' and CONVERT(DATE,  crdate) < ='"+date1+"' ");

	SaveMsg("Accessed Sales Activity Summary Report Page");
%>

<script language='JavaScript'>


var dateFromJsp = '<%=date%>';
var date1FromJsp = '<%=date1%>';
var companyFromJsp = '<%=company%>';
var recrFromJsp = '<%=recr%>';
var recrIdFromJsp = '<%=recrId%>';
var recrNameFromJsp = '<%=recrName%>';

</script>
<script src="js/Contacts_Activity_Report_2.js?v=4"></script>
<link rel="stylesheet" href='assets/css/Contacts_Activity_Report_2.min.css?v=2'>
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
            <select type="text" id="recr" name="recr" class="form-control form-control-sm"  placeholder='Select the Account manager' multiple required>
			<option value="46">Manish Karani</option>
			<%
				rs =ptst6.executeQuery();
				while(rs.next()) out.println("<option value='"+ rs.getString(1)+"'>"+rs.getString(2).replaceAll(","," ")+"</option>");
			%>
			</select>
            <input type='hidden' name='recrName' id='recrName' value='<%=recrName%>'>
            <input type='hidden' name='recrId' id='recrId' value='<%=recrId%>'>
        </div>
        <div class="text-left mt-1" style="width: 100px; min-width: 100px; margin-right: 8px;">
            <button type="button" class="btn btn-info btn-sm" onclick='getData()'>Get Data</button>
        </div>
    </div>
    <div class='d-flex justify-content-end '>
        <a class='downloadExcel mr-2 btn btn-sm btn-outline-info float-right mb-2 ml-3' onclick='downloadExcel()'>
            Export to Excel
        </a>
    </div>
    </form>
	<% if(action != null && action.equals("Search") ) {  %>
    <div class="row m-0">
        <div class="col-12">
            <table width=100% cellspacing=0 cellpadding=0 class='table table-sm' id='myTable'>
            <thead>
            <tr height=30px><th align=left width=20% >Account Manager</th><th width=10% >Calls</th><th width=10% >Emails</th><th width=10% >Meetings</th><th width=10% >New Jobs</th><th width=15% >New Contacts</th><th width=15% >Client Submission</th><th width=10% >Interview</th><th width=10% >Offer</th></tr>
            </thead>
            <tbody>
            <%

                String userid="", calls="", meetings="" , jobs="" , contacts="", subs="", inter="", offer="", username="",fullname="",emails="";

               // rs = ptst1.executeQuery();
               // while(rs.next()){
                try{

					/*
                    for(String u : users) {

					userid=""; calls=""; meetings=""; jobs=""; contacts=""; subs=""; inter=""; offer=""; emails="";

					userid = u.split(",")[0].trim();
					username = u.split(",")[2].trim();
					fullname = u.split(",")[1].trim();
					System.out.println("userid -->"+ userid);
					System.out.println("username -->"+ username);
					System.out.println("fullname -->"+ fullname);
                    
					ptst.setString(1,userid);
					ptst.setString(2,"1");
					rs1 = ptst.executeQuery();
					if(rs1.next()) calls= rs1.getString(1);
					
					//ptst7.setString(1,userid); rs1 = ptst7.executeQuery(); 	if(rs1.next()) calls= rs1.getString(1);
					

					ptst.setString(1,userid);
					ptst.setString(2,"2");
					rs1 = ptst.executeQuery();
					if(rs1.next()) emails= rs1.getString(1);


					ptst.setString(1,userid);
					ptst.setString(2,"3");
					rs1 = ptst.executeQuery();
					if(rs1.next()) meetings= rs1.getString(1);

					
					ptst3.setString(1, username);
					rs1 = ptst3.executeQuery();
					if(rs1.next()) jobs = rs1.getString(1);

					ptst4.setString(1, username);
					rs1 = ptst4.executeQuery();
					if(rs1.next()) contacts = rs1.getString(1);

					ptst5.setString(1,username);
					ptst5.setString(2,"11");
					rs1 = ptst5.executeQuery();
					if(rs1.next()) subs= rs1.getString(1);

					ptst5.setString(1,username);
					ptst5.setString(2,"20");
					rs1 = ptst5.executeQuery();
					if(rs1.next()) inter= rs1.getString(1);

					ptst5.setString(1,username);
					ptst5.setString(2,"13");
					rs1 = ptst5.executeQuery();
					if(rs1.next()) offer= rs1.getString(1);

					try{
					ptst5.setString(1,username);
					ptst5.setString(2,"26");
					rs1 = ptst5.executeQuery();
					if(rs1.next()) offer= String.valueOf(Integer.parseInt(offer) + rs1.getInt(1));
					}catch(Exception e){System.out.println(e); }


                   out.println("<tr height=25px>");
				   out.println("<td class='candName' data-id='"+userid+ "' data-name='"+username+ "'><a class='link'>"+fullname+"<span class='table-expandable-arrow'></span></a></td>");
				   
				   out.println("<td><a class='link' onclick='openReport(\"Calls\", \""+userid+ "\", \""+username+ "\")'>"+replaceNull(calls)+"</a></td> <td><a class='link' onclick='openReport(\"Emails\", \""+userid+ "\", \""+username+ "\")'>"+replaceNull(emails)+"</a></td> <td><a class='link' onclick='openReport(\"Meetings\", \""+userid+ "\", \""+username+ "\")'>"+replaceNull(meetings)+"</a></td>");
				   out.println("<td><a class='link' onclick='openReport(\"New Jobs\", \""+userid+ "\", \""+username+ "\")'>"+replaceNull(jobs)+"</a></td> <td><a class='link' onclick='openReport(\"Contacts\", \""+userid+ "\", \""+username+ "\")'>"+replaceNull(contacts)+"</a></td> <td><a class='link' onclick='openReport(\"Client Submission\", \""+userid+ "\", \""+username+ "\")'>"+ replaceNull(subs) +"</a></td> <td><a class='link' onclick='openReport(\"Interview\", \""+userid+ "\", \""+username+ "\")'>"+ replaceNull(inter) +"</a></td><td><a class='link' onclick='openReport(\"Offer\", \""+userid+ "\", \""+username+ "\")'>"+replaceNull(offer)+"</a></td>");
				   out.println("</tr>");
				   out.println("<tr><td colspan=9 id='td"+userid+ "' class='text-center'></td></tr>");
                }
				*/

				cs = con.prepareCall("{CALL  dbo.usp_sales_activity_summary(?,?,?,?,?,?)}");
				cs.setString(1,recrId);  // recrid
				cs.setString(2,date);  // date1
				cs.setString(3, date1);  // date2
				cs.setString(4,company);  // company
				cs.setString(5,"");  // query
				cs.setString(6,"");  // query
				rs = cs.executeQuery();
				while(rs.next()) {

					userid=""; calls=""; meetings=""; jobs=""; contacts=""; subs=""; inter=""; offer=""; emails=""; username=""; fullname="";

					userid = rs.getString(1); username = rs.getString(2); fullname =rs.getString(3); calls = rs.getString(4); emails =rs.getString(5); meetings = rs.getString(6); jobs =rs.getString(7); contacts = rs.getString(8);
					subs =rs.getString(9); inter =rs.getString(10); offer =rs.getString(11);
						 out.println("<tr height=25px>");
				   out.println("<td class='candName' data-id='"+userid+ "' data-name='"+username+ "'><a class='link'>"+fullname+"<span class='table-expandable-arrow'></span></a></td>");
				   
				   out.println("<td><a class='link' onclick='openReport(\"Calls\", \""+userid+ "\", \""+username+ "\")'>"+replaceNull(calls)+"</a></td> <td><a class='link' onclick='openReport(\"Emails\", \""+userid+ "\", \""+username+ "\")'>"+replaceNull(emails)+"</a></td> <td><a class='link' onclick='openReport(\"Meetings\", \""+userid+ "\", \""+username+ "\")'>"+replaceNull(meetings)+"</a></td>");
				   out.println("<td><a class='link' onclick='openReport(\"New Jobs\", \""+userid+ "\", \""+username+ "\")'>"+replaceNull(jobs)+"</a></td> <td><a class='link' onclick='openReport(\"Contacts\", \""+userid+ "\", \""+username+ "\")'>"+replaceNull(contacts)+"</a></td> <td><a class='link' onclick='openReport(\"Client Submission\", \""+userid+ "\", \""+username+ "\")'>"+ replaceNull(subs) +"</a></td> <td><a class='link' onclick='openReport(\"Interview\", \""+userid+ "\", \""+username+ "\")'>"+ replaceNull(inter) +"</a></td><td><a class='link' onclick='openReport(\"Offer\", \""+userid+ "\", \""+username+ "\")'>"+replaceNull(offer)+"</a></td>");
				   out.println("</tr>");
				   out.println("<tr><td colspan=9 id='td"+userid+ "' class='text-center'></td></tr>");
				}

                }catch(Exception e){System.out.println(e); }

            %>
            </tbody>
            </table>
        </div>
    </div>
	<% } %>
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
		
		if(val == null || val.equals("null") || val.equals("Select an outcome") || val.equals("0")) val ="";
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