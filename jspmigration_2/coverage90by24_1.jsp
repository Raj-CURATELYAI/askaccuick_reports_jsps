<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<%@include file="../clientids.jsp" %>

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
    PreparedStatement ptst=null,ptst1=null,ptst2=null;
    ResultSet rs = null,rs1=null,rs2=null;

	String compids =request.getParameter("compids");
	String director = request.getParameter("director");
	
	System.out.println("director --> "+ director);

	String date=request.getParameter("date");
	String date1=request.getParameter("date1");
	if(compids == null || compids.equals("null") || compids.equals("")) compids= getClientids("Dkris") +","+getClientids("Jvish");
	if(director != null && !director.equals("")) compids= getClientids(director);
	
	if(date == null ) date="11-01-2021";
	if(date1 == null ) date1="01-30-2022";

	List  <String> list = new ArrayList <String> ();

	if(compids.startsWith(",")) compids =compids.substring(1);
	
	String query="  j.deleteflag=0 and j.status != '0: Canceled' and j.notworking !=1 and j.status != 'Pipeline' and ";

	

    try{
        con = db.getConnection();
	//out.println("select j.id, count(reference) , compname from jobs j WITH (NOLOCK) , company c WITH (NOLOCK) where j.id in("+compids+") and "+ query +"   j.id=c.id and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+ date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+ date1+" ' group by j.id , compname order by compname ");

		ptst = con.prepareStatement("select j.id, count(reference) , compname from jobs j WITH (NOLOCK) , company c WITH (NOLOCK) where j.id in("+compids+") and "+ query +"   j.id=c.id and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+ date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+ date1+" ' group by j.id , compname order by compname ");

		// jobs with subs
	//	ptst1 = con.prepareStatement("select count(distinct a.jobid)  from  test.dbo.accopenresumes a , jobs j  where  j.deleteflag=0 and j.status != '0: Canceled'  and j.reference=a.jobid and j.id=? and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and jobid  in(select jobid from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where j.deleteflag=0 and j.status != '0: Canceled'   and j.reference=a.jobid and a1.statusid=a.id and j.id=? and  a1.status=11 and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"')");

	ptst1 = con.prepareStatement("select count(distinct jobid) from test.dbo.accstatuslog a1 WITH (NOLOCK), test.dbo.accopenresumes a WITH (NOLOCK), jobs j WITH (NOLOCK) where "+query+" j.reference=a.jobid and a1.statusid=a.id and j.id=? and  a1.status=11 and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"'");

		 ptst2 = con.prepareStatement("select count(distinct jobid)  from test.dbo.accstatuslog a1 WITH (NOLOCK), test.dbo.accopenresumes a WITH (NOLOCK), jobs j WITH (NOLOCK)  where j.reference=a.jobid and "+query+" a1.statusid=a.id and j.id=? and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 and    status_dt  <=  DATEADD(hour, 36,j.dateenter)") ;


        
	}catch(Exception e){System.out.println(e); }
%>
<script>

    function downloadExcel(type, fn, dl) {
        
       

        var elt = document.getElementById('sagar_jobs');
        var wb = XLSX.utils.table_to_book(elt, { sheet: "Sheet JS", raw : true });
        
        return dl ?
            XLSX.write(wb, { bookType: type, bookSST: true, type: 'base64' }) :
            XLSX.writeFile(wb, fn || ('Coverage' +'.' + (type || 'xlsx')));
    }
</script>

<style>
	::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-thumb{border:3px solid rgba(0,0,0,0);background-color:#9DAABF;background-clip:padding-box;border-radius:80px}::-webkit-scrollbar-thumb:hover{background-color:#27303E}*{scrollbar-color: light;scrollbar-width: thin}
</style>

<body>
   
	<div class='d-flex justify-content-center my-3'>
		

				<table  cellspacing=2 cellpadding=2 class='table table-sm table-striped' style='width: 700px;' id='sagar_jobs'>
				<tr height=30px><th>Client</th><th>Jobs with subs</th><th>Jobs with subs in 24hrs</th></tr>
			
				<%

				rs =ptst.executeQuery();
				while(rs.next()) list.add(rs.getString(1)+"~"+rs.getString(2)+"~"+rs.getString(3));
					//System.out.println("size -->"+list.size());
				
					int count=0 , totreq=0, reqsub=0 , subs24=0;
					String compid="", compname;
					for(String l: list) {
						count=0; totreq=0; reqsub=0; subs24=0;
								compid =l.split("~")[0];
								totreq = Integer.parseInt(l.split("~")[1]);
								compname = l.split("~")[2];
								//System.out.println(l);
								ptst1.setString(1,compid);
								//	ptst1.setString(2,compid);
								rs =ptst1.executeQuery();
								if(rs.next())reqsub = rs.getInt(1);
								//System.out.println("reqsub -->"+ reqsub);
								ptst2.setString(1,compid);
								rs=ptst2.executeQuery();
								if(rs.next()) subs24 =rs.getInt(1);
								//System.out.println("subs24 -->"+ subs24);
					out.println("<tr height=25px>");
											
						out.println("<td>"+compname+"</td>"); 

						out.println("<td>"+getPercentage(totreq, reqsub)+"%</td>");
						out.println("<td>"+getPercentage(totreq, subs24)+"%</td>");
					out.println("</tr>");
			
					

				//break;

					}// end for list

					%>
					

			
				

				</table>
		
		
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

public int getPercentage(int tot, int val){

		//System.out.println("tot --> "+ tot +" value --> "+ val + " percentage --> "+ (val * 100 )/tot );
	if(tot !=0 ) return ((val * 100 )/tot);
	return 0;
}
%>