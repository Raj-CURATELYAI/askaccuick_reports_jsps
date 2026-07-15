<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>

<%@ page import="org.json.JSONArray, org.json.JSONObject,java.text.*" %>

<%




	SimpleDateFormat sdf= new SimpleDateFormat("yyyy-MM-dd");
	SimpleDateFormat sdf1 = new SimpleDateFormat("MM-dd-yyyy");
	SimpleDateFormat sdf2= new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

	DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null,ptst1=null,ptst2=null,ptst3=null,ptst4=null, ptst5=null,ptst6=null,ptst7=null;
    ResultSet rs = null,rs1=null,rs2=null;

	String company = request.getParameter("company");
	String compName = request.getParameter("compName");
	String date=request.getParameter("date");
	String date1=request.getParameter("date1");
	
	if(company == null ) company="";
	if(compName == null ) compName="";
	if(date == null ) date="01-01-2020";
	if(date1 == null ) date1="04-30-2020";
	List <String> list = new ArrayList<String>();

	String mergeids="", jobtype="", title="", loc="", billrate="",msg="";
	int offcount=0;

    try{
        con = db.getConnection();
		
		ptst = con.prepareStatement("select distinct user4_text from jobs j   where j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"'  and user4_text !=''  order by user4_text ");

		


	}catch(Exception e){System.out.println(e); }
%>


		<% 
		JSONArray array = new JSONArray();
		JSONObject obj = null;
		
		String title1="", openings1="";

		if(company != null && !company.equals("") ) { 

			rs =ptst.executeQuery();
			while(rs.next()) array.put(rs.getString(1));
				
			/*list.add(replaceAll(rs.getString(1))); 
			Set<String> set = new LinkedHashSet<String>(); 
			set.addAll(list);
			list.clear();
			list.addAll(set);
			for(String s :list)array.put(s);
			*/
			
		}

		 out.println(array);
	

%>
<%!

public String replaceAll(String name){
	String value="";

	value = name.replaceAll("\t","").trim();
	return value;
}
public String getPercentage(int tot, int val){

		DecimalFormat df = new DecimalFormat("###.00");
		double val1 =0.0;
		String value="";
		if(tot !=0 ) {
			val1 =  (double)(val * 100 )/tot;
			if(val1 == 0){
				value = "0";
			} else {
				value= df.format(val1);
			}
		}
		//System.out.println("tot --> "+ tot +" value --> "+ val + " percentage --> "+ (val * 100 )/tot );
	
	return value;
}
%>