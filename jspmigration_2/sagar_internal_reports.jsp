<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<%@include file="../clientids.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
<title>Sagar Internal Reports</title>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="X-UA-Compatible" content="ie=edge">

<link rel="stylesheet" href="../bs4/css/bootstrap.min.css">
<script src="../bs4/jquery.min.js"></script>
<script src="../bs4/js/bootstrap.bundle.min.js"></script>

<link rel="stylesheet" href="../bs4/jquery-ui/jquery-ui.min.css">
<script src="../bs4/jquery-ui/jquery-ui.min.js"></script>

<script type="text/javascript" src="excel1/shim.min.js"></script>

<script type="text/javascript" src="excel1/xlsx.full.min.js"></script>

<script type="text/javascript" src="excel1/Blob.js"></script>
<script type="text/javascript" src="excel1/FileSaver.js"></script>

<script src="../bs4/plugin/tokenize2.min.js"></script>
<link rel="stylesheet" href="../bs4/plugin/tokenize2.css">

<%

System.out.println("start internal report --> "+ new Date());

SimpleDateFormat sdf = new SimpleDateFormat("MM-dd-yyyy");
String Username = (String)session.getAttribute("Username");
String clientids ="", query="";

String date = request.getParameter("date");
String date1 = request.getParameter("date1");
String billRate = request.getParameter("billRate");
String clients = request.getParameter("clients");
String sortBy = request.getParameter("sortBy");

if(sortBy == null || sortBy.equals("sortBy")) sortBy ="1";

if(billRate == null || billRate.equals("null")) billRate="4";

if(billRate != null && billRate.equals("1")) query =" and JobContTargBill >= 50 ";
else query="";

String openTag = "<button type='button' class='btn btn-sm btn-link'>";
String closeTag = "</button>";

if(date == null ) date="01-01-2023";
if(date1 == null ) date1=sdf.format(new Date());

if(Username != null) clientids = getClientids(Username);

String jquery = " j.deleteflag=0 and j.status != '0: Canceled'  and  j.notworking !=1 and j.status != 'Pipeline'";

if(Username ==null || Username.equals("Jvish") || Username.equals("Mvali") || Username.equals("Mkarani") || Username.equals("Adityak") || Username.equals("Tfitch")) clientids = getClientids("Jvish"); //"9399,3146,12338,12812,11680,10276,9626,9957,12150,12934,9453,10812,12956,12361,12984,12152,12343,12348,12520,12349,11866,12470,12502,11358,11936,12335,11356,11617,13110,11037,13144,13008,12613,12000,11659";

DataBase db = DataBase.getInstance();
	Connection con = null;
	ResultSet rs = null,rs1=null;
	PreparedStatement ptst= null, ptst1=null, ptst2=null, ptst2_1=null, ptst3=null, ptst4=null, ptst5=null, ptst6=null, ptst7=null;
	CallableStatement cs = null;

	try{

			con = db.getConnection();
			ptst = con.prepareStatement("select id, compname from company where id in ("+clientids+") order by compname ");
		/*	ptst1 = con.prepareStatement("select count(reference) from jobs where deleteflag=0 and status != '0: Canceled' and id=? and year(dateenter)=2021 and JobContTargBill >= 50 ");
			ptst2 = con.prepareStatement("select count(statusid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1 where j.deleteflag=0 and j.status != '0: Canceled' and j.reference=a.jobid and a.id=a1.statusid and j.id=? and a1.status=? and  year(dateenter)=2021 and JobContTargBill >= 50 ");

			ptst3 =  con.prepareStatement("select count(distinct reference)   from   jobs   where deleteflag=0 and status != '0: Canceled' and id=? and year(dateenter)=2021 and JobContTargBill >= 50  and reference not in(select jobid from  test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where a.id=a1.statusid and j.deleteflag=0  and j.reference=a.jobid and j.id=?  and year(dateenter)=2021 and JobContTargBill >= 50 and  a1.status in (11,13,14,19,20,26,17) ) ");
			*/

			ptst1 = con.prepareStatement("select count(reference) from jobs j WITH (NOLOCK) where "+jquery+" and id=? and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) <= '"+date1+"'  "+query);

			ptst2 = con.prepareStatement("select count(statusid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1 WITH (NOLOCK) where "+jquery+" and j.reference=a.jobid and a.id=a1.statusid and j.id=? and a1.status=? and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) <= '"+date1+"'  "+query);

			if(sortBy.equals("2")) ptst2 = con.prepareStatement("select count(statusid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1 WITH (NOLOCK) where "+jquery+" and j.reference=a.jobid and a.id=a1.statusid and j.id=? and a1.status=? and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, status_dt))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, status_dt))) <= '"+date1+"'  "+query);

			ptst3 =  con.prepareStatement("select count(distinct reference)   from   jobs j WITH (NOLOCK)  where "+jquery+" and id=? and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) <= '"+date1+"' "+query+"  and reference not in(select jobid from  test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j WITH (NOLOCK) where a.id=a1.statusid and "+jquery+" and j.reference=a.jobid and j.id=?   and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) <= '"+date1+"' "+query+" and  a1.status in (11,13,14,19,20,26,17) ) ");

			if(sortBy.equals("2")) {
				openTag = "<span>";
				closeTag = "</span>";
			}
			

	}catch(Exception e){System.out.println(e); }


%>

	<script>
		var clientsFromURL = '<%=clients%>';
		var date = "<%=date%>";
		var date1 = "<%=date1%>";
		var billRate = '<%=billRate%>';
		var sortBy = '<%=sortBy%>';
	</script>
<link href="assets/css/sagar_internal_reports.min.css?v=1" rel="stylesheet">
<script src="assets/js/sagar_internal_reports.js?v=4"></script>
	
</head>
<body>
	<div class="modal" id="candidateList">
		<div class="modal-dialog modal-xl">
			<div class="modal-content">

			<div class="modal-header">
				<h5 class="modal-title">Analysis Report</h5>
				<button type="button" class="close" data-dismiss="modal">&times;</button>
			</div>

			<div class="modal-body">
				<iframe src='' class='candidateListIframe' id='candidateListIframe' style='display: block'></iframe>
				<div class="spinner-border text-info" id='candidateListSpin'></div>
			</div>

			<div class="modal-footer">
				<button type="button" class="btn btn-danger" data-dismiss="modal">Close</button>
			</div>

			</div>
		</div>
	</div>
	<div class="loader">
        <div class="spinner-border text-info"></div>
    </div>
    <div class="container-fluid mt-2 px-0">
		<div class="d-flex justify-content-center mt-3">
			<div style="width:95%" id="table_content">
				<div class="d-flex justify-content-end">
					<div class='form-inline d-flex justify-content-center'>

					<label for="date" class="ml-3 mb-0">Clients :</label>

						<select class="form-control form-control-sm" id="clients" name='clients' multiple>
							<%-- <%
								rs =ptst.executeQuery();
								while(rs.next()) out.println("<option value='"+rs.getString(1)+"' >"+ rs.getString(2)+"</option>");
							%> --%>

							<option value="9399">Accenture</option>
							<option value="3146">Adobe Systems</option>
							<option value="12544">American Home Shield</option>
							<option value="11037">Alcon </option>
							<option value="12338">Alight</option>
							<option value="10852">Alnylam Pharmaceuticals</option>
							<option value="13257">American Airlines </option>
							<option value="13654">American Express Limited </option>
							<option value="13198">AmerisourceBergen Corporation</option>
							<option value="11680">AON Global</option>
							<option value="10276">Apple Inc.</option>
							<option value="9626">ATT</option>
							<option value="12363">Audible, Inc</option>
							<option value="13537">Blue Cross Blue Shield - Arizona</option>
							<option value="13356">Blue Cross Blue Shield of North Carolina</option>
							<option value="13680">Blue Cross Blue Shield - South Carolina</option>
							<option value="9961">Blue Cross Blue Shield - TN</option>
							<option value="13264">Blue Origin</option>
							<option value="13100">Bristol Myers Squibb</option>
							<option value="13525">BMW</option>
							<option value="9743">CGI</option>
							<option value="10898">Charles Schwab</option>
							<option value="13410">Cigna</option>
							<option value="13609">Cigna IT</option>
							<option value="9957">Citizens Financial Group Inc</option>
							<option value="12366">Coca-Cola </option>
							<option value="12235">Cox Automotive</option>
							<option value="790">Cox Communications, Inc.</option>
							<option value="793">Cox Enterprises, Inc.</option>
							<option value="13295">Common Wealth of Mass</option>
							<option value="10061">Cummins</option>
							<option value="3404">CVS Health</option>
							<option value="13303">Diebold</option>
							<option value="12150">Dolby Laboratories</option>
							<option value="9453">GCPS Transportation</option>
							<option value="1020">Equifax, Inc.</option>
							<option value="12356">Expedia Inc</option>
							<option value="10655">Foundation Medicine, Inc.</option>
							<option value="1240">Global Payments</option>
							<option value="10583">Harvard University</option>
							<option value="11702">Health Care Service Corporation (HCSC)</option>
							<option value="12141">Intel </option>
							<option value="1508">Intuit </option>
							<option value="12488">KeySight</option>
							<option value="1588">Kimberly Clark Corp</option>
							<option value="13404">Lotte Biologics</option>
							<option value="13702">Lonza</option>
							<option value="13116">Maximus</option>
							<option value="11878">Marsh and McLennan Companies</option>
							<option value="13276">Mizuho</option>
							<option value="13260">Morgan Stanley IT</option>
							<option value="13226">Morgan Stanley Non-IT</option>
							<option value="12368">NBC Universal</option>
							<option value="13682">NCR ATLEOS</option>
							<option value="13683">NCR VOYIX</option>
							<option value="13228">Nordstrom</option>
							<option value="13239">OCD - Ortho Clinical Diagnostics</option>
							<option value="13249">Phillips 66</option>
							<option value="13268">Pinterest</option>
							<option value="13548">Principal Financial Group</option>

							<option value="13273">Pure Storage</option>

							<option value="13258">Samsung</option>
							<option value="2379">Schlumberger</option>
							<option value="12380">Sedgwick</option>
							<option value="12348">Servicenow</option>
							<option value="13701">Signify Health </option>
							<option value="13241">Silicon Valley Bank</option>
							<option value="13272">Snapchat</option>
							<option value="3443">Southern Glazers Wine Spirits</option>
							<option value="11866">Sony Playstation</option>
							<option value="12000">Southern California Edison </option>
							<option value="12470">Square - Block</option>
							<option value="12349">Stanford University</option>
							<option value="10459">State Street</option>
							<option value="13671">State of Arizona</option>
							<option value="13801">Stellantis</option>
							<option value="2612">Synovus Financial Corp</option>
							<option value="13142">Terminix</option>
							<option value="13450">TJ Maxx</option>
							<option value="12502">TMobile</option>
							<option value="2584">Truist</option>
							<option value="13230">UCB</option>
							<option value="2800">UNISYS Corp</option>
							<option value="12112">University of New Hampshire</option>
							<option value="11493">Waste Management</option>
							<option value="12335">Westrock</option>
							<option value="11356">Workday</option>
							<option value="11617">Willis Towers Watson </option>
							<option value="13252">Yahoo</option>
							<option value="13715">Yum Brands</option>
							<option value="13703">Zebra Technologies</option>
						</select>

						<label for="date" class="ml-3 mb-0">From :</label>
						<div class="" style='width: 165px;max-width: 200px;display: inline-flex;'>
							<input type="text" id="date" name="date" class="form-control form-control-sm" required style='width: 75%'>
						</div>
						<label for="date1" class="mb-0">To :</label>
						<div class="" style='width: 165px;max-width: 200px;display: inline-flex;'>
							<input type="text" id="date1" name="date1" class="form-control form-control-sm" required style='width: 75%'>
						</div>
						<label for="date1" class="mb-0">Billrate :</label>
						<div id="billRateBody" class="" style='width: 165px;max-width: 200px;display: inline-flex;'>
							<select class="form-control form-control-sm" id="billRate" name='billRate'>
								<option value="">All</option>
								<option value="1">Above $50</option>
							</select>
						</div>
						<label for="sortBy" class="mb-0">Sort By :</label>
						<div style='width: 165px;max-width: 200px;display: inline-flex;'>
							<select id="sortBy" name="sortBy" class="form-control form-control-sm mr-1 analysisPerf" required >
								<option value="1">By Jobs Open Date</option>
								<option value="2">By Activity Date</option>
							</select>
						</div>

						<button type="submit" class="btn btn-info btn-sm ml-3" style="height: 30px;" onclick='sendData()'>Get Data</button>
						<a class='downloadExcel mr-2 btn btn-sm btn-outline-info float-right mb-2 ml-3' onclick='downloadExcel()'>
							Export to Excel
						</a>
					</div> 
				</div>
				<table class='table table-sm table-hover mr-5' id='internalReport'>
				<thead>
					<tr height=30>
						<th>Company</th>
						<th>New Req</th>
						<th># 0 Subs</th>
						<th># Submission</th>
						<th># Shortlist</th>
						<th># Interview</th>
						
						<th># Offers</th>
						<th># Starts</th>
						<th># Bad Delivery</th>
						<th># Back Out</th>
						
					</tr>
				</thead>
				<tbody>
				<%-- <button type='button' class='btn btn-sm btn-link'> --%>
				<%
				if(clients != null ) {
					List <String> list = new ArrayList<String>();
					if(billRate == null || billRate.equals("null") || billRate.equals("")  || billRate.equals("4")) billRate ="0";

					String compid="", compname="";
					int totreq=0, totsh=0,totsub=0,totint=0,offcount=0, totoff=0, totstart=0, totzerosub=0, totintphone=0 , totfilled=0, totbad=0,totback=0;
					int jobs=0 , jobswithsubs=0, subs=0, sh=0, intv=0 , offer=0, starts=0, bad=0, backout=0 , intbackout=0, subs1=0;;

					cs = con.prepareCall("{CALL dbo.usp_internalreports_all(?,?,?,?,?)}");
					if(sortBy != null && sortBy.equals("2")) cs = con.prepareCall("{CALL usp_internalreports_all_activitydt(?,?,?,?,?)}");
			cs.setString(1,clients);  // daysback
			cs.setString(2,billRate);  // billrate
			cs.setString(3,"0");  // jobcatf
			cs.setString(4,date);  // fromdate
			cs.setString(5,date1);  // todate
			rs = cs.executeQuery();
			while(rs.next()) list.add(rs.getString(1)+"~"+rs.getString(2)+"~"+rs.getString(3)+"~"+rs.getString(4)+"~"+rs.getString(5)+"~"+rs.getString(6)+"~"+rs.getString(7)+"~"+rs.getString(8)+"~"+rs.getString(9)+"~"+rs.getString(10)+"~"+rs.getString(11)+"~"+rs.getString(12));

			for(String c: clients.split(",")){
						jobs=0 ; jobswithsubs=0; subs=0; sh=0; intv=0; offcount=0; starts=0; bad=0; backout=0; intbackout=0; subs1=0;
				compid  = getCol2(list,c,0);
				compname  = getCol2(list,c,1);
				jobs =  getCol(list,c,2);
				jobswithsubs = getCol(list,c,3);
				subs = getCol(list,c,4);
				sh = getCol(list,c,5);
				intv = getCol(list,c,6);
				intbackout = getCol(list,c,7);
				offcount = getCol(list,c,8);
				bad = getCol(list,c,9);
				backout = getCol(list,c,10);
				starts = getCol(list,c,11);

				if(sortBy != null && sortBy.equals("2")) subs1 = getCol(list,c,12);

				if(compid.equals("")) {
					 ptst =  con.prepareStatement("select id, compname from company where id ="+c);
					 rs =ptst.executeQuery(); if(rs.next()) compid =rs.getString(1); compname = rs.getString(2);
				}

						out.println("<tr height=25>");
						out.println("<td nowrap class='companyName' data-companyid='"+compid+"'>&nbsp;"+compname+"</td>");
						out.println("<td align=center><button type='button' class='btn btn-sm btn-link'>" +jobs+"</button></td>"); totreq += jobs; 
						if(sortBy != null && sortBy.equals("2")) { out.println("<td align=center><button type='button' class='btn btn-sm btn-link'>" + (jobs-subs1)+"</button></td>");  totzerosub += (jobs-subs1); }
							else {
								out.println("<td align=center><button type='button' class='btn btn-sm btn-link'>" + (jobs-jobswithsubs)+"</button></td>"); totzerosub += (jobs-jobswithsubs);
							}
						out.println("<td align=center>"+ openTag +subs+closeTag+"</td>"); totsub += subs;
						out.println("<td align=center>"+ openTag +sh+closeTag+"</td>"); totsh +=sh;
						out.println("<td align=center>"+ openTag +intv+closeTag+"</td>"); totint += intv;
						out.println("<td align=center>"+ openTag +offcount+"</spancloseTag+>"); totoff += offcount;
						out.println("<td align=center>"+ openTag +starts+closeTag+"</td>"); totstart +=starts;
						out.println("<td align=center>"+ openTag +bad+closeTag+"</td>");  totbad +=bad;
						out.println("<td align=center>"+ openTag +backout+closeTag+"</td>"); totback += backout; 
						out.println("</tr>");

			}

/*
					if(clients != null && !clients.equals("")) ptst =  con.prepareStatement("select id, compname from company where id in ("+clients+") order by compname ");

					rs = ptst.executeQuery();
					while(rs.next()) {
						compid =rs.getString(1);
						out.println("<tr height=25>");
						out.println("<td nowrap class='companyName' data-companyid='"+compid+"'>&nbsp;"+rs.getString(2)+"</td>");
						
						ptst1.setString(1,compid);
						rs1 = ptst1.executeQuery();
						if(rs1.next()) {out.println("<td align=center><button type='button' class='btn btn-sm btn-link'>" +rs1.getString(1)+"</button></td>"); totreq += rs1.getInt(1); } else out.println("<td></td>");

						ptst3.setString(1,compid);
						ptst3.setString(2,compid);
						rs1 = ptst3.executeQuery();
						if(rs1.next()) {out.println("<td align=center><button type='button' class='btn btn-sm btn-link'>" +rs1.getString(1)+"</button></td>"); totzerosub += rs1.getInt(1); } else out.println("<td></td>");

						
						ptst2.setString(1,compid);
						ptst2.setString(2,"11");
						rs1 = ptst2.executeQuery();
						if(rs1.next()) {out.println("<td align=center>"+ openTag +rs1.getString(1)+closeTag+"</td>"); totsub += rs1.getInt(1); } else out.println("<td></td>");

						
						ptst2.setString(1,compid);
						ptst2.setString(2,"14");
						rs1 = ptst2.executeQuery();
						if(rs1.next()) {out.println("<td align=center>"+ openTag +rs1.getString(1)+closeTag+"</td>"); totsh += rs1.getInt(1); } else out.println("<td></td>");

						ptst2.setString(1,compid);
						ptst2.setString(2,"20");
						rs1 = ptst2.executeQuery();
						if(rs1.next()) {out.println("<td align=center>"+ openTag +rs1.getString(1)+closeTag+"</td>"); totint += rs1.getInt(1); } else out.println("<td></td>");

						
						ptst2.setString(1,compid);
						ptst2.setString(2,"13");
						rs1 = ptst2.executeQuery();
						if(rs1.next()) offcount = rs1.getInt(1);

						ptst2.setString(1,compid);
						ptst2.setString(2,"26");
						rs1 = ptst2.executeQuery();
						if(rs1.next()) offcount += rs1.getInt(1);

						out.println("<td align=center>"+ openTag +offcount+"</spancloseTag+>"); totoff += offcount;

						ptst2.setString(1,compid);
						ptst2.setString(2,"23");
						rs1 = ptst2.executeQuery();
						if(rs1.next()) {out.println("<td align=center>"+ openTag +rs1.getString(1)+closeTag+"</td>"); totstart += rs1.getInt(1); } else out.println("<td></td>");

						ptst2.setString(1,compid);
						ptst2.setString(2,"16");
						rs1 = ptst2.executeQuery();
						if(rs1.next()) {out.println("<td align=center>"+ openTag +rs1.getString(1)+closeTag+"</td>"); totbad += rs1.getInt(1); } else out.println("<td></td>");

						ptst2.setString(1,compid);
						ptst2.setString(2,"29");
						rs1 = ptst2.executeQuery();
						if(rs1.next()) {out.println("<td align=center>"+ openTag +rs1.getString(1)+closeTag+"</td>"); totback += rs1.getInt(1); } else out.println("<td></td>");
						
						
						out.println("</tr>");
						
					}*/
					out.println("<tr><td></td><td align=center>"+totreq+"</td><td align=center>"+ totzerosub+"</td><td align=center>"+totsub+"</td><td align=center>"+totsh+"</td><td align=center>"+totint+"</td><td align=center>"+totoff+"</td><td align=center>"+totstart+"</td><td align=center>"+totbad+"</td><td align=center>"+totback+"</td></tr>");
					} // end if clients
					System.out.println("end internal report --> "+ new Date());
				%>
				</tbody>
				</table>
			</div>
		</div>
	</div>
</body>
</html>

<%!
public int getCol(List <String> list , String compid, int col)
{
	int value=0;
		for(String l : list){
			if(l.split("~")[0].equals(compid)){
				try{
				if(l.split("~")[col] != null && !l.split("~")[col].equals("null") ) {  value += Integer.parseInt(l.split("~")[col]);  }
				}catch(Exception e){System.out.println(e); }
			}// end if
		}// end for
		
	return value;
}

public String getCol2(List <String> list , String compid, int col)
{
	String value="";
		for(String l : list){
			if(l.split("~")[0].equals(compid)){
				try{
				if(l.split("~")[col] != null && !l.split("~")[col].equals("null") ) {  value = l.split("~")[col]; break; }
				}catch(Exception e){System.out.println(e); }
			}// end if
		}// end for
		
	return value;
}
%>