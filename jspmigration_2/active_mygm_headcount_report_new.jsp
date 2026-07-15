<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<%@ include file="vmsfee.jsp" %> 
<!DOCTYPE html>
<html lang="en">
<head><title>MYGM Headcount Report</title>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="X-UA-Compatible" content="ie=edge">

<link rel="stylesheet" href="../bs4/css/bootstrap.min.css">
<script src="../bs4/jquery.min.js"></script>
<script src="../bs4/js/bootstrap.bundle.min.js"></script>

<script src="../bs4/plugin/tokenize2.min.js"></script>
<link rel="stylesheet" href="../bs4/plugin/tokenize2.css">
<script src="assets/js/active_mygm_headcount_report_new.js?v=8"></script>
<link rel="stylesheet" href="assets/css/active_mygm_headcount_report_new.css?v=8">

<link rel="stylesheet" href="../bs4/jquery-ui/jquery-ui.min.css">
<script src="../bs4/jquery-ui/jquery-ui.min.js"></script>

<script type="text/javascript" src="./excel1/shim.min.js"></script>

<script type="text/javascript" src="./excel1/xlsx.full.min.js"></script>

<script type="text/javascript" src="./excel1/Blob.js"></script>
<script type="text/javascript" src="./excel1/FileSaver.js"></script>
<script src="../bs4/custom/js/goToHome.js?v=344"></script>
<script src="../bs4/js/bootstrap.bundle.min.js"></script>
<script src="../bs4/plugin/chart/chart.min.js"></script>
<script src="../bs4/plugin/chart/chartjs-plugin-datalabels@2.0.0"></script>

<%

    
	String company = request.getParameter("company");
	String compid = request.getParameter("compid");
	//String recr = request.getParameter("recr");
	String action = request.getParameter("action");
	String status = request.getParameter("statusActive");
	String Userid = (String)session.getAttribute("Userid");
	String Username = (String)session.getAttribute("Username");
	// String fullname = request.getParameter("name");	
	String fullname = (String)session.getAttribute("fullname");	
	String role = (String)session.getAttribute("role");

		
	System.out.println("fullname --> "+ fullname);
	//if(Username == null || Username.equals("null")) response.sendRedirect("../Login.htm");

		String query="", query1="";
		if((status == null || status.equals("null") || status.equals("")) ) query = " and status = 1 ";

		if(status != null && status.equals("1")) query = " and status = 1";
		if(status != null && status.equals("0")) query = " and status = 0";

	

	if(company == null || company.equals("null") || company.equals("") || company.equals("All")) { company=""; compid=""; }
	if(status == null || status.equals("null") || status.equals("")) { status="1"; }

	if(company != null && !company.equals("null") &&  company.length()>0 ) { query += " and compid in ("+company+")";  query1 = " and clientid in("+company+")"; }
	
	
	//out.println("query --> "+ query);


    SimpleDateFormat sdf= new SimpleDateFormat("yyyy-MM-dd");
	SimpleDateFormat sdf1 = new SimpleDateFormat("MM-dd-yyyy");
	SimpleDateFormat sdf2= new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
	SimpleDateFormat sdf_1 = new SimpleDateFormat("MM/dd");

    


    DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null,ptst1=null,ptst2=null,ptst3=null,ptst4=null, ptst5=null, ptst6=null, ptst7=null, ptst_1 =null;
    ResultSet rs = null,rs1=null,rs2=null;
	ArrayList <String> users = new ArrayList<String>();
	ArrayList <String> recrs = new ArrayList<String>();

    try{
        con = db.getConnection();
        //ptst = con.prepareStatement("select * from active_contractor_latest_1 "+query +" order by client , hiredate");
		ptst1 = con.prepareStatement("select distinct compid, client from active_contractor_latest_1   order by client");	
		//System.out.println("select distinct positionid, name,clientid, billrate,payrate,gross from active_contractor_revgm where portfolio_manager=? and portfolio_payout='Commission' "+query1);
		//ptst2 = con.prepareStatement("select billrate,payrate,gross from active_contractor_revgm where portfolio_manager=? and portfolio_payout='Commission' and clientid=? and positionid=? and name=? order by we_date desc");

		ptst3 = con.prepareStatement("select distinct  positionid, name, clientid, client from active_contractor_revgm where "+query+" portfolio_payout='Bonus' and we_date in(select max(we_date) from active_contractor_revgm)  order by client");
		ptst4 = con.prepareStatement("select * from active_contractor_latest_1  where positionid=? and payrollname=? and compid=? ");
		ptst6 = con.prepareStatement("select * from active_contractor_latest_1  where payrollname=? and compid=? ");

		ptst5 = con.prepareStatement("select billrate,payrate,gross, accmngr,recr,placement_type, hours from active_contractor_revgm where "+query+" portfolio_payout='Bonus' and clientid=? and positionid=? and name=?  order by we_date desc");

		ptst7 = con.prepareStatement("select  gross,hours from active_contractor_revgm where "+query+"  portfolio_payout='Bonus' and clientid=? and positionid=? and name=?  ");
		ptst_1 = con.prepareStatement("select max(we_date) from active_contractor_revgm");
		


	}catch(Exception e) {System.out.println(e); }

	String positionid="",name="", billrate="",payrate="",gross="",clientid="", recr_type="", accmngr="", recr="", client="", placement_type="" , taxterm="",jobtitle="",reqno="",workorder="",hiredate="",estdate="",status1="";

	String max_date="";

	int active_recr=0,active_pass=0 , active_rel=0, active_portal=0,active_p2r=0;
	Double total_gm=0.0,gm_recr=0.0,gm_pass=0.0,recr_avg=0.0,pass_avg=0.0 , recr_bill=0.0, recr_pay=0.0 ,recr_gmp=0.0, pass_gmp=0.0, hours=0.0, hours1=0.0, gross1=0.0, gm_portal=0.0, gm_p2r=0.0, gm_rel=0.0 , tot_gross_hours=0.0;
	DecimalFormat df = new DecimalFormat("###0.00");

	rs =ptst_1.executeQuery();
	if(rs.next()) max_date = sdf_1.format(sdf.parse(rs.getString(1)));
%>

<script language='JavaScript'>
	var fullName = '<%=fullname%>';
	window.oncontextmenu = function () {
		alert('Mouse right click is Disabled')
		return false;
	}
	
        //alert('<%=company%>');
    
</script>
<style>
	
</style>
</head>
<body>

    <div class="loaderPage">
        <div class="spinner-border text-info"></div>
    </div>
    <div class="allpage">
		<div id="mainHead" class="row">
			<div class="col-12 text-center">MY GM Headcount Report (Weekly)
				<a href='javascript:void(0)' target='AccuickHome' id='accuickHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
				<a href='../Home1.jsp' target='AccuickHome' id='noHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
				<button type="button" id='dropBtn' class="btn btn-sm text-white border-white dropdown-toggle float-right py-0" data-toggle="dropdown">Open Tabs</button>
				<div id="linksDrop" class="dropdown-menu"></div>
			</div>
		</div>
		<div class="view">
		<div class="wrapper">
			<div class='container-fluid px-5 py-3'>
				<input type=hidden name='comptemp' id='comptemp' >
				<form id='myForm' name='myForm'>
					<input type=hidden name='compid' id='compid' >
					<input type=hidden name='action' id='action' value='Search'>
					
					<div class="row mx-auto mt-2 mb-3">
						
						<div class="col pr-0 col20">
							<div class="form-group">
								<label for="searchBy" class="my-0 mr-1" style="padding-top: 5px;">Search by:</label>
								<select type="text" id="searchBy" name="searchBy" class="form-control form-control-sm mr-3">
									<option value="Client">Client</option>
									<option value="Individual User" selected>Individual User</option>
									<option value="Portfolio Director">Portfolio Director</option>
									<option value="Delivery Director">Delivery Director</option>
									<option value="Delivery VP">Delivery VP</option>						
								</select>
							</div>
						</div>
						<div class="col pr-0" id="spinnerDiv">
							<div class="spinner-border text-info"></div>
						</div>
						<div class="col pr-0 hideAll" id="companiesList">
							<div class="form-group" style="margin-top: -4px">
								<label for="company" class="my-0 mr-1">&nbsp;</label>
								<select  id="company" name="company" class="form-control form-control-sm" multiple size="1">
									<%-- <option value="All">ALL</option> --%>
									<%
										rs =ptst1.executeQuery();
										while(rs.next()) out.println("<option value='"+ rs.getString(1)+"'>"+rs.getString(2)+"</option>");
									%>
								</select>
							</div>
						</div>
						<div class="col pr-0 hideAll" id="usersList" style="display: block;">
							<div class="form-group" style="margin-top: -4px">
								<label for="users" class="my-0 mr-1">&nbsp;</label>
								<select  id="users" name="users" class="form-control form-control-sm" multiple size="1">
									
								</select>
							</div>
						</div>
						<div class="col pr-0 hideAll col20" id="portDirList">
							<div class="form-group">
								<label for="portDirtUsers" class="my-0 mr-1" style="padding-top: 4px">&nbsp;</label>
								<select  id="portDirtUsers" name="portDirtUsers" class="form-control form-control-sm">
									<option value=""></option>
									<option value="Mike Nocella">Mike Nocella</option>
									<option value="Fahad Khawaja">Fahad Khawaja</option>
									<option value="Jennifer Roberts">Jennifer Roberts</option>
								</select>
							</div>
						</div>
						<div class="col pr-0 hideAll col20" id="deliveryDirList">
							<div class="form-group">
								<label for="delDirtUsers" class="my-0 mr-1" style="padding-top: 4px">&nbsp;</label>
								<select  id="delDirtUsers" name="delDirtUsers" class="form-control form-control-sm">
									<option value=""></option>
									<option value="adityap">Aditya Pinhgali</option>
									<option value="manishc">Manish Chandiramani</option>
									<option value="chhetrab">Chhetra Bahadur</option>
									<option value="madhurao">Madhusudhan Rao</option>
									<option value="sourabh">Sourabh Agrawal</option>
									<option value="monishankarn">Monishankar Nath</option>
									<option value="sboda">Sham Sunder Boda</option>
									<option value="someshm">Somesh Mathur</option>
								</select>
							</div>
						</div>
						<div class="col pr-0 hideAll col20" id="deliVpList">
							<div class="form-group">
								<label for="deliVpUsers" class="my-0 mr-1" style="padding-top: 4px">&nbsp;</label>
								<select  id="deliVpUsers" name="deliVpUsers" class="form-control form-control-sm">
									<option value=""></option>
									<option value="dkris">David Kris</option>
									<option value="jvish">Vidya Sagar</option>
									<option value="mnocella">Mike Nocella</option>
									<option value="fkhawaja">Fahad Khawaja</option>
									<option value="jroberts">Jennifer Roberts</option>
									<option value="mkarani">Manish Karani</option>
								</select>
							</div>
						</div>
                        <div class="col pr-0 hideAll col20" id='recrsList'>
                            <div class="spinner-border text-info mt-4" style="dispaly: none;"></div>
                            <div class="form-group recrList" style="dispaly: none;">
                                <label for="recruiter" class="my-0 mr-1" style="padding-top: 5px;">&nbsp;</label>
                                <select type="text" id="recruiter" name="recruiter" class="form-control form-control-sm mr-3" >					
                                </select>
                            </div>
                        </div>
						
						<div class="col text-left" style="max-width: 120px">
							<div class="form-group">
								<label for="getData" class="my-0 mr-1" style="padding-top: 5px;visibility: hidden">Get Data:</label>
								<button type="button" class="btn btn-info btn-sm d-block mt-1" onclick="getData()">Get Data</button>
							</div>
						</div>
						<div class="col-2 pr-0">
							<div class="form-group">
								<label for="fromDate" class="m-0">&nbsp;</label>
								<div class='d-flex'>
									<input type="text" id="fromDate" name="fromDate" placeholder="mm-dd-yyyy" class="form-control form-control-sm date mt-2"  >
								</div>
							</div>
						</div>
						<div class="col-2 pr-0">
							<div class="form-group">
								<label for="toDate" class="my-0 ml-1">&nbsp;</label>
								<div class=' d-flex'>
									<input type="text" id="toDate" name="toDate" placeholder="mm-dd-yyyy" class="form-control form-control-sm date mt-2"  >
								</div>
							</div>
						</div>
						<div class="col text-left" >
							<div class="form-group">
								<label for="getData" class="my-0 mr-1" style="padding-top: 5px;visibility: hidden">Get Graph Data:</label>
								<button type="button" class="btn btn-info btn-sm d-block mt-1" onclick="getChartsData()">Get Graph Data</button>
							</div>
						</div>
					</div>
					<div class="d-flex justify-content-start my-2 cards">
						<div class="card mx-3">
							<div class="card-header text-center align-content-center">
								<h6 class='mb-0'>Active HeadCount  <i><%=max_date%></i> </h6>
							</div>
							<div class="card-body pt-3">
								<div class='font-weight-bold text-info text-center pb-1' id='active_total'>&nbsp;</div>
								<div class='pb-2 d-flex justify-content-around card-text text-secondary'>
									<div>Portal</div>
									<div>Relationship</div>
									<div>P2R</div>
								</div>
								<div class='py-1 d-flex justify-content-around card-text'>
									<div class='font-weight-bold text-info' id='active_portal'>&nbsp;</div>
									<div class='font-weight-bold text-info' id='active_rel'>&nbsp;</div>
									<div class='font-weight-bold text-info' id='active_p2r'>&nbsp;</div>
								</div>
							</div>
						</div>
						<div class="card mx-3">
							<div class="card-header text-center align-content-center">
								<h6 class='mb-0'>Weekly GM <i><%=max_date%></i></h6>  
							</div>
							<div class="card-body">
									
									<div class='font-weight-bold text-info text-center pb-1' id='total_gm'>&nbsp;</div>
								<div class='pb-2 d-flex justify-content-around card-text text-secondary'>
									<div>Portal</div>
									<div>Relationship</div>
									<div>P2R</div>
								</div>
								<div class='py-1 d-flex justify-content-around card-text'>
									<div class='font-weight-bold text-info' id='gm_portal'>&nbsp;</div>
									<div class='font-weight-bold text-info' id='gm_rel'>&nbsp;</div>
									<div class='font-weight-bold text-info' id='gm_p2r'>&nbsp;</div>
								</div>
							</div>
						</div>

						<div class="card mx-3">
							<div class="card-header text-center align-content-center">
								<h6 class='mb-0'>Hourly GM <i><%=max_date%></i></h6>  
							</div>
							<div class="card-body">
									
									<div class='font-weight-bold text-info text-center pb-1' id='total_hr_gm'>&nbsp;</div>
								<div class='pb-2 d-flex justify-content-around card-text text-secondary'>
									<div>Portal</div>
									<div>Relationship</div>
									<div>P2R</div>
								</div>
								<div class='py-1 d-flex justify-content-around card-text'>
									<div class='font-weight-bold text-info' id='gm_hr_portal'>&nbsp;</div>
									<div class='font-weight-bold text-info' id='gm_hr_rel'>&nbsp;</div>
									<div class='font-weight-bold text-info' id='gm_hr_p2r'>&nbsp;</div>
								</div>
							</div>
						</div>


						<div id="chartDiv">
							<canvas id="myChartCanvas"></canvas>
						</div>

						<!--	<div class="card mx-3">
							<div class="card-header text-center align-content-center">
								<h6 class='mb-0'>Average Hourly GM</h6>
							</div>
							<div class="card-body">
								<div class='pb-2 d-flex justify-content-around card-text text-secondary'>
									<div>Recruited</div>
									<div>Passthru</div>
								</div>
								<div class='py-1 d-flex justify-content-around card-text'>
									<div class='font-weight-bold text-info' id='recr_avg'>&nbsp;</div>
									<div class='font-weight-bold text-info' id='pass_avg'>&nbsp;</div>
								</div>
							</div>
							</div>
							<div class="card mx-3">
								<div class="card-header text-center align-content-center">
									<h6 class='mb-0'>GM%</h6>
								</div>
								<div class="card-body">
									<div class='pb-2 d-flex justify-content-around card-text text-secondary'>
										<div>Recruited</div>
										<div>Passthru</div>
									</div>
									<div class='py-1 d-flex justify-content-around card-text'>
										<div class='font-weight-bold text-info' id='recr_gmp'>&nbsp;</div>
										<div class='font-weight-bold text-info' id='pass_gmp'>&nbsp;</div>
									</div>
								</div>
							</div>
							<div class="card mx-3">
							<div class="card-header text-center align-content-center">
								<h6 class='mb-0'>Avg Bill vs Avg Pay</h6>
							</div>
							<div class="card-body">
								<div class='pb-2 d-flex justify-content-around card-text'>
									<div>Recruited</div>
								</div>
								<div class='py-1 d-flex justify-content-around card-text'>
									<div>
										<span class='font-weight-bold text-info' id='recr_bill'>&nbsp;</span>
										<span class='px-1'>VS</span>
										<span class='font-weight-bold text-info' id='recr_pay'>&nbsp;</span>
									</div>
								</div>
							</div>
						</div>-->
					</div>


					<!--<div class="form-inline mr-5">
						<label class='text-secondary' for="statusActive">Status:</label>
						<select class="form-control form-control-sm mx-2" id="statusActive" name="statusActive" onchange="getData()">
							<!-- <option value="" selected> ALL </option> 
							<option value="1">Active</option>
							<option value="0">In-Active</option>
						</select>
					</div> -->

				</form>
				<div id="showDiv">
					<div class='row mx-0'>
						<div class='pt-2 px-4 col-3'>
							<div class="filter form-group" style="margin-bottom:5px;">
								<div class="input-group">
									<div class="input-group-prepend">
									<span class="input-group-text"><img src="../bs4/fontawesome/svgs/solid/filter.svg" class="filtersvg"></span>
									</div>
									<input type="text" name="search" class="form-control form-control-sm" placeholder="Filter the list" id="filter">
								</div>
							</div>
						</div>
						<div class='col-9 pt-2 '>
							<a class='downloadExcel mr-2 btn btn-sm btn-outline-info float-right mb-2' onclick='downloadExcel()'>
								Export to Excel
							</a>
						</div>
						
					</div>
					<table id="Active_Contractors_List" class="tablesorter table table-sm table-hover" >
						<thead>
							<tr height=30><th></th><!--<th nowrap>Position ID</th>--><th nowrap  class="sticky-col first-col">Payroll Name</th><th nowrap class="sticky-col second-col">Client</th><!--<th nowrap>Personal Mobile</th><th nowrap>Home Phone</th><th nowrap>Personal Email</th>--><th nowrap>Tax Term</th><th nowrap>JobTitle</th><th nowrap>Client JobID</th><th nowrap>Workorder</th><th nowrap>Hire Date</th><!--<th nowrap>Actual End Date</th>--><th nowrap>Estimated End Date</th><th nowrap>Status</th><th nowrap>Bill Rate</th><th nowrap>Pay Rate</th><th nowrap>Gross</th><th nowrap>Hours</th><th nowrap>Account Manager</th><th nowrap>Recruiter</th><th nowrap>Placement Type</th></tr>
						</thead>
						<tbody>

						</tbody>
					</table>
				</div>
			</div>
		</div>
	</div>
	
    <div class="toast hide errorToast">
        <div class="toast-body">
			<svg xmlns="http://www.w3.org/2000/svg" aria-hidden="true" focusable="false" data-prefix="far" data-icon="times-circle" class="svg-inline--fa fa-times-circle fa-w-16" role="img" viewBox="0 0 512 512"><path fill="currentColor" d="M256 8C119 8 8 119 8 256s111 248 248 248 248-111 248-248S393 8 256 8zm0 448c-110.5 0-200-89.5-200-200S145.5 56 256 56s200 89.5 200 200-89.5 200-200 200zm101.8-262.2L295.6 256l62.2 62.2c4.7 4.7 4.7 12.3 0 17l-22.6 22.6c-4.7 4.7-12.3 4.7-17 0L256 295.6l-62.2 62.2c-4.7 4.7-12.3 4.7-17 0l-22.6-22.6c-4.7-4.7-4.7-12.3 0-17l62.2-62.2-62.2-62.2c-4.7-4.7-4.7-12.3 0-17l22.6-22.6c4.7-4.7 12.3-4.7 17 0l62.2 62.2 62.2-62.2c4.7-4.7 12.3-4.7 17 0l22.6 22.6c4.7 4.7 4.7 12.3 0 17z"></path></svg>
			<span id='errorMsg'></span>
        </div>
    </div>
	</body>
</html>

<script language='JavaScript'>
	// document.getElementById('active_portal').innerHTML = '<%=active_portal%>';
	// document.getElementById('active_p2r').innerHTML = '<%= active_p2r %>';
	// document.getElementById('active_rel').innerHTML = '<%= active_rel %>';
	// document.getElementById('active_total').innerHTML = '<%= (active_portal + active_rel + active_p2r) %>';
	// document.getElementById('total_gm').innerHTML = '<%=getFormat(total_gm)%>';
	// document.getElementById('gm_rel').innerHTML = '<%=getFormat(gm_rel)%>';
	// document.getElementById('gm_portal').innerHTML = '<%=getFormat(gm_portal)%>';
	// document.getElementById('gm_p2r').innerHTML = '<%=getFormat(gm_p2r)%>';


</script>

<%!

public String getFormat(Double val) {
	DecimalFormat df = new DecimalFormat("#,##,##0.00");
	String value="0";
	try{
		if(val.isNaN() == false) value = df.format(val);
	}catch(Exception e){System.out.println(e); }
//System.out.println("val --> "+ val +" value --> "+ value);
	return value;

}
public String getDate(String date){
	String value=date;
		
		if(value.indexOf("1900") != -1) value="";

	return value;
}

public String getActive(String val){
	String value="";
				if(val != null && val.equals("1")) value="Active"; else value="InActive";
	return value;
}
/*
public  String getGross(String billrate, String payrate, String compid , String taxterm ){
	String value="";
		String vms = getVMSFee(compid);
		System.out.println("vms --> " +vms);
		double burden = 0.0, adbillrate=0.0;

		DecimalFormat df = new DecimalFormat("###0.00");
		//df.setMaximumFractionDigits(2);
		
		System.out.println("billrate1 --> "+ billrate +" payrate1 --> "+ payrate);
		
		if(!billrate.equals("") && !payrate.equals("") && !billrate.equals("0") && !payrate.equals("0")) {

		if(vms.equals("")) vms="0";
		if(!vms.equals("") && !billrate.equals("") && !payrate.equals("0") ) {

			if(taxterm.equals("W2")) burden = Double.parseDouble(payrate)*1.20;
			if(taxterm.equals("C2C")) burden = Double.parseDouble(payrate)*1.05;

			if(compid.equals("9626") && taxterm.equals("W2")) burden = Double.parseDouble(payrate)*1.15;
			if(compid.equals("9581") && taxterm.equals("W2")) burden = Double.parseDouble(payrate)*1.45;

			//vms =  getDecimal(100/(100 -  Double.parseDouble(vms)));
			vms =  getDecimal1( (100 +  Double.parseDouble(vms))/100 );
			//System.out.println("vms1 --> " +vms);

			adbillrate  =  Double.parseDouble(billrate) / Double.parseDouble(vms);

System.out.println("burden --> "+  burden);
System.out.println("corrected billrate --> "+   adbillrate );
//System.out.println("gross --> "+ (  adbillrate - burden ));
			value =  String.valueOf(df.format( adbillrate   - burden )) ;
			value =  String.valueOf(Math.round ( ( Double.parseDouble(value)/Double.parseDouble(billrate) ) * 100 ) );

			if(value.startsWith("-")) value="0";
		}
		}// end if billrate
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
		
		System.out.println("billrate --> "+ billrate +" payrate --> "+ payrate);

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
	System.out.println("val --> "+ val);
	int start=0,end=0;
			start = val.indexOf(".");
			if(start != -1 && !val.equals("1.0")){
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
public   String getVMSFee(String client){
		String value="";
				if(client.equals("9399")) value="0";
if(client.equals("3146")) value="2.25";
if(client.equals("10068")) value="0";
if(client.equals("12338")) value="3.5";
if(client.equals("12544")) value="3.314";
if(client.equals("12812")) value="3";
if(client.equals("11680")) value="2.75";
if(client.equals("10276")) value="1.99";
if(client.equals("9626")) value="2";
if(client.equals("12363")) value="3.25";
if(client.equals("12238")) value="2.65";
if(client.equals("12509")) value="5";
if(client.equals("9743")) value="0";
if(client.equals("9957")) value="3.9";
if(client.equals("12366")) value="2.7";
if(client.equals("12508")) value="2.7";
if(client.equals("12235")) value="3";
if(client.equals("790")) value="3";
if(client.equals("12244")) value="0";
if(client.equals("10061")) value="3";
if(client.equals("3404")) value="2.25";
if(client.equals("13172")) value="0";
if(client.equals("12150")) value="3.5";
if(client.equals("12496")) value="5";
if(client.equals("12997")) value="2.8";
if(client.equals("1069")) value="0";
if(client.equals("610")) value="0";
if(client.equals("12956")) value="3";
if(client.equals("10812")) value="1.99";
if(client.equals("11406")) value="0";
if(client.equals("10594")) value="0";
if(client.equals("12247")) value="2.25";
if(client.equals("9581")) value="0";
if(client.equals("10583")) value="2.4";
if(client.equals("12345")) value="4";
if(client.equals("12341")) value="1.99";
if(client.equals("12345")) value="0";
if(client.equals("12955")) value="3";
if(client.equals("12152")) value="3";
if(client.equals("12368")) value="1.55";
if(client.equals("1906")) value="13.225";
if(client.equals("13116")) value="3";
if(client.equals("10307")) value="2";
if(client.equals("11543")) value="0";
if(client.equals("12943")) value="5";
if(client.equals("10765")) value="2.5";
if(client.equals("12380")) value="3.85";
if(client.equals("12343")) value="3.31";
if(client.equals("12348")) value="3";
if(client.equals("12520")) value="5";
if(client.equals("12355")) value="1.95";
if(client.equals("11866")) value="3.75";
if(client.equals("12000")) value="3.95";
if(client.equals("12470")) value="3";
if(client.equals("12349")) value="3";
if(client.equals("3390")) value="3.5";
if(client.equals("12659")) value="3.5";
if(client.equals("10459")) value="7";
if(client.equals("12351")) value="0";
if(client.equals("11846")) value="0";
if(client.equals("9597")) value="2.8";
if(client.equals("13110")) value="3.2";
if(client.equals("2612")) value="3";
if(client.equals("13142")) value="3.314";
if(client.equals("9881")) value="3";
if(client.equals("12502")) value="1.95";
if(client.equals("11358")) value="2";
if(client.equals("2584")) value="2.5";
if(client.equals("12242")) value="4";
if(client.equals("11936")) value="3";
if(client.equals("11717")) value="0";
if(client.equals("12335")) value="3.95";
if(client.equals("11617")) value="0";
if(client.equals("11356")) value="3";

		return value;
	}
*/
	public ArrayList<String> addUser(ResultSet rs){

		ArrayList <String> users = new ArrayList<String>();
		String user="";
		try{
				while(rs.next()){
					user = rs.getString(1);
					if(user.indexOf("/") != -1) { users.add(user.substring(0,user.indexOf("/"))); users.add(user.substring(user.indexOf("/")+1));  }
					else users.add(user);
				}

				Set<String> s = new LinkedHashSet<String>(users); 
				users = new ArrayList<String>();
				users.addAll(s);
		}catch(Exception e){System.out.println(e); }
	
		return users;
	}

	public ArrayList<String> getRecruiters(ResultSet rs){

		ArrayList <String> users = new ArrayList<String>();
		String user="";
		try{
				while(rs.next()){
					user = rs.getString(1);
					if(user.indexOf("/") != -1) { users.add(user.substring(0,user.indexOf("/"))); users.add(user.substring(user.indexOf("/")+1));  }
					else users.add(user);
				}

				Set<String> s = new LinkedHashSet<String>(users); 
				users = new ArrayList<String>();
				users.addAll(s);
		}catch(Exception e){System.out.println(e); }
	
		return users;
	}
%>