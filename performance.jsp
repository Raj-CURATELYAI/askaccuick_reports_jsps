
<%@ page import="java.util.*,java.io.*,java.sql.*,java.util.Date,java.text.*,java.net.*,Accuick.*"  %>
<%@ page import="org.json.JSONArray, org.json.JSONObject,java.text.*" %>

<%

	String clientid = (String)request.getParameter("clientId");

	String company = request.getParameter("compId");
	String compName = request.getParameter("compName");
	String date=request.getParameter("fromDate");
	String date1=request.getParameter("toDate");
	String catg = request.getParameter("catg");
	String billrate = request.getParameter("billRate");
	
	if(company == null ) company="";
	if(compName == null ) compName="";
	if(date == null ) date="11-01-2020";
	if(date1 == null ) date1="04-30-2020";

			DataBase db = DataBase.getInstance();
			Connection con = null;
			PreparedStatement ptst =null, ptst1=null;
			ResultSet rs =null;
           CallableStatement cs = null;

			try{
				con = db.getConnection();
				

			}catch(Exception e){System.out.println(e); }

			
		
			JSONObject obj = null;
			JSONArray array = new JSONArray();
			%>

			<% if(company != null && !company.equals("") ) {

					obj = new JSONObject();

	
				
					int count=0 , totreq=0, reqsub=0 , reqsub24=0, positions=0, allowedsubs=0,totsubs=0 , subs24=0, subs48=0, sh24=0, sh48=0, int24=0, int48=0, shcount=0, intcount=0,intbackcount=0,badcount=0,startcount=0 , canreq=0, shzero=0 , notreq=0, fillbyclient=0, offcount=0;

		if(catg == null || catg.equals("null") || catg.equals("")) catg ="0";
		if(billrate == null || billrate.equals("null") || billrate.equals("")) billrate ="0";

		List <String> list = new ArrayList<String>();

			cs = con.prepareCall("{CALL curately_"+clientid+".dbo.usp_clientperformance_id(?,?,?,?,?)}");
			cs.setString(1,company);  // daysback
			cs.setString(2,billrate);  // daysback
			cs.setString(3,catg);  // daysback
			cs.setString(4,date);  // fromdate
			cs.setString(5,date1);  // todate
			rs = cs.executeQuery();
			while(rs.next())list.add(rs.getString(1)+"~"+rs.getString(2)+"~"+rs.getString(3)+"~"+rs.getString(4)+"~"+rs.getString(5)+"~"+rs.getString(6)+"~"+rs.getString(7)+"~"+rs.getString(8)+"~"+rs.getString(9)+"~"+rs.getString(10)+"~"+rs.getString(11)+"~"+rs.getString(12)+"~"+rs.getString(13)+"~"+rs.getString(14)+"~"+rs.getString(15)+"~"+rs.getString(16)+"~"+rs.getString(17)+"~"+rs.getString(18)+"~"+rs.getString(19));
//out.println(list);
			totreq = getCol(list,0); canreq = getCol(list,1); notreq = getCol(list,2); positions = getCol(list,3); allowedsubs = getCol(list,4); reqsub = getCol(list,5); totsubs = getCol(list,6); reqsub24 = getCol(list,7); subs24 = getCol(list,8); shcount = getCol(list,9); shzero = (reqsub - getCol(list,10)); sh24 = getCol(list,11); intcount = getCol(list,12); int24 = getCol(list,13); intbackcount = getCol(list,14); offcount = getCol(list,15); badcount = getCol(list,16); startcount = getCol(list,18); fillbyclient = getCol(list,17);  subs48 = totsubs-subs24;  sh48 = shcount-sh24; int48 = intcount-int24;

						
						array.put(getObject("Jobs (Not Cancelled)",totreq,""));
				
						array.put(getObject("Jobs Cancelled",canreq,"")); 
										
						array.put(getObject("Jobs Declined",notreq,"")); 					
					

						array.put(getObject("Positions",positions,"")); 
						

											

						if(company.equals("13226")) allowedsubs = totreq * 2;

						array.put(getObject("Subs allowed",allowedsubs,""));
						

						


						array.put(getObject("Job W/O Subs",	(totreq-reqsub),	getPercentage(totreq, (totreq-reqsub))+"% of jobs"));
						

						array.put(getObject("Jobs with subs" ,reqsub , getPercentage(totreq, reqsub)+"% of jobs"));
						

						array.put(getObject("Jobs with subs in 24 hours",reqsub24,getPercentage(totreq, reqsub24)+"%  of jobs"));
						


						array.put(getObject("Subs",totsubs,getRatio(positions, totsubs)+" : 1    subs per position"));
						

						array.put(getObject("Jobs with Zero Shortlists",shzero,+getPercentage(totreq,shzero)+"%  of jobs"));						
						


						array.put(getObject("Shortlists",+shcount,getPercentage(totsubs,shcount)+"% of subs"));
						

						

						array.put(getObject("Subs < 24Hrs",subs24 , getPercentage(totsubs,subs24)+"% of subs "));						
						

						array.put(getObject("Shortlist (Subs < 24Hrs)",sh24,getPercentage(subs24,sh24)+"%  of subs (< 24)"));						
						

						array.put(getObject("Subs > 24Hrs",subs48, getPercentage(totsubs,subs48)+"% of subs"));
						

						array.put(getObject("Shortlist (Subs > 24Hrs)", sh48, getPercentage(subs48,sh48)+"% of subs (>24)"));
						

						array.put(getObject("Interviews" ,intcount ," of "+getPercentage(totsubs,intcount)+"%  subs / "+getPercentage(shcount,intcount)+"% shortlist"));
						

						array.put(getObject("Interviews (Subs < 24Hrs) ",int24, "of "+getPercentage(intcount,int24)+"% interview / "+getPercentage(subs24,int24)+" % Subs ( < 24) / "+getPercentage(sh24,int24)+" % Shortlists ( < 24)"));
			

						array.put(getObject("Interviews (Subs > 24Hrs)", int48 ," of "+getPercentage(intcount,int48)+"%   interview   /  &nbsp; "+getPercentage(subs48,int48)+"%  Subs ( > 24)  /  "+getPercentage(sh48,int48)+" %  Shortlists ( > 24) "));
						
						 

						array.put(getObject("Interview backouts",intbackcount,getPercentage(intcount,intbackcount)+"%  of interviews "));
						 

						array.put(getObject("Offers",offcount,getPercentage(intcount,offcount)+" %  of interviews "));
						 

						array.put(getObject("Offer Fallouts",badcount,getPercentage(offcount,badcount)+"%  of offers "));
						 

				

					array.put(getObject("Fills",startcount,getPercentage1(positions,startcount)+"%  of Positions"));
					 
					

					array.put(getObject("Job filled by client",fillbyclient, "")); 
						

				
				out.println(array);

			
		
	 } 
		
		

		%>
	</div>
    
	

    </div>
</body>
</html>

<%!
public JSONObject getObject(String label , int column1 , String column2) {
	JSONObject obj = new JSONObject();
	obj.put("Label", label);
	obj.put("Column1", column1);
	obj.put("Column2", column2);

	return obj;
}

public int getCol(List <String> list ,  int col)
{
	int value=0;
		for(String l : list){
			
				try{
					if(col != 15 && col != 16 )
						if(l.split("~")[col] != null && !l.split("~")[col].equals("null") ) {  value = Integer.parseInt(l.split("~")[col]); break; }
					if(l.split("~")[col] != null && !l.split("~")[col].equals("null") ) {  value += Integer.parseInt(l.split("~")[col]);  }
				}catch(Exception e){System.out.println(e); }
			
		}// end for
		
	return value;
}



public int getPercentage(int tot, int val){

		//System.out.println("tot --> "+ tot +" value --> "+ val + " percentage --> "+ (val * 100 )/tot );
	if(tot !=0 ) return ((val * 100 )/tot);
	return 0;
}

public String getRatio(int tot, int val){
			DecimalFormat df=new DecimalFormat("#.#");
		//System.out.println("tot --> "+ tot +" value --> "+ val + " percentage --> "+ (val * 100 )/tot );
	if(tot !=0 ) return  df.format((double)(val )/tot);
	return "";
}

public String getPercentage1(int tot, int val){

		//System.out.println("tot --> "+ tot +" value --> "+ val + " percentage --> "+ String.format("%.01f",((float)val * 100 )/tot) );
	if(tot !=0 ) return String.format("%.01f",((float)val * 100 )/tot);
	return "";
}

%>
