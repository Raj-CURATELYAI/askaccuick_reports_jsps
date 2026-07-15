<%@ page import="org.json.JSONArray, org.json.JSONObject,java.text.*" %>

<%!

public String nextAction(String sts, boolean undoflag){
	JSONArray array= null;
	JSONObject obj = null;
	String src="";

try{
			array = new JSONArray();	
//System.out.println("undoflag --> "+ undoflag);
		//if(!sts.equals("2")  && !sts.equals("3") &&  !sts.equals("8") && !sts.equals("11") &&   undoflag) array.put(add1(sts));

		//if(!sts.equals("2")  &&  undoflag) array.put(add1(sts));

	//shortlist
	if(sts.equals("2")) {
		array.put(add("3")); array.put(add("4")); array.put(add("8"));	array.put(add("6")); array.put(add("5")); array.put(add("7"));	array.put(add("10")); 	
	}

	//Contacted
	if(sts.equals("3")) {
		array.put(add("4")); array.put(add("8"));	array.put(add("6")); array.put(add("5")); 	array.put(add("10"));	
	}
	//Not Available
	if(sts.equals("6")) {
		array.put(add("4")); array.put(add("8"));		
	}
	//Not Interested
	if(sts.equals("5")) {
		array.put(add("4")); array.put(add("8"));		
	}
	// Not Qualified
	if(sts.equals("10")) {
		array.put(add("4")); array.put(add("8"));		
	}
	
	// submitted by compition
	if(sts.equals("7")) {
		array.put(add("4")); array.put(add("8"));		
	}

	// Pipeline
	if(sts.equals("4")) {
		array.put(add("5"));
		array.put(add("7"));
		array.put(add("8"));
		array.put(add("10"));
	}
	// Internal Submission
	if(sts.equals("8")) {
		array.put(add("18")); array.put(add("31"));	array.put(add("32"));	
	}

// AM/RM Left MSG
	if(sts.equals("32")) {
		array.put(add("18")); array.put(add("31"));		
	}

	// AM/RM Approved
	if(sts.equals("31")) {
		 array.put(add("11"));		
	}
	 //Intrenal Reject 

	//Client Sub
	if(sts.equals("11")) {
		array.put(add("19")); array.put(add("28")); array.put(add("20"));	 array.put(add("26"));	array.put(add("14"));	  array.put(add("17"));			
	}

// Client Withdrawn
	if(sts.equals("28")) {
		 array.put(add("11"));		
	}

	//Forward to HM
	if(sts.equals("14")) {
		array.put(add("28")); array.put(add("19")); array.put(add("20"));	array.put(add("21"));	 array.put(add("17"));	array.put(add("26"));		
	}

	//1st round interview
		if(sts.equals("20")) {
		array.put(add("28")); array.put(add("19")); array.put(add("21")); array.put(add("17"));	array.put(add("22"));		 array.put(add("13"));		//array.put(add("23")); array.put(add("16"));	
	}
	//2nd round interview
	if(sts.equals("21")) {
		array.put(add("28")); array.put(add("19")); array.put(add("17"));	array.put(add("22"));	array.put(add("24")); array.put(add("25"));	 array.put(add("13"));		//array.put(add("23")); array.put(add("16"));	
	}

	// 3rs round interview
	if(sts.equals("24")) {
		array.put(add("28")); array.put(add("19")); array.put(add("17"));	array.put(add("22")); array.put(add("25"));	 array.put(add("13"));		//array.put(add("23")); array.put(add("16"));	
	}
	// final rounf interview
	if(sts.equals("25")) {
		array.put(add("28")); array.put(add("19")); array.put(add("17"));	array.put(add("22"));	 array.put(add("13"));		//array.put(add("23")); array.put(add("16"));	
	}

	//Cleint Reject
	//Off Market
	//Interview No show
	// Start
	//Bad Delivery
	//Offer
		if(sts.equals("13") || sts.equals("26")){
			array.put(add("27")); array.put(add("16"));	array.put(add("29"));	
	}

	if(sts.equals("27")) {
			array.put(add("23")); array.put(add("16"));	
	}



	src= array.toString();
}catch(Exception e){System.out.println(e); }

	return src;
}

public JSONObject add1(String id){
	JSONObject obj=null;
		try{
			obj = new JSONObject();
			obj.put("id","-"+id);
			obj.put("name","Undo "+ getStatus(id));
		}catch(Exception e){System.out.println(e);}

	return obj;

}

public JSONObject add(String id){
	JSONObject obj=null;
		try{
			obj = new JSONObject();
			obj.put("id",id);
			obj.put("name",getStatus(id));
		}catch(Exception e){System.out.println(e);}

	return obj;

}
public String getStatus(String sts){

				if(sts.equals("1")) sts = "View"; 
				if(sts.equals("0") || sts.equals("2")) sts = "Shortlist"; 
				if(sts.equals("3")) sts = "Contacted"; 
				if(sts.equals("4")) sts = "Pipeline"; 
                if(sts.equals("5")) sts = "Not Interested"; 
				if(sts.equals("6")) sts = "Not Available"; 
				if(sts.equals("7")) sts = "Submitted by Competition"; 
				if(sts.equals("8")) sts = "Internal Submission";
				if(sts.equals("9")) sts = "Call First"; 
				if(sts.equals("10")) sts = "Not Qualified";

				if(sts.equals("11")) sts = "Client Submission";
				if(sts.equals("12")) sts = "Interview Requested";
				if(sts.equals("13")) sts = "Offer Made";
				if(sts.equals("14")) sts = "Forward to HM";
				if(sts.equals("15")) sts = "Placement";
				if(sts.equals("16")) sts = "Bad Delivery";
				if(sts.equals("17")) sts = "Off Market";
				if(sts.equals("18")) sts = "Internal Reject";
				if(sts.equals("19")) sts = "Client Reject";
				if(sts.equals("20")) sts = "1st Round Interview";

				if(sts.equals("21")) sts = "2nd Round Interview";
				if(sts.equals("22")) sts = "Interview No Show";
				if(sts.equals("23")) sts = "Start";

				if(sts.equals("24")) sts = "3rd Round Interview";

				if(sts.equals("25")) sts = "Final Round Interview";

				if(sts.equals("26")) sts = "Direct Offer"; //sts = "Direct Offer - No Interview";

				if(sts.equals("27")) sts = "Initiate Onboard";

				if(sts.equals("28")) sts = "Withdrawn";

				if(sts.equals("29")) sts = "Offer Rescinded";

				if(sts.equals("30")) sts = "Clone";

				if(sts.equals("31")) sts = "AM/RM Approved";
				if(sts.equals("32")) sts = "AM/RM Left MSG";
	

        return sts;
    }
public String getSource(String sts){
if(sts == null || sts.equals("null") || sts.equals("")) sts="Accuick";
				if(sts.equals("1")) sts = "Direct Recruit";
if(sts.equals("25")) sts = "LinkedIn";
if(sts.equals("3")) sts = "Monster";
if(sts.equals("4")) sts = "Off Shore - ASK/SS";
if(sts.equals("44")) sts = "Indeed";
if(sts.equals("26")) sts = "Sourcing/Direct Recruit";
if(sts.equals("27")) sts = "6 Figurejobs";
if(sts.equals("28")) sts = "EEG -- Mn";
if(sts.equals("29")) sts = "Craigs List";
if(sts.equals("19")) sts = "Computer Jobs";
if(sts.equals("30")) sts = "Ladders";
if(sts.equals("31")) sts = "CareerBuilder AD ";
if(sts.equals("32")) sts = "Dice";
if(sts.equals("24")) sts = "EEG -- CB";
if(sts.equals("33")) sts = "DailyResumes";
if(sts.equals("34")) sts = "Monster-DailyResumes";
if(sts.equals("35")) sts = "Dice-DailyResumes";
if(sts.equals("21")) sts = "Free Boards";
if(sts.equals("36")) sts = "Maxhire";
if(sts.equals("23")) sts = "Vendor Partner";
if(sts.equals("37")) sts = "Personal Network";
if(sts.equals("38")) sts = "Referral";
if(sts.equals("39")) sts = "Web Site";
if(sts.equals("40")) sts = "Data Frenzy";
if(sts.equals("41")) sts = "Workopolis";
if(sts.equals("42")) sts = "Hot Jobs";
if(sts.equals("43")) sts = "Career Builder";
if(sts.equals("45")) sts = "Ruthies List";
if(sts.equals("46")) sts = "Broadbean";
if(sts.equals("47")) sts = "JobAdder";
if(sts.equals("48")) sts = "TalentHook";
if(sts.equals("49")) sts = "TheLadders";
if(sts.equals("50")) sts = "Sub-Vendor";
if(sts.equals("51")) sts = "ZipRecruiter";
if(sts.equals("52")) sts = "Volcanic";
if(sts.equals("53")) sts = "IncridibleMe";
if(sts.equals("54")) sts = "CSNinja";
if(sts.equals("55")) sts = "Pipl";
if(sts.equals("56")) sts = "Curately";
	

        return sts;
    }
	%>