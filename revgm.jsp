<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>

<%

	DataBase db = DataBase.getInstance();
	Connection con = null;
	PreparedStatement ptst=null,ptst1=null,ptst2=null,ptst3=null,ptst4=null, ptst5=null,ptst6=null,ptst7=null;
	ResultSet rs = null,rs1=null,rs2=null;

	String max_wedate="";
	SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
	SimpleDateFormat sdf1 = new SimpleDateFormat("MM-dd-yyyy");

	try{
		con = db.getConnection();


		ptst = con.prepareStatement("select distinct clientid , client  from active_contractor_revgm  order by client");
		ptst1 = con.prepareStatement("select distinct(accmngr) from active_contractor_revgm order by accmngr");
		ptst2 = con.prepareStatement("select max(we_date) from 	 active_contractor_revgm ");
		rs =ptst2.executeQuery();
		if(rs.next()) max_wedate = "<b>"+sdf1.format(sdf.parse(rs.getString(1)))+"</b>";
        
	}catch(Exception e){System.out.println(e); }



%>
<html>
<title>Revenue Gross Margin Report </title>
<link rel="stylesheet" href="../bs4/css/bootstrap.min.css">
<script src="../bs4/jquery.min.js"></script>
<script src="../bs4/js/bootstrap.bundle.min.js"></script>
<style>

	::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-thumb{border:3px solid rgba(0,0,0,0);background-color:#9DAABF;background-clip:padding-box;border-radius:80px}::-webkit-scrollbar-thumb:hover{background-color:#27303E}*{scrollbar-color: light;scrollbar-width: thin}
    body {
        font-family: Verdana,Arial,Helvetica,sans-serif!important;
        font-size: 11px !important;
    }
    #mainHead {
        height: 31px;
        margin-bottom: 5px;
        border-radius: 5px;
        background: linear-gradient(to right,#0083c5 0,#2cb0f3 80%);
        color: #fff;
        font-size: 13px;
        padding-top: 6px;
        margin: 3px 15px;
    }
    #accuickHomeBtn,#noHomeBtn, #dropBtn{
        display: none;
    }
	#revIframe {
		height: calc(100vh - 140px);
		border: 0;
		width: 100%;
	}
	.spinDiv {
		display: none;
		top: 48%;
		left: 48%;
		position: absolute;
	}.spinner-border {
		width: 50px;
		height: 50px;
	}
</style>
	<script src="../bs4/custom/js/goToHome.js?v=344"></script>
<script>

	$(document).ready(function(){		
		$('[name="grossBy"]').on('change', function() {
			$('#client,#accmngr').prop('required',false);
			$('#client, #accmngr').val('');
			if($('[name="grossBy"]:checked').val() == 'client'){
				$('#client').prop('required',true);
			} else if($('[name="grossBy"]:checked').val() == 'accmngr'){
				$('#accmngr').prop('required',true);
			}
		});
		$('#client').on('change', function() {
			$('[name="grossBy"]').prop('checked',false);
			$("[name='grossBy'][value='client']").prop("checked", true);
			$('#accmngr').val('');
			$('#client,#accmngr').prop('required',false);
			$('#accmngr').val('');
			$('#client').prop('required',true);
		});
		$('#accmngr').on('change', function() {
			$('[name="grossBy"]').prop('checked',false);
			$("[name='grossBy'][value='accmngr']").prop("checked", true);
			$('#client').val('');
			$('#accmngr,#client').prop('required',false);
			$('#client').val('');
			$('#accmngr').prop('required',true);
		});
        $('#form1').on('submit', function(e){
            e.preventDefault();
			let tempParam = '';
			if($('[name="grossBy"]:checked').val() == 'client'){
				tempParam += '&grossBy=client';
				tempParam += '&client=' +encodeURIComponent( $('#client').val());
				tempParam += '&clientName=' +encodeURIComponent( $("#client :selected").text());
			} else if($('[name="grossBy"]:checked').val() == 'accmngr'){
				tempParam += "&grossBy=accmngr";
				tempParam += "&accmngr=" + encodeURI($('#accmngr').val());
			} else if($('[name="grossBy"]:checked').val() == 'consolidate'){
				tempParam += '&grossBy=consolidate';
			}
			loadspin();
			$('#revIframe').attr('src', "revgm_getdata.jsp?year=" + $('#year').val() + tempParam);
        });
        $('iframe').on("load", function() {
            stopspin();
        });
	});
	
    function loadspin(){
        $('.iframeDiv').hide();
        $('.spinDiv').show();
    }
    function stopspin(){
        $('.spinDiv').hide();
        $('.iframeDiv').show();
    }
</script>

<body >

    <div id="mainHead" class="row">
        <div class="col-12 text-center">Revenue Gross Margin Reports
            <a href='javascript:void(0)' target='AccuickHome' id='accuickHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <a href='../Home1.jsp' target='AccuickHome' id='noHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <button type="button" id='dropBtn' class="btn btn-sm text-white border-white dropdown-toggle float-right py-0" data-toggle="dropdown">Open Tabs</button>
            <div id="linksDrop" class="dropdown-menu"></div>
		</div>
    </div>
    <div class='container-fluid px-3 py-0'>
		<form name='form1' id='form1'>

		<div class="row mx-auto mt-2 mb-3">
			<div class="col pr-0 form-inline" style="min-width: 720px;">
				<div class="form-check-inline">
					<label class="form-check-label">
						<input type="radio" class="form-check-input" name="grossBy" required value='client'>By Client
					</label>
				</div>
				<select id="client" name="client" class="form-control form-control-sm mr-4" style='max-width:150px'>
					<option value=''></option>
					<%
						rs = ptst.executeQuery();
						while(rs.next()) out.println("<option value='"+rs.getString(1)+"'>"+getName(rs.getString(2))+"</option>");
					%>
				</select>
				<div class="form-check-inline">
					<label class="form-check-label">
						<input type="radio" class="form-check-input" name="grossBy" required value='accmngr'>By Account Manager
					</label>
				</div>
				<select id="accmngr" name="accmngr" class="form-control form-control-sm mr-4" style='max-width:150px'>
					<option value=''></option>
					<%
					rs = ptst1.executeQuery();
					while(rs.next()) out.println("<option value=\""+rs.getString(1)+"\">"+rs.getString(1)+"</option>");
					%>
				</select>
				<div class="form-check-inline">
					<label class="form-check-label">
						<input type="radio" class="form-check-input" name="grossBy" required value='consolidate'>Consolidated Date
					</label>
				</div>
			</div>
			<div class="col pr-0" style="min-width: 150px;max-width: 150px">
				<div class="form-group">
					<label for="year" class="my-0 mr-1" style="padding-top: 5px;">Year:</label>
					<select id="year" name="year" class="form-control form-control-sm mr-3" required>
						<option value='2019'>2019</option>
						<option value='2020'>2020</option>
						<option value='2021'>2021</option>
						<option value='2022' >2022</option>
						<option value='2023' >2023</option>
						<option value='2024' >2024</option>
						<option value='2025' selected>2025</option>
						<option value='2026' >2026</option>
					</select>
				</div>
			</div>
			<div class="col pr-0" style="min-width: 250px;">
				<div class="form-group">
					<label for="toDate" class="my-0 ml-1 w-100 pt-1">&nbsp;</label>
					<button type="submit" class="btn btn-info btn-sm" style="max-height: 30px;">Get Data</button>
					<%-- <a class='downloadExcel mr-2 btn btn-sm btn-outline-info float-right mb-2 ml-3' onclick='downloadEXL()'>Export to Excel</a> --%>
				Data Updated till WE : <%= max_wedate %>
				</div>
			</div>
		</div>
		<div class="spinDiv" style="display: none;">
			<div class="spinner-border text-info"></div>
		</div>
		<div class="iframeDiv" style="display: none;">
			<iframe src='' id='revIframe'></iframe>
		</div>
	</div>
</body>

<%!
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