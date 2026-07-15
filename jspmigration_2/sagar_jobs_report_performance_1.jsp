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
    PreparedStatement ptst=null,ptst1=null,ptst2=null,ptst3=null,ptst4=null, ptst5=null,ptst6=null,ptst7=null,ptst8=null,ptst9=null;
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

	String query = " j.deleteflag=0 and j.status != '0: Canceled'  and  j.notworking !=1 and j.status != 'Pipeline' and j.status != 'POC' and j.status != 'Automation' and j.status != 'Knowledge Bank' ";

    try{
        con = db.getConnection();
		//ptst = con.prepareStatement("select j.dateenter, req_number, reference, job_title, status,positions, jcodes_id, compname,jobscounselor, jobscity,jobsstate,jobdirecthire,jobconttargbill from jobs j , company c  where j.id=? and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' order by dateenter desc");

		ptst = con.prepareStatement("select count(reference) from jobs j , company c  where "+ query+" and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");

		ptst9 = con.prepareStatement("select count(a.reference) from activity a , jobs j where j.deleteflag=0 and j.reference =a.reference and j.id="+company+ "  and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a.dateenter))) <= '"+date1+"' and  activity ='JO Cancelled' ");

		ptst1 = con.prepareStatement("select sum(positions) from jobs j , company c  where "+query+" and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");

		ptst2 = con.prepareStatement("select count(reference) from jobs j , company c  where j.deleteflag=0 and j.status != '0: Canceled' and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and j.status=? ");
		
		//1sub
		ptst3 = con.prepareStatement("select jobid  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where "+query+" and  j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) >= '"+date +"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 group by jobid having count(jobid)=1 ");

		// 2+ subs
		ptst4 = con.prepareStatement("select jobid  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where  "+query+" and  j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) >= '"+date +"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 group by jobid having count(jobid)>=2 ");

		// zero subs
		ptst5 = con.prepareStatement("select count(distinct a.jobid)  from  test.dbo.accopenresumes a , jobs j  where  "+query+" and j.reference=a.jobid and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and jobid  in(select jobid from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where "+query+" and j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and  a1.status=11 and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"')");
		
		// total subs , total interviews , interview backouts, offer, offerbackout

		ptst6 = con.prepareStatement("select count(jobid) from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where j.reference=a.jobid and "+query+" and a1.statusid=a.id and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) <= '"+date1+"' and a1.status=?");

		 ptst7 = con.prepareStatement("select count(jobid)  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j   where j.reference=a.jobid and "+query+" and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 and    status_dt  <=  DATEADD(day, 1,j.dateenter)") ;

		 // no of subs allowed
		 ptst8 = con.prepareStatement("select sum(j.user5_numeric) from jobs j , company c  where "+query+" and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");



        
	}catch(Exception e){System.out.println(e); }
%>
<script>

    function downloadExcel(type, fn, dl) {
        
        let compName = '<%=compName%>_Performance';

        var elt = document.getElementById('sagar_jobs');
        var wb = XLSX.utils.table_to_book(elt, { sheet: "Sheet JS", raw : true });
        
        return dl ?
            XLSX.write(wb, { bookType: type, bookSST: true, type: 'base64' }) :
            XLSX.writeFile(wb, fn || (compName +'.' + (type || 'xlsx')));
    }
</script>

<style>
	::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-thumb{border:3px solid rgba(0,0,0,0);background-color:#9DAABF;background-clip:padding-box;border-radius:80px}::-webkit-scrollbar-thumb:hover{background-color:#27303E}*{scrollbar-color: light;scrollbar-width: thin}
	.bg-orange{
		background-color: orange;
	}
	.bg-yellow{
		background-color: #FFFF00;
	}
	.main{
		text-align: center;
	}
	.per{
		font-weight: bold;
	}
	.text{
		font-size: 11px;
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

			<table  cellspacing=2 cellpadding=2 class='table table-sm table-striped' style='width: 520px;' id='sagar_jobs'>
				<thead>
					<tr height=30px><th>Key Performance Indicators </th><th>Number</th><th>Percentage</th></tr>
				</thead>
				<tbody>
				<%
					int count=0 , totreq=0, reqsub=0 , allowedsubs=0,totsubs=0 , subs24=0, shcount=0, intcount=0,intbackcount=0,badcount=0,startcount=0 , canreq=0;

					out.println("<tr height=25px><th>No. of Jobs (Not Cancelled)</th>");
						rs =ptst.executeQuery();
						if(rs.next()) totreq = rs.getInt(1);
						out.println("<td class='py-1 text-center'>"+totreq+"</td>");
						out.println("<td></td>");
					out.println("</tr>");

					
					out.println("<tr height=25px><th>No. of Jobs Cancelled</th>");
						rs =ptst9.executeQuery();
						if(rs.next()) canreq = rs.getInt(1);
						out.println("<td class='py-1 text-center'>"+canreq+"</td>"); 
						out.println("<td></td>");
					out.println("</tr>");

						out.println("<tr height=25px><th>No. of positions</th>");
						rs =ptst1.executeQuery();
						if(rs.next()) out.println("<td class='py-1 text-center'>"+rs.getString(1)+"</td>"); else out.println("<td></td>");
						out.println("<td></td>");
					out.println("</tr>");

					out.println("<tr height=25px><th>No. of Subs allowed</th>");
						rs =ptst8.executeQuery();
						if(rs.next()) allowedsubs = rs.getInt(1); 
						out.println("<td class='py-1 text-center'>"+allowedsubs+"</td>");
						out.println("<td></td>");
					out.println("</tr>");

					out.println("<tr height=25px><th>No. of reqs with subs</th>");
						rs =ptst5.executeQuery();
						if(rs.next()) reqsub = rs.getInt(1); 
						out.println("<td class='py-1 text-center'>"+reqsub+"</td>");
						// out.println("<td>"+getPercentage(totreq, reqsub)+"%</td>");
						out.println("<td><div class='main'><div class='per count' data-count='"+getPercentage(totreq, reqsub)+"'>"+getPercentage(totreq, reqsub)+"%</div><div class='text'>of jobs</div></div></td>");
					out.println("</tr>");


						out.println("<tr height=25px><th>No. of subs</th>");
						ptst6.setString(1,"11");
						rs =ptst6.executeQuery();
						if(rs.next()) totsubs = rs.getInt(1);
						
						out.println("<td class='py-1 text-center'>"+totsubs+"</td>");
						// out.println("<td>"+ getPercentage(allowedsubs,totsubs)+"%</td>");
						out.println("<td><div class='main'><div class='per'>"+getPercentage(allowedsubs,totsubs)+"%</div><div class='text'>of allowed sub</div></div></td>");
						// out.println("<td>of allowed sub</td>");
					out.println("</tr>");


						//ptst2 = con.prepareStatement("select count(statusid) from test.dbo.accstatuslog where   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, status_dt))) >= '"+crdate+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, status_dt))) <= '"+crdate1+"' and status=11 and statusid in (select id from test.dbo.accopenresumes where jobid in ("+mergeids+") ) ");

					out.println("<tr height=25px><th>No. of subs within 24 hrs</th>");
					
						rs =ptst7.executeQuery();
						if(rs.next()) subs24 =rs.getInt(1);
						
						out.println("<td class='py-1 text-center'>"+subs24+"</td>");
						// out.println("<td>"+getPercentage(totsubs,subs24)+"%</td>");
						
						out.println("<td><div class='main'><div class='per'>"+getPercentage(totsubs,subs24)+"%</div><div class='text'>of subs</div></div></td>");
						// out.println("<td>of subs</td>");
					out.println("</tr>");

				
											

						out.println("<tr height=25px><th>No. of Shortlists</th>");
						ptst6.setString(1,"14");
						rs =ptst6.executeQuery();
						if(rs.next()) shcount= rs.getInt(1);
						out.println("<td class='py-1 text-center'>"+shcount+"</td>"); 
						// out.println("<td>"+getPercentage(totsubs,shcount)+"%</td>");
						out.println("<td><div class='main'><div class='per count' data-count='"+getPercentage(totsubs,shcount)+"'>"+getPercentage(totsubs,shcount)+"%</div><div class='text'>of subs</div></div></td>");
					out.println("</tr>");

						out.println("<tr height=25px><th>No. of Interviews</th>");
						ptst6.setString(1,"20");
						rs =ptst6.executeQuery();
						if(rs.next())intcount= rs.getInt(1);
						out.println("<td class='py-1 text-center'>"+intcount+"</td>"); 
						// out.println("<td>"+getPercentage(totsubs,intcount)+"%</td>");
						// out.println("<td>of subs</td>");
						out.println("<td><div class='main'><div class='per'>"+getPercentage(totsubs,intcount)+"%</div><div class='text'>of subs</div></div></td>");
					out.println("</tr>");

						out.println("<tr height=25px><th>No. of Interview backouts</th>");
						ptst6.setString(1,"22");
						rs =ptst6.executeQuery();
						if(rs.next()) intbackcount = rs.getInt(1); 
						
						out.println("<td class='py-1 text-center'>"+intbackcount+"</td>"); 
						// out.println("<td>"+getPercentage(intcount,intbackcount)+"%</td>");
						// out.println("<td>of interviews</td>");
						out.println("<td><div class='main'><div class='per'>"+getPercentage(intcount,intbackcount)+"%</div><div class='text'>of interviews</div></div></td>");
					out.println("</tr>");

						out.println("<tr height=25px><th>No. of offers</th>");
						ptst6.setString(1,"13");
						rs =ptst6.executeQuery();
						if(rs.next()) offcount = rs.getInt(1);

						ptst6.setString(1,"26");
						rs =ptst6.executeQuery();
						if(rs.next()) offcount += rs.getInt(1);
							
						out.println("<td class='py-1 text-center'>"+offcount+"</td>"); 
						// out.println("<td>"+getPercentage(intcount,offcount)+"%</td>");
						// out.println("<td>of interviews</td>");
						out.println("<td><div class='main'><div class='per'>"+getPercentage(intcount,offcount)+"%</div><div class='text'>of interviews</div></div></td>");
					out.println("</tr>");

						out.println("<tr height=25px><th>No. of Offer Fallouts</th>");
						ptst6.setString(1,"16");
						rs =ptst6.executeQuery();
						if(rs.next()) badcount = rs.getInt(1);

						ptst6.setString(1,"29");
						rs =ptst6.executeQuery();
						if(rs.next()) badcount += rs.getInt(1);
						
						out.println("<td class='py-1 text-center'>"+badcount+"</td>"); 
						// out.println("<td>"+getPercentage(intcount,badcount)+"%</td>");
						// out.println("<td>of interviews</td>");

						out.println("<td><div class='main'><div class='per'>"+getPercentage(intcount,badcount)+"%</div><div class='text'>of interviews</div></div></td>");
					out.println("</tr>");

						out.println("<tr height=25px><th>No. of Starts</th>");
						ptst6.setString(1,"23");
						rs =ptst6.executeQuery();
						if(rs.next()) startcount = rs.getInt(1);
						
						out.println("<td class='py-1 text-center'>"+startcount+"</td>"); 
						// out.println("<td>"+getPercentage(intcount,startcount)+"%</td>");
						// out.println("<td>of interviews</td>");
						out.println("<td><div class='main'><div class='per'>"+getPercentage(intcount,startcount)+"%</div><div class='text'>of interviews</div></div></td>");
					out.println("</tr>");

						

				%>
				</tbody>
			</table>
		
		<% } %>
	</div>
    <script>
	
		$(document).ready(function(){
			$('.per.count').each(function(i, obj) {
				let tempCount  = Number($(this).attr("data-count"));
				if(tempCount >= 90){
					$(this).closest('td').addClass('text-white bg-success');
				} else if(tempCount >= 80){
					$(this).closest('td').addClass('bg-yellow');
				} else if(tempCount >= 70){
					$(this).closest('td').addClass('text-white bg-orange');
				} else if(tempCount == 0 || tempCount){
					$(this).closest('td').addClass('text-white bg-danger');
				}
			});
		});
	</script>
	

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

public int getPercentage(int tot, int val){

		//System.out.println("tot --> "+ tot +" value --> "+ val + " percentage --> "+ (val * 100 )/tot );
	if(tot !=0 ) return ((val * 100 )/tot);
	return 0;
}
%>