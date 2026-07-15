<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<%@include file="../status.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="X-UA-Compatible" content="ie=edge">

<link rel="stylesheet" href="../bs4/css/bootstrap.min.css">
<script src="../bs4/jquery.min.js"></script>
<script src="../bs4/js/bootstrap.bundle.min.js"></script>

<link rel="stylesheet" href="../bs4/jquery-ui/jquery-ui.min.css">
<script src="../bs4/jquery-ui/jquery-ui.min.js"></script>

    <script type="text/javascript" src="./excel1/shim.min.js"></script>

	<script type="text/javascript" src="./excel1/xlsx.full.min.js"></script>

	<script type="text/javascript" src="./excel1/Blob.js"></script>
	<script type="text/javascript" src="./excel1/FileSaver.js"></script>

<%




	SimpleDateFormat sdf= new SimpleDateFormat("yyyy-MM-dd");
	SimpleDateFormat sdf1 = new SimpleDateFormat("MM-dd-yyyy");
	SimpleDateFormat sdf2= new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

	DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null,ptst1=null,ptst2=null, ptst2_1=null,ptst3=null,ptst4=null, ptst5=null,ptst6=null,ptst7=null,ptst8=null;
    ResultSet rs = null,rs1=null,rs2=null;

	String company = request.getParameter("company");
	String compName = request.getParameter("compName");
	String date=request.getParameter("date");
	String date1=request.getParameter("date1");
	
	if(company == null ) company="";
	if(compName == null ) compName="";
	if(date == null ) date="01-01-2020";
	if(date1 == null ) date1="04-30-2020";

	String mergeids="";
	int offcount=0;

	String query = " j.deleteflag=0 and j.status != '0: Canceled'  and  j.notworking !=1 and j.status != 'Pipeline'";

    try{
        con = db.getConnection();
		//ptst = con.prepareStatement("select j.dateenter, req_number, reference, job_title, status,positions, jcodes_id, compname,jobscounselor, jobscity,jobsstate,jobdirecthire,jobconttargbill from jobs j , company c  where j.id=? and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' order by dateenter desc");

		ptst = con.prepareStatement("select count(reference) from jobs j , company c  where "+query+"  and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");

		ptst1 = con.prepareStatement("select sum(positions) from jobs j , company c  where "+query+" and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");

		//ptst2 = con.prepareStatement("select count(reference) from jobs j , company c  where j.deleteflag=0 and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and j.status=? ");
//System.out.println("select count(a.reference) from activity a , jobs j where j.deleteflag=0 and j.reference =a.reference and j.id="+company+ "  and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a.dateenter))) <= '"+date1+"' and  activity =? ");
		ptst2 = con.prepareStatement("select count(distinct a.reference) from activity a , jobs j where "+query+" and  j.reference =a.reference and j.id="+company+ "  and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a.dateenter))) <= '"+date1+"' and  activity =? ");
		
		ptst2_1 = con.prepareStatement("select count(distinct a.reference) from activity a , jobs j where j.deleteflag=0 and   j.status != '0: Canceled'  and  j.notworking !=1  and j.status != 'Pipeline' and  j.reference =a.reference and j.id="+company+ "  and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a.dateenter))) <= '"+date1+"' and  activity =? ");
		

		//1sub
		ptst3 = con.prepareStatement("select jobid  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where "+query+"  and  j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) >= '"+date +"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 group by jobid having count(jobid)=1 ");

		// 2+ subs
		ptst4 = con.prepareStatement("select jobid  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where   "+query+"  and  j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) >= '"+date +"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 group by jobid having count(jobid)>=2 ");

		// zero subs
		ptst5 = con.prepareStatement("select ( select count(distinct a.jobid)  from  test.dbo.accopenresumes a , jobs j  where "+query+"  and j.reference=a.jobid and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ) - (select count(distinct jobid) from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where"+query+"  and j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and  a1.status in (11,13,14,19,20,26,17) and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"') ");

		//System.out.println("select count(distinct a.jobid)  from  test.dbo.accopenresumes a , jobs j  where  j.deleteflag=0 and j.reference=a.jobid and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and jobid not in(select distinct jobid from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where j.deleteflag=0 and j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and  a1.status=11 and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"')");

		
		// total subs , total interviews , interview backouts, offer, offerbackout

		ptst6 = con.prepareStatement("select count(jobid) from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where j.reference=a.jobid and "+query+" and a1.statusid=a.id and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) <= '"+date1+"' and a1.status=?");

		ptst7 = con.prepareStatement("select count(distinct jobid) from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where j.reference=a.jobid and "+query+" and a1.statusid=a.id and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) <= '"+date1+"' and a1.status in (23)");

		ptst8 = con.prepareStatement("select count(reference) from jobs j , company c  where j.deleteflag=0   and j.notworking=1 and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");



        
	}catch(Exception e){System.out.println(e); }
%>
<script>

    function downloadExcel(type, fn, dl) {
        
        let compName = '<%=compName%>_Analysis';

        var elt = document.getElementById('sagar_jobs');
        var wb = XLSX.utils.table_to_book(elt, { sheet: "Sheet JS", raw : true });
        
        return dl ?
            XLSX.write(wb, { bookType: type, bookSST: true, type: 'base64' }) :
            XLSX.writeFile(wb, fn || (compName +'.' + (type || 'xlsx')));
    }
	function openReport(val){
		switch(val) {
			case 'jobsOpened':
				window.parent.openAnalysisReport('analysis_jobs_open', '<%=company%>', '<%=date%>', '<%=date1%>', 'Jobs Opened')
				break;
			case 'noOfPositions':
				break;
			case 'jobsCancelled':
				window.parent.openAnalysisReport('analysis_jobs_cancelled_1', '<%=company%>', '<%=date%>', '<%=date1%>', 'Jobs Cancelled')
				break;
			case 'zeroSubs':
				window.parent.openAnalysisReport('analysis_zero_subs', '<%=company%>', '<%=date%>', '<%=date1%>', 'Jobs with 0 subs')
				break;
			case 'jobsnotworking':
				window.parent.openAnalysisReport('perform_jobs_notworking', '<%=company%>', '<%=date%>', '<%=date1%>', 'Jobs NotWorking')
				break;

			case 'oneSub':
				window.parent.openAnalysisReport('analysis_one_subs', '<%=company%>', '<%=date%>', '<%=date1%>', 'Jobs with 1 subs')
				break;
			case 'twoSubs':
				window.parent.openAnalysisReport('analysis_two_subs', '<%=company%>', '<%=date%>', '<%=date1%>', 'Jobs with 2+ subs')
				break;
			case 'totalSubs':
				window.parent.openAnalysisReport('analysis_submission_1', '<%=company%>', '<%=date%>', '<%=date1%>', 'Total Subs')
				break;
			case 'shortlist':
				window.parent.openAnalysisReport('analysis_shortlist_1', '<%=company%>', '<%=date%>', '<%=date1%>', 'Shortlist')
				break;
			case 'interviews':
				window.parent.openAnalysisReport('analysis_interview_1', '<%=company%>', '<%=date%>', '<%=date1%>', 'Interviews')
				break;
			case 'interviewBackout':
				window.parent.openAnalysisReport('analysis_interview_backout_1', '<%=company%>', '<%=date%>', '<%=date1%>', 'Interview Backout')
				break;
			case 'offers':
				window.parent.openAnalysisReport('analysis_offers_1', '<%=company%>', '<%=date%>', '<%=date1%>', 'Offers')
				break;
			case 'offersBackout':
				window.parent.openAnalysisReport('analysis_offers_backout_1', '<%=company%>', '<%=date%>', '<%=date1%>', 'Offers Backout')
				break;
			case 'starts':
				window.parent.openAnalysisReport('analysis_starts_1', '<%=company%>', '<%=date%>', '<%=date1%>', 'Starts')
				break;
			case 'jobsFilled':
				window.parent.openAnalysisReport('analysis_jobs_filled_1', '<%=company%>', '<%=date%>', '<%=date1%>', 'jobsFilled')
				break;
			case 'askFilled':
				window.parent.openAnalysisReport('analysis_ask_filled_1', '<%=company%>', '<%=date%>', '<%=date1%>', 'jobsFilled')
				break;
			default:
				// code block
		}
	}
	

</script>
<style>
	::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-thumb{border:3px solid rgba(0,0,0,0);background-color:#9DAABF;background-clip:padding-box;border-radius:80px}::-webkit-scrollbar-thumb:hover{background-color:#27303E}*{scrollbar-color: light;scrollbar-width: thin}
	a.link {
		color: #007bff !important;
		cursor: pointer !important;
	}
	a.link:hover {
		text-decoration: underline !important;
	}
	#sagar_jobs tr:nth-of-type(odd) {
		background-color: rgba(0,0,0,.05);
	}
	#sagar_jobs > .row:nth-of-type(odd) {
		border-top: 1px solid #dee2e6;
		border-bottom: 1px solid #dee2e6;
	}
	tr td:first-child{
		font-weight: 700!important;
	}
	tr:last-child{
		border-bottom: 1px solid #dee2e6;
	}
</style>
<body>
   <div class='container-fluid px-5 py-3'>
	<div class='analysis' style='width: 100%'>
		<a class='downloadExcel mr-2 btn btn-sm btn-outline-info float-right mb-2' onclick='downloadExcel()'>
			Export to Excel
		</a>
	</div>
	<div class='d-flex justify-content-center my-3'>
		<% if(company != null && !company.equals("") ) { %>

				<table style='width: 500px;' id='sagar_jobs' class="table">
			
				<%
					int count=0, zerosubs=0 , badcount=0;

					//System.out.println("satrt --> "+ new Date());

					//out.println("<div class='row mx-0 my-1'><div class='col-9 font-weight-bold py-1'>Jobs Opened</div>");
					//	rs =ptst.executeQuery();
					//	if(rs.next()) out.println("<div class='col-3 py-1 text-center'><a class='link' onclick='openReport(\"jobsOpened\")'>"+rs.getString(1)+"</a></div>"); else out.println("<div class='col-3 py-1'></div>");
					//out.println("</div>");


					out.println("<tr><td class='py-1'>Jobs Opened</td>");
						rs =ptst.executeQuery();
						if(rs.next()) out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"jobsOpened\")'>"+rs.getString(1)+"</a></td>"); else out.println("<td class='py-1'></td>");
					//out.println("<div class='col-12 row mx-0 my-1 no-gutters'><td class='py-1'>Jobs Opened</div></td>");
					out.println("</tr>");

					//System.out.println("satrt1 --> "+ new Date());

						out.println("<tr><td class='py-1'>No of Positions</td>");
						rs =ptst1.executeQuery();
						if(rs.next()) out.println("<td class='py-1 text-center'><a>"+rs.getString(1)+"</a></td>"); else out.println("<td class='py-1'></td>");
					out.println("</tr>");

					//System.out.println("satrt2 --> "+ new Date());

						out.println("<tr><td class='py-1'>Jobs Cancelled</td>");
						ptst2_1.setString(1,"JO Cancelled");
						rs =ptst2_1.executeQuery();
						if(rs.next()) out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"jobsCancelled\")'>"+rs.getString(1)+"</a></td>"); else out.println("<td class='py-1'></td>");
					out.println("</tr>");

					/*out.println("<tr><td class='py-1'>Jobs Declined</td>");
						
						rs =ptst8.executeQuery();
						if(rs.next()) out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"jobsnotworking\")'>"+rs.getString(1)+"</a></td>"); else out.println("<td class='py-1'></td>");
					out.println("</tr>");
*/
					//System.out.println("satrt3 --> "+ new Date());
	
						out.println("<tr><td class='py-1'>Jobs with 0 subs</td>");
						rs =ptst5.executeQuery();
						if(rs.next()) zerosubs = rs.getInt(1);
					//System.out.println("satrt31 --> "+ new Date());
						ptst5 = con.prepareStatement("select count(reference)  from   jobs j  where  j.deleteflag=0 and j.status != '0: Canceled'  and  j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and reference not in(select jobid from  test.dbo.accopenresumes a , jobs j  where j.deleteflag=0 and j.status != '0: Canceled'  and j.reference=a.jobid and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"')");
						rs =ptst5.executeQuery();
						if(rs.next()) zerosubs += rs.getInt(1);

						 out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"zeroSubs\")'>"+zerosubs+"</a></td>");
					out.println("</tr>");

					//System.out.println("satrt4 --> "+ new Date());

						out.println("<tr><td class='py-1'>Jobs with 1 subs</td>");
						rs =ptst3.executeQuery();
						while(rs.next()) count++;
							
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"oneSub\")'>"+count+"</a></td>");
					out.println("</tr>");
					//System.out.println("satrt5 --> "+ new Date());

						count=0;
						out.println("<tr><td class='py-1'>Jobs with 2+ subs</td>");
						rs =ptst4.executeQuery();
						while(rs.next()) count++;  out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"twoSubs\")'>"+ count +"</a></td>"); 
					out.println("</tr>");

					//System.out.println("satrt6 --> "+ new Date());

						out.println("<tr><td class='py-1'>Total Subs</td>");
						ptst6.setString(1,"11");
						rs =ptst6.executeQuery();
						if(rs.next()) out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"totalSubs\")'>"+rs.getString(1)+"</a></td>"); else out.println("<td class='py-1'></td>");
					out.println("</tr>");

					//System.out.println("satrt7 --> "+ new Date());

						out.println("<tr><td class='py-1'>Shortlist</td>");
						ptst6.setString(1,"14");
						rs =ptst6.executeQuery();
						if(rs.next()) out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"shortlist\")'>"+rs.getString(1)+"</a></td>"); else out.println("<td class='py-1'></td>");
					out.println("</tr>");

					//System.out.println("satrt8 --> "+ new Date());

						out.println("<tr><td class='py-1'>Interviews</td>");
						ptst6.setString(1,"20");
						rs =ptst6.executeQuery();
						if(rs.next()) out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"interviews\")'>"+rs.getString(1)+"</a></td>"); else out.println("<td class='py-1'></td>");
					out.println("</tr>");

					//System.out.println("satrt9 --> "+ new Date());

						out.println("<tr><td class='py-1'>Interview Backout</td>");
						ptst6.setString(1,"22");
						rs =ptst6.executeQuery();
						if(rs.next()) out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"interviewBackout\")'>"+rs.getString(1)+"</a></td>"); else out.println("<td class='py-1'></td>");
					out.println("</tr>");

					//System.out.println("satrt10 --> "+ new Date());

						out.println("<tr><td class='py-1'>Offers</td>");
						ptst6.setString(1,"13");
						rs =ptst6.executeQuery();
						if(rs.next()) offcount = rs.getInt(1);

						ptst6.setString(1,"26");
						rs =ptst6.executeQuery();
						if(rs.next()) offcount += rs.getInt(1);
							
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"offers\")'>"+offcount+"</a></td>"); 
					out.println("</tr>");

					System.out.println("satrt11 --> "+ new Date());

						out.println("<tr><td class='py-1'>Offer Fallout</td>");
						ptst6.setString(1,"16");
						rs =ptst6.executeQuery();
						if(rs.next()) badcount = rs.getInt(1);

						ptst6.setString(1,"29");
						rs =ptst6.executeQuery();
						if(rs.next()) badcount += rs.getInt(1);
							
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"offersBackout\")'>"+badcount+"</a></td>"); 
					out.println("</tr>");

					//System.out.println("satrt12 --> "+ new Date());

						out.println("<tr><td class='py-1'>Starts</td>");
						ptst6.setString(1,"23");
						rs =ptst6.executeQuery();
						if(rs.next()) out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"starts\")'>"+rs.getString(1)+"</a></td>"); else out.println("<td class='py-1'></td>");
					out.println("</tr>");

					//System.out.println("satrt13 --> "+ new Date());

						out.println("<tr><td class='py-1'>Jobs Filled</td>");
						ptst2.setString(1,"JO Closed");
						rs =ptst2.executeQuery();
						if(rs.next()) out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"jobsFilled\")'>"+rs.getString(1)+"</a></td>"); else out.println("<td class='py-1'></td>");
					out.println("</tr>");
					
					//System.out.println("satrt14 --> "+ new Date());

					out.println("<tr><td class='py-1'>Jobs ASK Filled</td>");
					rs =ptst7.executeQuery();
						if(rs.next()) out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"askFilled\")'>"+rs.getString(1)+"</a></td>"); else
					out.println("<td class='py-1'></td>");
					out.println("</tr>");

					%>
					

			
				

				</table>
		
		<% } %>
	</div>
    
	

    </div>
</body>
</html>

<%!
public String getRecruiter(Connection con ,String recr){
	String value="";
		try{
			recr =recr.replaceAll(",","','");
			PreparedStatement ptst = con.prepareStatement("select fullname from mhusers where username in ('"+recr+"')");
			ResultSet rs =null;

			rs =ptst.executeQuery();
			while(rs.next()) value +=", "+ rs.getString(1);
		}catch(Exception e){System.out.println(e); }
		if(value.startsWith(",")) value = value.substring(1);
	return value;
}
public String getRecruiter1(Connection con ,String recr){
	String value="";
		try{
			recr =recr.replaceAll(",","','");
			PreparedStatement ptst = con.prepareStatement("select fullname from mhusers where mhusers_id ="+recr);
			ResultSet rs =null;

			rs =ptst.executeQuery();
			while(rs.next()) value = rs.getString(1);
		}catch(Exception e){System.out.println(e); }
		//if(value.startsWith(",")) value = value.substring(1);
	return value;
}
		public String getNextDate(String crdate ,int days){

			String date="";
			SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
				try{
					Calendar c = Calendar.getInstance();
					c.setTime(sdf.parse(crdate));
					c.add(Calendar.DATE, +days);
					date = sdf.format(c.getTime());


				}catch(Exception e){System.out.println(e); }
			return date;
		}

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