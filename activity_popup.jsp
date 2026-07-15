<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<%@include file="../../Log/Log.jsp"%>

<%
	String date =request.getParameter("date");
	String date1 =request.getParameter("date1");
	String company = request.getParameter("company");
	String compid = request.getParameter("compid");
	String recr = request.getParameter("recr");
	String acttype = request.getParameter("acttype");

	String query="";

	if(company == null || company.equals("null")) company="";
	if(compid == null || compid.equals("null")) compid="";
	if(recr == null || recr.equals("null")) recr="";
	if(acttype == null || acttype.equals("null")) acttype="";

	if(compid != null && !compid.equals("null") &&  compid.length()>0 ) query = " and c.id="+compid;
	if(recr != null && recr.length()>0 ) query += " and a.modifyby="+recr;

	if(acttype != null && !acttype.equals("")) query += " and a.activitytype="+acttype;

	query =query.trim();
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


    try{
        con = db.getConnection();
        ptst = con.prepareStatement("select contid, contname, compname, activitytype, outcome, activity_dt, descr,  m.fullname, activityid from contacts_activity a, employment e , company c , mhusers m where   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a.activity_dt))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a.activity_dt))) <= '"+date1+"' and a.contid=e.employment_id  and e.id=c.id and a.deleteflag=0 and m.mhusers_id=a.modifyby "+query+"  order by a.activity_dt desc");

		

	}catch(Exception e){System.out.println(e); }
		
	SaveMsg("Accessed Sales Activity  Summary Popup Report Page");

%>
<html>
<head>
<link rel="stylesheet" href="../../bs4/css/bootstrap.min.css">
<script src="../../bs4/jquery.min.js"></script>
<script src="../../bs4/js/bootstrap.bundle.min.js"></script>

<style>
	::-webkit-scrollbar {width: 10px;height: 10px}
	::-webkit-scrollbar-thumb {border: 3px solid rgba(0, 0, 0, 0);background-color: #9DAABF;background-clip: padding-box;border-radius: 80px}
	::-webkit-scrollbar-thumb:hover {background-color: #27303E}* {scrollbar-color: light;scrollbar-width: thin}
	.comments {
		max-width: 400px !important;
	}
	.stringData {
		overflow: hidden;
		text-overflow: ellipsis;
		display: -webkit-box;
		-webkit-line-clamp: 2;
		-webkit-box-orient: vertical;
	}
	.showMoreText {
		cursor: pointer;
	}
	.htmlData {
		height: 300px;
		overflow-y: auto;
		border: 1px solid #eee;
		padding: 8px;
	}
	.checkToHide, #btnDelete, #btnMerge{
		display: none;
	}
	.btn.disabled, .btn:disabled {
		cursor: not-allowed;
	}
</style>
<script>
var actTypeUrlParam = '<%=acttype%>';
</script>
<script src="../js/activity_popup.js?v=10"></script>
</head>
<body>
	<div class='d-flex justify-content-start'>
		<button class='btn btn-sm btn-outline-primary mr-3 mb-2' id="btnMerge" disabled onclick="mergeActivities()">Merge</button>
		<button class='btn btn-sm btn-outline-primary mr-3 mb-2' id="btnDelete" disabled onclick="deleteActivities()">Delete</button>
	</div>
	<table width=100% cellspacing=0 cellpadding=0 class='table table-sm' id='myTable'>
		<thead>
		<tr height=30px><th align=left width=12% >Contact Name</th><th width=15% > Company</th><th width=10% >Activity</th><th align=left width=10% >Outcome</th><th width=10% >Date</th><th>Comments</th><th width=10% >Recruiter</th></tr>
		</thead>
		<tbody>
		<%
			try{
				String actionType = "";
				rs = ptst.executeQuery();
				while(rs.next()){
					actionType = "";
					if( acttype.equals("2")){
						actionType = "email";
					}

					out.println("<tr height=25px><td><div class='form-check'><label class='form-check-label' for='activityId_"+rs.getString(9)+"'><input type='checkbox' class='form-check-input activityCheckBox' id='activityId_"+rs.getString(9)+"' name='activityId_"+rs.getString(9)+"' value='"+rs.getString(9)+"'>"+rs.getString(2)+"</label></div></td> <td>"+rs.getString(3)+"</td> <td>"+getActivity(rs.getString(4))+"</td> <td>"+replaceNull(rs.getString(5))+"</td> <td>"+sdf1.format(sdf2.parse(rs.getString(6)))+"</td> <td class='comments "+actionType+"'>"+rs.getString(7)+"</td> <td>"+rs.getString(8).replaceAll(","," ")+"</td></tr>");
				}
		
			}catch(Exception e){System.out.println(e); }

		%>
		</tbody>
	</table>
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