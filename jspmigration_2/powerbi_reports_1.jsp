<%@include file="../Log/Log.jsp"%>
<%

String Userid = (String)session.getAttribute("Userid");
String Username = (String)session.getAttribute("Username");


if(Username == null || Username.equals("null")) response.sendRedirect("../Login.htm");

SaveMsg("Accessed Weekly GM PowerBI Report Page");
%>






<style type="text/css">

html, body, iframe { margin:0; padding:0; height:100%; }
</style>
<html>
<title>Weekly GM Trending by AM</title>
<body>
<% 
						if( Userid != null && (Userid.equals("63") || Userid.equals("61") || Userid.equals("46") || Userid.equals("62") || Userid.equals("2275") || Userid.equals("2057") || Userid.equals("1046") || Userid.equals("360") || Userid.equals("1651") || Userid.equals("2814")|| Userid.equals("906") || Userid.equals("126") || Userid.equals("2993") || Userid.equals("277") || Userid.equals("2668"))  ) { %>
<iframe title="ask consulting - My Portfolio & Headount GM" width="1200" height="573.5" src=" https://app.powerbi.com/view?r=eyJrIjoiYzBiOTE4YWUtNGZhMi00ZGIyLWE4ZmMtMWIyNjcwNmM3Y2ZkIiwidCI6ImVlY2Y4Yzg3LTZkZTktNDg3Mi05ZTAwLWQ0OTg2OGM4ZmExMiIsImMiOjN9" frameborder="0" allowFullScreen="true"></iframe>
<% } %>
</body>
</html>