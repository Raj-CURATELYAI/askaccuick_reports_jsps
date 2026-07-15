<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>

<html>
<title> Revenue Gross Margin Report </title>
<link rel="stylesheet" href="../bs4/css/bootstrap.min.css">
<script src="../bs4/jquery.min.js"></script>
<script src="../bs4/js/bootstrap.bundle.min.js"></script>
<style>

	::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-thumb{border:3px solid rgba(0,0,0,0);background-color:#9DAABF;background-clip:padding-box;border-radius:80px}::-webkit-scrollbar-thumb:hover{background-color:#27303E}*{scrollbar-color: light;scrollbar-width: thin}
    body {
        font-family: Verdana,Arial,Helvetica,sans-serif!important;
        font-size: 11px !important;
    }
	table{
		font-size: 12px;
	}
	table tr td:not(:first-child), table tr th:not(:first-child) {
		text-align: center;
	}
	table tr td:first-child {
		min-width: 90px
	}th {
    	position: sticky;
		top: -1px;
		z-index: 1;
		background-color: #aeaeae !important;
		color: white;
	}
	
 tbody tr:hover{
    background-color: #eee!important;
    cursor: pointer;
}
</style>

<%
		String client = request.getParameter("client");
		String year = request.getParameter("year");
		String grossBy = request.getParameter("grossBy");
		String accmngr = request.getParameter("accmngr");
		String clientname = request.getParameter("clientName");
		
		System.out.println("Client ---> "+ client);

		DataBase db = DataBase.getInstance();
		Connection con = null;
		PreparedStatement ptst=null,ptst1=null,ptst2=null,ptst3=null,ptst4=null, ptst_1=null,ptst1_1=null,ptst2_1=null,ptst3_1=null,ptst4_1=null, ptst_2=null,ptst1_2=null,ptst2_2=null,ptst3_2=null,ptst4_2=null,ptst5=null, ptst5_1=null, ptst5_2=null, ptst6=null , ptst6_1=null, ptst_0=null, ptst1_0=null,ptst2_0=null, ptst4_0=null, ptst7=null, ptst8=null, ptst9=null, ptst10=null;
		 ResultSet rs = null,rs1=null,rs2=null;

		 try{
        con = db.getConnection();

		ptst6 = con.prepareStatement("select distinct name  from active_contractor_revgm where clientid=? and year(we_date)=? and month(we_date)=1   except select  distinct name  from active_contractor_revgm where clientid=? and year(start_date)=? and month(start_date)=1 and we_date in(select min(we_date) from   active_contractor_revgm where clientid=? and year(we_date)=? and month(we_date)=1 ) except select  distinct name  from active_contractor_revgm where clientid=? and year(term_date)=? and month(term_date)=12 ");

		ptst6_1 = con.prepareStatement("select distinct name  from active_contractor_revgm where client=? and year(we_date)=? and month(we_date)=1   except select  distinct name  from active_contractor_revgm where client=? and year(start_date)=? and month(start_date)=1 and we_date in(select min(we_date) from   active_contractor_revgm where client=? and year(we_date)=? and month(we_date)=1 ) except select  distinct name  from active_contractor_revgm where client=? and year(term_date)=? and month(term_date)=12 ");

		ptst5_1 = con.prepareStatement("select distinct name  from active_contractor_revgm where accmngr=? and year(we_date)=? and month(we_date)=1   except select  distinct name  from active_contractor_revgm where accmngr=? and year(start_date)=? and month(start_date)=1 and we_date in(select min(we_date) from   active_contractor_revgm where accmngr=? and year(we_date)=? and month(we_date)=1 ) except select  distinct name  from active_contractor_revgm where accmngr=? and year(term_date)=? and month(term_date)=12 ");

		ptst5_2 = con.prepareStatement("select distinct name  from active_contractor_revgm where  year(we_date)=? and month(we_date)=1   except select  distinct name  from active_contractor_revgm where year(start_date)=? and month(start_date)=1 and we_date in(select min(we_date) from   active_contractor_revgm where year(we_date)=? and month(we_date)=1 ) except select  distinct name  from active_contractor_revgm where year(term_date)=? and month(term_date)=12 ");


		//ptst_0 = con.prepareStatement("select distinct name  from active_contractor_revgm where year(we_date)=? and month(we_date)=? and client=?  ");
		ptst_0 = con.prepareStatement("select distinct name  from active_contractor_revgm where  FORMAT(we_date , 'yyyyMM') = ? and client=?  and name not in (select distinct name  from  active_contractor_revgm where FORMAT(start_date , 'yyyyMM') = ? and FORMAT(we_date , 'yyyyMM') = ?  ) and name not in (select distinct name  from  active_contractor_revgm where  FORMAT(term_date , 'yyyyMM') < ? and term_date !='' and FORMAT(we_date , 'yyyyMM') = ? )");

		ptst9 = con.prepareStatement("select distinct name  from active_contractor_revgm where  FORMAT(we_date , 'yyyyMM') = ? and client=?  ");

		ptst1_0 = con.prepareStatement("select count(distinct(name)) from active_contractor_revgm where year(start_date)=? and month(start_date)=? and client=?  ");
		ptst2_0 = con.prepareStatement("select count(distinct(name)) from active_contractor_revgm where year(term_date)=? and month(term_date)=? and client=?  ");
		ptst4_0 = con.prepareStatement("select  billrate , hours ,billrate2,payrate2,payrate , gross from active_contractor_revgm where year(we_date)=? and month(we_date)=? and client=? and name=?  ");

		//ptst = con.prepareStatement("select distinct name  from active_contractor_revgm where year(we_date)=? and month(we_date)=? and clientid=?  ");
		ptst = con.prepareStatement("select distinct name  from active_contractor_revgm where  FORMAT(we_date , 'yyyyMM') = ? and clientid=? ");
		ptst8 = con.prepareStatement("select distinct name  from active_contractor_revgm where  FORMAT(we_date , 'yyyyMM') = ? and clientid=?  and name not in (select distinct name  from  active_contractor_revgm where FORMAT(start_date , 'yyyyMM') = ? and FORMAT(we_date , 'yyyyMM') = ?  ) and name not in (select distinct name  from  active_contractor_revgm where  FORMAT(term_date , 'yyyyMM') < ? and term_date !='' and FORMAT(we_date , 'yyyyMM') = ? )");
		ptst1 = con.prepareStatement("select count(distinct(name)) from active_contractor_revgm where year(start_date)=? and month(start_date)=? and clientid=?  ");
		ptst2 = con.prepareStatement("select count(distinct(name)) from active_contractor_revgm where year(term_date)=? and month(term_date)=? and clientid=?  ");
		ptst4 = con.prepareStatement("select  billrate , hours ,billrate2,payrate2,payrate , gross from active_contractor_revgm where year(we_date)=? and month(we_date)=? and clientid=? and name=?  ");

		//ptst_1 = con.prepareStatement("select distinct name  from active_contractor_revgm where year(we_date)=? and month(we_date)=? and accmngr=?  ");
		ptst7 = con.prepareStatement("select distinct name  from active_contractor_revgm where  FORMAT(we_date , 'yyyyMM') = ? and accmngr=?  and name not in (select distinct name  from  active_contractor_revgm where FORMAT(start_date , 'yyyyMM') = ? and FORMAT(we_date , 'yyyyMM') = ?  ) and name not in (select distinct name  from  active_contractor_revgm where  FORMAT(term_date , 'yyyyMM') < ? and term_date !='' and FORMAT(we_date , 'yyyyMM') = ? )");
		ptst_1 = con.prepareStatement("select distinct name  from active_contractor_revgm where  FORMAT(we_date , 'yyyyMM') = ? and accmngr=?  ");
 
		ptst1_1 = con.prepareStatement("select count(distinct(name)) from active_contractor_revgm where year(start_date)=? and month(start_date)=? and accmngr=?  ");
		ptst2_1 = con.prepareStatement("select count(distinct(name)) from active_contractor_revgm where year(term_date)=? and month(term_date)=? and accmngr=?  ");
		ptst4_1 = con.prepareStatement("select  billrate , hours ,billrate2,payrate2,payrate , gross from active_contractor_revgm where year(we_date)=? and month(we_date)=? and accmngr=? and name=?  ");

		//ptst_2 = con.prepareStatement("select distinct name  from active_contractor_revgm where year(we_date)=? and month(we_date)=?   ");
		ptst_2 = con.prepareStatement("select distinct name  from active_contractor_revgm where  FORMAT(we_date , 'yyyyMM') = ? and name not in (select distinct name  from  active_contractor_revgm where FORMAT(start_date , 'yyyyMM') = ? and FORMAT(we_date , 'yyyyMM') = ?  ) and name not in (select distinct name  from  active_contractor_revgm where  FORMAT(term_date , 'yyyyMM') < ? and term_date !='' and FORMAT(we_date , 'yyyyMM') = ? )");

		ptst10 = con.prepareStatement("select distinct name  from active_contractor_revgm where  FORMAT(we_date , 'yyyyMM') = ? ");


		ptst1_2 = con.prepareStatement("select count(distinct(name)) from active_contractor_revgm where year(start_date)=? and month(start_date)=?   ");
		ptst2_2 = con.prepareStatement("select count(distinct(name)) from active_contractor_revgm where year(term_date)=? and month(term_date)=?   ");
		ptst4_2 = con.prepareStatement("select  billrate , hours ,billrate2,payrate2,payrate ,gross from active_contractor_revgm where year(we_date)=? and month(we_date)=?  and name=?  ");



		ptst5 = con.prepareStatement("select name from revgm_gm_zero_names");
        
	}catch(Exception e){System.out.println(e); }
	String output="<table class='table table-sm table-striped'><thead> <tr bgcolor=#aeaeae height=30px><th> Month </th><th>Active HC</th><th>Start</th><th>Stop</th><th>Net HC</th><th>EOM HC</th><th>Avg HC</th><th>Avg BR</th><th>Avg PR</th><th>Total Rev</th><th>Avg HR GM</th><th>Hourly GM</th><th>GM %</th><th>Total GM</th></thead></tr>";

		List <String> names = new ArrayList<String>();
		int headcount=0,starts=0,stop=0,nethc=0, avghc=0, headcount1=0;
		double billrate=0.0, totbillrate=0.0, gmperhour=0.0, avggm=0.0,totgm=0.0,payrate=0.0 , totbillrate1=0.0 , total_gm=0.0;
		String avggm1="";
		DecimalFormat df = new DecimalFormat("0.00");
		DecimalFormat df1 = new DecimalFormat("###,###");

		int mon[] = {1,2,3,4,5,6,7,8,9,10,11,12};
		String mon1[] = {"01","02","03","04","05","06","07","08","09","10","11","12"};

		//int mon[] = {3};

		String month[] = { "Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec" };

		rs =ptst5.executeQuery();
		while(rs.next()) { names.add(rs.getString(1).toLowerCase().trim()); //out.println(rs.getString(1).toLowerCase().trim() +"<br>");
		}

		
	
	if( grossBy.equals("client") ){
	/*	if(client.equals("12235") || client.equals("790") || client.equals("12341") || client.equals("9743") ) {
				ptst6_1.setString(1,clientname);
				ptst6_1.setString(2,year);
				ptst6_1.setString(3,clientname);
				ptst6_1.setString(4,year);
				ptst6_1.setString(5,clientname);
				ptst6_1.setString(6,year);
				ptst6_1.setString(7,clientname);
				ptst6_1.setInt(8, (Integer.parseInt(year)-1));
				rs = ptst6_1.executeQuery();
		}else {
				ptst6.setString(1,client);
				ptst6.setString(2,year);
				ptst6.setString(3,client);
				ptst6.setString(4,year);
				ptst6.setString(5,client);
				ptst6.setString(6,year);
				ptst6.setString(7,client);
				ptst6.setInt(8, (Integer.parseInt(year)-1));
				rs = ptst6.executeQuery();
		}
		
		while(rs.next()) headcount1++; */


		//out.println("<br> size --> "+ names.size()+"<br>");

		
		for(int i=0; i< mon.length; i++){

			headcount=0;  starts=0; stop=0; nethc=0; billrate=0.0; avghc=0; totbillrate=0.0; gmperhour=0.0;  avggm=0.0; totgm=0.0; payrate=0.0; avggm1="";

		if(client.equals("12235") || client.equals("790") || client.equals("12341") || client.equals("9743") ){
			/*ptst_0.setString(1,year);
			ptst_0.setInt(2,mon[i]);
			ptst_0.setString(3,clientname);
			*/

			ptst_0.setString(1,year+mon1[i]);
			ptst_0.setString(2,clientname);
			ptst_0.setString(3,year+mon1[i]);
			ptst_0.setString(4,year+mon1[i]);
			ptst_0.setString(5,year+mon1[i]);
			ptst_0.setString(6,year+mon1[i]);

			rs =ptst_0.executeQuery();
			while(rs.next()) headcount++;

			ptst9.setString(1,year+mon1[i]);
			ptst9.setString(2,clientname);
			/*ptst_0.setString(3,year+mon1[i]);
			ptst_0.setString(4,year+mon1[i]);
			ptst_0.setString(5,year+mon1[i]);
			ptst_0.setString(6,year+mon1[i]); */

			rs =ptst9.executeQuery();
			while(rs.next()) { 
					//headcount++;

					ptst4_0.setString(1,year);
					ptst4_0.setInt(2,mon[i]);
					ptst4_0.setString(3,clientname);
					ptst4_0.setString(4,rs.getString(1));
					rs1 =ptst4_0.executeQuery();
					if(rs1.next())	{	billrate += Double.parseDouble(getRate(rs1.getString(1))); payrate += Double.parseDouble(getRate(rs1.getString(5)));
						totbillrate += Double.parseDouble(getRate(rs1.getString(1))) * Double.parseDouble(rs1.getString(2));
						
						if(checknames(names,rs.getString(1))) {
							gmperhour += Double.parseDouble(getRate(rs1.getString(6)));  //(Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))); 
						
							totgm += Double.parseDouble(getRate(rs1.getString(6))) * Double.parseDouble(rs1.getString(2)) ;  //(Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))) *   Double.parseDouble(rs1.getString(2));
						//out.println( "<br> name --> "+ rs.getString(1) +" grossper --> "+  (Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))) / Double.parseDouble(getRate(rs1.getString(1))) );
						avggm += Double.parseDouble(getRate(rs1.getString(6))) / Double.parseDouble(getRate(rs1.getString(1))) ;// (Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))) / Double.parseDouble(getRate(rs1.getString(1)));
						
						}
						//else  out.println(rs.getString(1)+"<br>");
					}

					while(rs1.next())	{
						totbillrate += Double.parseDouble(getRate(rs1.getString(1))) * Double.parseDouble(rs1.getString(2));
						
						//gmperhour += (Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4))));
							if(checknames(names,rs.getString(1)))
							totgm += Double.parseDouble(getRate(rs1.getString(6))) * Double.parseDouble(rs1.getString(2)); ;// (Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))) *   Double.parseDouble(rs1.getString(2));
							
					}
			
			}

			ptst1_0.setString(1,year);
			ptst1_0.setInt(2,mon[i]);
			ptst1_0.setString(3,clientname);
			rs =ptst1_0.executeQuery();
			if(rs.next()) starts = rs.getInt(1);

			ptst2_0.setString(1,year);
			ptst2_0.setInt(2,mon[i]);
			ptst2_0.setString(3,clientname);
			rs =ptst2_0.executeQuery();
			if(rs.next()) stop = rs.getInt(1);

		}else { 

		/*	ptst.setString(1,year);
			ptst.setInt(2,mon[i]);
			ptst.setString(3,client);
			*/

			ptst8.setString(1,year+mon1[i]);
			ptst8.setString(2,client);
			ptst8.setString(3,year+mon1[i]);
			ptst8.setString(4,year+mon1[i]);
			ptst8.setString(5,year+mon1[i]);
			ptst8.setString(6,year+mon1[i]);
			rs =ptst8.executeQuery();
			while(rs.next()) headcount++;

			ptst.setString(1,year+mon1[i]);
			ptst.setString(2,client);
			/*ptst.setString(3,year+mon1[i]);
			ptst.setString(4,year+mon1[i]);
			ptst.setString(5,year+mon1[i]);
			ptst.setString(6,year+mon1[i]);*/
			rs =ptst.executeQuery();
			while(rs.next()) { 
					//headcount++;

					ptst4.setString(1,year);
					ptst4.setInt(2,mon[i]);
					ptst4.setString(3,client);
					ptst4.setString(4,rs.getString(1));
					rs1 =ptst4.executeQuery();
					if(rs1.next())	{	billrate += Double.parseDouble(getRate(rs1.getString(1))); payrate += Double.parseDouble(getRate(rs1.getString(5)));
						totbillrate += Double.parseDouble(getRate(rs1.getString(1))) * Double.parseDouble(rs1.getString(2));
						
						if(checknames(names,rs.getString(1))) {
							gmperhour += Double.parseDouble(getRate(rs1.getString(6)));  //(Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))); 
						
							totgm += Double.parseDouble(getRate(rs1.getString(6))) * Double.parseDouble(rs1.getString(2)) ;  //(Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))) *   Double.parseDouble(rs1.getString(2));
						//out.println( "<br> name --> "+ rs.getString(1) +" grossper --> "+  (Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))) / Double.parseDouble(getRate(rs1.getString(1))) );
						avggm += Double.parseDouble(getRate(rs1.getString(6))) / Double.parseDouble(getRate(rs1.getString(1))) ;// (Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))) / Double.parseDouble(getRate(rs1.getString(1)));
						
						}
						//else  out.println(rs.getString(1)+"<br>");
					}

					while(rs1.next())	{
						totbillrate += Double.parseDouble(getRate(rs1.getString(1))) * Double.parseDouble(rs1.getString(2));
						
						//gmperhour += (Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4))));
							if(checknames(names,rs.getString(1)))
							totgm += Double.parseDouble(getRate(rs1.getString(6))) * Double.parseDouble(rs1.getString(2)); ;// (Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))) *   Double.parseDouble(rs1.getString(2));
							
					}
			
			}

			ptst1.setString(1,year);
			ptst1.setInt(2,mon[i]);
			ptst1.setString(3,client);
			rs =ptst1.executeQuery();
			if(rs.next()) starts = rs.getInt(1);

			ptst2.setString(1,year);
			ptst2.setInt(2,mon[i]);
			ptst2.setString(3,client);
			rs =ptst2.executeQuery();
			if(rs.next()) stop = rs.getInt(1);

		} // end else

			nethc = starts-stop;

			//avghc =((headcount+nethc+headcount)/2);
			avggm1 = replace(df.format((double)gmperhour/headcount));

						totbillrate1 += totbillrate;
				total_gm += totgm;	
			output +="<tr height=25><td>"+month[i]+" "+ year+"</td><td align=center>"+ headcount +"</td><td>"+starts+"</td><td>"+stop+"</td><td>"+setColor(nethc)+"</td><td>"+ (headcount+nethc)+"</td><td>"+ Math.round(((double)(headcount+headcount+nethc)/2)) +"</td><td>$ "+ replace(df.format(billrate/headcount)) +"</td><td>$ "+ replace(df.format(payrate/headcount)) +"</td><td>$ "+df1.format(Math.round(totbillrate))+"</td><td>$ "+ setColor1(avggm1) +"</td><td>$ "+df.format(gmperhour)+"</td><td>"+replace( df.format((avggm/headcount)*100))+"%</td><td>$ "+setColor1(df1.format(Math.round(totgm)))+"</td></tr>";
			headcount1 = headcount1+nethc;
		} // end for

	} // end if


	if( grossBy.equals("accmngr") ){

		
		
		/*ptst5_1.setString(1,accmngr);
		ptst5_1.setString(2,year);
		ptst5_1.setString(3,accmngr);
		ptst5_1.setString(4,year);
		ptst5_1.setString(5,accmngr);
		ptst5_1.setString(6,year);
		ptst5_1.setString(7,accmngr);
		ptst5_1.setInt(8, (Integer.parseInt(year)-1));
		rs = ptst5_1.executeQuery();
		while(rs.next()) headcount1++;
		//out.println("<br> size --> "+ names.size()+"<br>");
		*/

		
		for(int i=0; i< mon.length; i++){

			headcount=0;  starts=0; stop=0; nethc=0; billrate=0.0; avghc=0; totbillrate=0.0; gmperhour=0.0;  avggm=0.0; totgm=0.0; payrate=0.0; avggm1="";

			/*ptst_1.setString(1,year);
			ptst_1.setInt(2,mon[i]);
			ptst_1.setString(3,accmngr);*/

			
			ptst7.setString(1,year+mon1[i]);
			ptst7.setString(2,accmngr);
			ptst7.setString(3,year+mon1[i]);
			ptst7.setString(4,year+mon1[i]);
			ptst7.setString(5,year+mon1[i]);
			ptst7.setString(6,year+mon1[i]);
			rs =ptst7.executeQuery();
			while(rs.next()) headcount++;


			ptst_1.setString(1,year+mon1[i]);
			ptst_1.setString(2,accmngr);
			

			rs =ptst_1.executeQuery();
			while(rs.next()) { 
					
//out.println( "<br> name --> "+ rs.getString(1));
					ptst4_1.setString(1,year);
					ptst4_1.setInt(2,mon[i]);
					ptst4_1.setString(3,accmngr);
					ptst4_1.setString(4,rs.getString(1));
					rs1 =ptst4_1.executeQuery();
					if(rs1.next())	{	billrate += Double.parseDouble(getRate(rs1.getString(1))); payrate += Double.parseDouble(getRate(rs1.getString(5)));
						totbillrate += Double.parseDouble(getRate(rs1.getString(1))) * Double.parseDouble(rs1.getString(2));
						//totbillrate1 += totbillrate;
						
						//if(checknames(names,rs.getString(1))) {
							gmperhour += Double.parseDouble(getRate(rs1.getString(6))); // (Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))); 
						//out.println("<br> name --> "+ rs.getString(1) +" gross --> "+ gmperhour) ;
							totgm += Double.parseDouble(getRate(rs1.getString(6))) * Double.parseDouble(rs1.getString(2)); //(Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))) *   Double.parseDouble(rs1.getString(2));
						//out.println( "<br> name --> "+ rs.getString(1) +" grossper --> "+  (Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))) / Double.parseDouble(getRate(rs1.getString(1))) );
						avggm += Double.parseDouble(getRate(rs1.getString(6))) /  Double.parseDouble(getRate(rs1.getString(1))); ;// (Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))) / Double.parseDouble(getRate(rs1.getString(1)));
						
						//}
						//else  out.println(rs.getString(1)+"<br>");
					}

					while(rs1.next())	{
						totbillrate += Double.parseDouble(getRate(rs1.getString(1))) * Double.parseDouble(rs1.getString(2));
						//totbillrate1 += totbillrate;
						//gmperhour += (Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4))));
							if(checknames(names,rs.getString(1)))
							totgm += Double.parseDouble(getRate(rs1.getString(6))) * Double.parseDouble(rs1.getString(2)); //(Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))) *   Double.parseDouble(rs1.getString(2));
							
					}
			
			}

			ptst1_1.setString(1,year);
			ptst1_1.setInt(2,mon[i]);
			ptst1_1.setString(3,accmngr);
			rs =ptst1_1.executeQuery();
			if(rs.next()) starts = rs.getInt(1);

			ptst2_1.setString(1,year);
			ptst2_1.setInt(2,mon[i]);
			ptst2_1.setString(3,accmngr);
			rs =ptst2_1.executeQuery();
			if(rs.next()) stop = rs.getInt(1);

			nethc = starts-stop;
			totbillrate1 += totbillrate;
			avghc =((headcount+nethc+headcount)/2);
			avggm1 = replace(df.format((double)gmperhour/headcount));
//out.println("totbill rate --> "+ avggm);
			total_gm += totgm;
			output +="<tr height=25><td>"+month[i]+" "+ year+"</td><td align=center>"+ headcount +"</td><td>"+starts+"</td><td>"+stop+"</td><td>"+setColor(nethc)+"</td><td>"+ (headcount+nethc)+"</td><td>"+ Math.round(((double)(headcount+headcount+nethc)/2)) +"</td><td>$ "+ replace(df.format(billrate/headcount)) +"</td><td>$ "+ replace(df.format(payrate/headcount)) +"</td><td>$ "+df1.format(Math.round(totbillrate))+"</td><td>$ "+ setColor1(avggm1) +"</td><td>$ "+df.format(gmperhour)+"</td><td>"+ replace(df.format((avggm/headcount)*100))+"%</td><td>$ "+setColor1(df1.format(Math.round(totgm)))+"</td></tr>";

			headcount1 = headcount1+nethc;
		} // end for

	} // end if



	if( grossBy.equals("consolidate") ){

		
		
	/*	ptst5_2.setString(1,year);		
		ptst5_2.setString(2,year);	
		ptst5_2.setString(3,year);	
		ptst5_2.setInt(4, (Integer.parseInt(year)-1));
		rs = ptst5_2.executeQuery();
		while(rs.next()) headcount1++;
		*/

		//out.println("<br> size --> "+ names.size()+"<br>");

		
		for(int i=0; i< mon.length; i++){

			headcount=0;  starts=0; stop=0; nethc=0; billrate=0.0; avghc=0; totbillrate=0.0; gmperhour=0.0;  avggm=0.0; totgm=0.0; payrate=0.0; avggm1="";

			//ptst_2.setString(1,year);
			//ptst_2.setInt(2,mon[i]);

			ptst_2.setString(1,year+mon1[i]);
			ptst_2.setString(2,year+mon1[i]);
			ptst_2.setString(3,year+mon1[i]);
			ptst_2.setString(4,year+mon1[i]);
			ptst_2.setString(5,year+mon1[i]);
			
			rs =ptst_2.executeQuery();
			while(rs.next())  
					headcount++;

			ptst10.setString(1,year+mon1[i]);
			/*ptst10.setString(2,year+mon1[i]);
			ptst_2.setString(3,year+mon1[i]);
			ptst_2.setString(4,year+mon1[i]);
			ptst_2.setString(5,year+mon1[i]);*/
			
			rs =ptst10.executeQuery();
			while(rs.next()) { 
					//headcount++;
//out.println("name --> "+ rs.getString(1));
					ptst4_2.setString(1,year);
					ptst4_2.setInt(2,mon[i]);
					ptst4_2.setString(3,rs.getString(1));
					rs1 =ptst4_2.executeQuery();
					if(rs1.next())	{	billrate += Double.parseDouble(getRate(rs1.getString(1))); payrate += Double.parseDouble(getRate(rs1.getString(5)));
						totbillrate += Double.parseDouble(getRate(rs1.getString(1))) * Double.parseDouble(rs1.getString(2));
					//	totbillrate1 += totbillrate;
						
						if(checknames(names,rs.getString(1))) {
							gmperhour += Double.parseDouble(getRate(rs1.getString(6)));//  (Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))); 
						
							totgm += Double.parseDouble(getRate(rs1.getString(6))) * Double.parseDouble(rs1.getString(2));  //(Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))) *   Double.parseDouble(rs1.getString(2));
						//out.println( "<br> name --> "+ rs.getString(1) +" grossper --> "+  (Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))) / Double.parseDouble(getRate(rs1.getString(1))) );
						//out.println( "<br> name --> "+ rs.getString(1) +" grossper --> "+  Double.parseDouble(getRate(rs1.getString(1)))  );
						if(Double.parseDouble(getRate(rs1.getString(1))) != 0.0 )
						avggm += Double.parseDouble(getRate(rs1.getString(6))) /  Double.parseDouble(getRate(rs1.getString(1)));  //(Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))) / Double.parseDouble(getRate(rs1.getString(1)));
						
						}
						//else  out.println(rs.getString(1)+"<br>");
					}
//out.println("avggm --> " + avggm+"<br>");
					while(rs1.next())	{
						totbillrate += Double.parseDouble(getRate(rs1.getString(1))) * Double.parseDouble(rs1.getString(2));
						//totbillrate1 += totbillrate;
						//gmperhour += (Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4))));
							if(checknames(names,rs.getString(1)))
							totgm += Double.parseDouble(getRate(rs1.getString(6))) * Double.parseDouble(rs1.getString(2)); //(Double.parseDouble(getRate(rs1.getString(3))) - Double.parseDouble(getRate(rs1.getString(4)))) *   Double.parseDouble(rs1.getString(2));
							
					}
			
			}

			ptst1_2.setString(1,year);
			ptst1_2.setInt(2,mon[i]);
			
			rs =ptst1_2.executeQuery();
			if(rs.next()) starts = rs.getInt(1);

			ptst2_2.setString(1,year);
			ptst2_2.setInt(2,mon[i]);
			
			rs =ptst2_2.executeQuery();
			if(rs.next()) stop = rs.getInt(1);

			nethc = starts-stop;

			avghc =((headcount+nethc+headcount)/2);
			avggm1 = replace(df.format((double)gmperhour/headcount));

			totbillrate1 += totbillrate;

//out.println("totbill rate --> "+ avggm+"<br>");
			total_gm += totgm;
			output +="<tr height=25><td>"+month[i]+" "+ year+"</td><td align=center>"+ headcount +"</td><td>"+starts+"</td><td>"+stop+"</td><td>"+setColor(nethc)+"</td><td>"+ (headcount+nethc)+"</td><td>"+ Math.round(((double)(headcount+headcount+nethc)/2)) +"</td><td>$ "+ replace(df.format(billrate/headcount)) +"</td><td>$ "+ replace(df.format(payrate/headcount)) +"</td><td>$ "+df1.format(Math.round(totbillrate))+"</td><td>$ "+ setColor1(avggm1) +"</td><td>$ "+df.format(gmperhour)+"</td><td>"+ replace(df.format((avggm/headcount)*100))+"%</td><td>"+setColor1(df1.format(Math.round(totgm)))+"</td></tr>";

			headcount1 = headcount1+nethc;
		} // end for

	} // end if

	output += "<tr><td colspan=9>&nbsp;</td><td>$ "+df1.format(Math.round(totbillrate1))+"</td><td colspan=3>&nbsp;</td><td>$ "+df1.format(Math.round(total_gm))+"</td></tr>"; 
	output +="</table>";

	out.println(output);
%>
<%!

public String replace(String val){
	try{
		if(Double.isNaN(Double.parseDouble(val))) val ="";
	}catch(Exception e){System.out.println(e); val="0"; }
	return val;
}
public String setColor(int nethc){

	String value="";
	if(String.valueOf(nethc).startsWith("-")) value = "<font color=red>"+nethc+"</font>";
	else value = "<font color=black>"+nethc+"</font>";
	return value;
}
public String setColor1(String nethc){

	String value="";
	if(nethc.startsWith("-")) value = "<font color=red>"+nethc+"</font>";
	else value = "<font color=black>"+nethc+"</font>";
	return value;
}
	public boolean checknames(List<String>names, String name) {
		boolean flag = true;
	/*	name = name.toLowerCase();
		for(String s: names)
			if(s.equals(name)){ flag = false; break; }
		*/

		return flag;

	}
	public String getRate(String rate){
		if(rate.equals("") ) rate="0";
		else
		if(rate.indexOf("-") != -1) rate="0";
		return rate.replaceAll("\\$","").replaceAll(",","").trim();
}

%>