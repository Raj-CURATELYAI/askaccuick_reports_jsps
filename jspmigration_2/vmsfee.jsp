
<%@ page import="java.util.*,java.io.*,java.util.Date,java.text.*"  %>

<%!

public Double getRound1(String val ){
	Double value=0.0;
	try{

		if(val.startsWith("-")) value=0.0;
		else value = Double.parseDouble(val);

	}catch(Exception e){System.out.println(e); }

	return value;
}


public String getRound(String val ){
	String value="";

DecimalFormat df = new DecimalFormat("###0.00");
	try{

		//value =  Double.parseDouble(val);
		//value = Math.round(value*1000)/1000;
		value =df.format(Double.parseDouble(val));
	}catch(Exception e){System.out.println(e); }

	return value;
}
public  String getGross(String billrate, String payrate, String compid , String taxterm ){
	String value="";
		String vms = getVMSFee(compid);
		//System.out.println("compid --> "+ compid + "vms --> " +vms);
		double burden = 0.0, adbillrate=0.0;
DecimalFormat df = new DecimalFormat("###0.00");
		//DecimalFormat df = new DecimalFormat("###0.00");
		//df.setMaximumFractionDigits(2);
		
		
		

		if(vms.equals("")) vms="0";
		if(!vms.equals("") && !billrate.equals("") && !payrate.equals("0") && !billrate.equals("0") && !payrate.equals("") ) {

			if(taxterm.equals("W2")) burden = Double.parseDouble(payrate)*1.20;
		

			if(taxterm.equals("C2C")) burden = Double.parseDouble(payrate)*1.05;

			if(compid.equals("9626") && taxterm.equals("W2")) burden = Double.parseDouble(payrate)*1.15;

			if(compid.equals("9581") && taxterm.equals("W2")) burden = Double.parseDouble(payrate)*1.45;

			//vms =  getDecimal(100/(100 -  Double.parseDouble(vms)));
			vms =  getDecimal1( (100 +  Double.parseDouble(vms))/100 );
			System.out.println("vms1 --> " +vms);

			adbillrate  =  Double.parseDouble(billrate) / Double.parseDouble(vms);

//System.out.println("burden --> "+  burden);
//System.out.println("corrected billrate --> "+   adbillrate );
//System.out.println("gross --> "+ (  adbillrate - burden ));
			value =  String.valueOf(df.format( adbillrate   - burden )) ;
			//value =  String.valueOf(Math.round ( ( Double.parseDouble(value)/Double.parseDouble(billrate) ) * 100 ) );
		}
//System.out.println("billrate --> "+ billrate +" payrate --> "+ payrate +" vmsfee --> "+ vms +" gross -->"+ value);
	return value;
}
public  Double getGM(String billrate, String payrate, String compid , String taxterm ){
	Double value=0.0;
		String vms = getVMSFee(compid);
		//System.out.println("vms --> " +vms);
		double burden = 0.0, adbillrate=0.0;

		DecimalFormat df = new DecimalFormat("###0.00");
		//df.setMaximumFractionDigits(2);
		
		//System.out.println("billrate --> "+ billrate +" payrate --> "+ payrate);

		if(!billrate.equals("") && !payrate.equals("") && !billrate.equals("0") && !payrate.equals("0")) {

		if(vms.equals("")) vms="0";
		if(!vms.equals("") && !billrate.equals("") && !payrate.equals("0") ) {

			if(taxterm.equals("W2")) burden = Double.parseDouble(payrate)*1.20;
			if(taxterm.equals("C2C")) burden = Double.parseDouble(payrate)*1.05;

			if(compid.equals("9626") && taxterm.equals("W2")) burden = Double.parseDouble(payrate)*1.15;
			if(compid.equals("9581") && taxterm.equals("W2")) burden = Double.parseDouble(payrate)*1.45;

		//	vms =  getDecimal(100/(100 -  Double.parseDouble(vms)));

		vms =  getDecimal1( (100 +  Double.parseDouble(vms))/100 );
			

			adbillrate  =  Double.parseDouble(billrate) / Double.parseDouble(vms);


			value =   adbillrate   - burden  ; 
			
			if(String.valueOf(value).startsWith("-")) value=0.0;
			
		}
		}// end if billrate payrate

	return value;
}
public String getDecimal(Double d){
	String val = String.valueOf(d);
	int start=0,end=0;
			start = val.indexOf(".");
			if(start != -1){
				try{
					val = val.substring(0,start+4);
				}catch(Exception e){System.out.println(e); }
			}
	return val;
}
public String getDecimal1(Double d){
	String val = String.valueOf(d);
	int start=0,end=0;
			start = val.indexOf(".");
			if(start != -1){
				try{
					val = val.substring(0,start+5);
				}catch(Exception e){System.out.println(e); }
			}
	return val;
}
public String getDecimal2(Double d){
	String val = String.valueOf(d);
	int start=0,end=0;
			start = val.indexOf(".");
			if(start != -1){
				try{
					val = val.substring(0,start+3);
				}catch(Exception e){System.out.println(e); }
			}
	return val;
}
public   String getVMSFee(String client){
		String value="";
		
			if(client.equals("10068")) value="1";
if(client.equals("9597")) value="1.028";
if(client.equals("12343")) value="1.0331";
if(client.equals("10594")) value="1";
if(client.equals("11846")) value="1";
if(client.equals("11406")) value="1";
if(client.equals("12361")) value="1.0225";
if(client.equals("10583")) value="1.034";
if(client.equals("10307")) value="1.02";
if(client.equals("11543")) value="1";
if(client.equals("1069")) value="1";
if(client.equals("9399")) value="1";
if(client.equals("3146")) value="1.0225";
if(client.equals("12338")) value="1.035";
if(client.equals("12812")) value="1.03";
if(client.equals("11680")) value="1.0275";
if(client.equals("10276")) value="1.0199";
if(client.equals("9626")) value="1.02";
if(client.equals("12363")) value="1.0325";
if(client.equals("12508")) value="1.027";
if(client.equals("12509")) value="1.045";
if(client.equals("9957")) value="1.039";
if(client.equals("12235")) value="1.03";
if(client.equals("790")) value="1.03";
if(client.equals("10061")) value="1.03";
if(client.equals("3404")) value="1.0225";
if(client.equals("12150")) value="1.035";
if(client.equals("13067")) value="1.03";
if(client.equals("610")) value="1";
if(client.equals("12956")) value="1.03";
if(client.equals("10812")) value="1.0199";
if(client.equals("12341")) value="1.0199";
	
if(client.equals("12345")) value="1.04";
	
if(client.equals("12955")) value="1.03";
if(client.equals("1733")) value="1.03";
if(client.equals("12152")) value="1.03";
if(client.equals("12368")) value="1.0155";
if(client.equals("1906")) value="1.13225";
if(client.equals("10765")) value="1.025";
if(client.equals("12380")) value="1.0185";
if(client.equals("12348")) value="1.03";
if(client.equals("12520")) value="1.05";
if(client.equals("12000")) value="1.0395";
if(client.equals("12470")) value="1.03";
if(client.equals("12349")) value="1.03";
if(client.equals("10459")) value="1.07";
if(client.equals("2612")) value="1.03";
if(client.equals("12502")) value="1.0195";
if(client.equals("12340")) value="1.035";
if(client.equals("12366")) value="1.027";
if(client.equals("11936")) value="1.03";
if(client.equals("12242")) value="1.04";
if(client.equals("11717")) value="1";
if(client.equals("11866")) value="1.0375";
if(client.equals("12355")) value="1.0195";
if(client.equals("12335")) value="1.0395";
if(client.equals("11617")) value="1";
if(client.equals("11356")) value="1.03";
if(client.equals("9581")) value="1";
if(client.equals("12544")) value="1.03314";
if(client.equals("13116")) value="1.03";
if(client.equals("13110")) value="1.032";
if(client.equals("9881")) value="1.03";
if(client.equals("2584")) value="1.025";
if(client.equals("9743")) value="1";
if(client.equals("12997")) value="1.028";

if(client.equals("13142")) value="1.03314";
if(client.equals("13172")) value="1";
if(client.equals("12943")) value="1.05";
if(client.equals("12244")) value="1";
if(client.equals("10852")) value="1.03";
if(client.equals("13100")) value="1.045";
if(client.equals("12488")) value="1.025";
if(client.equals("13180")) value="1";
if(client.equals("12613")) value="1.0275";

if(client.equals("13232")) value="1";
if(client.equals("13233")) value="1";
if(client.equals("13234")) value="1";
if(client.equals("13235")) value="1";


		return value;
	}

%>