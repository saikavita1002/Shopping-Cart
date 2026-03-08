<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<html>
<head>
<title>Shopping Cart Simulator</title>
<style>
    body{
        font-family: Arial;
        background-color: rgb(201, 207, 94);
        text-align: center;
        margin-top: 100px;
    }
    input, select{
        padding: 5px;
        margin: 5px;
    }
</style>
</head>

<body>

<h2>Online Shopping Cart</h2>

<form method="post">

Customer Name: <input type="text" name="name"><br><br>

<table border="1">
<tr>
<th>Item</th>
<th>Price</th>
<th>Quantity</th>
</tr>

<tr><td>Laptop</td><td>50000</td><td><input type="number" name="q1"></td></tr>
<tr><td>Mobile</td><td>20000</td><td><input type="number" name="q2"></td></tr>
<tr><td>Headphones</td><td>2000</td><td><input type="number" name="q3"></td></tr>
<tr><td>Keyboard</td><td>1000</td><td><input type="number" name="q4"></td></tr>
<tr><td>Mouse</td><td>500</td><td><input type="number" name="q5"></td></tr>
<tr><td>Monitor</td><td>15000</td><td><input type="number" name="q6"></td></tr>
<tr><td>Printer</td><td>8000</td><td><input type="number" name="q7"></td></tr>
<tr><td>USB</td><td>700</td><td><input type="number" name="q8"></td></tr>

</table>

<br>
<input type="submit" value=" Add to cart">

</form>

<hr>

<%
String name=request.getParameter("name");

if(name!=null){

int p1=50000,p2=20000,p3=2000,p4=1000,p5=500,p6=15000,p7=8000,p8=700;

int q1=Integer.parseInt(request.getParameter("q1")==""?"0":request.getParameter("q1"));
int q2=Integer.parseInt(request.getParameter("q2")==""?"0":request.getParameter("q2"));
int q3=Integer.parseInt(request.getParameter("q3")==""?"0":request.getParameter("q3"));
int q4=Integer.parseInt(request.getParameter("q4")==""?"0":request.getParameter("q4"));
int q5=Integer.parseInt(request.getParameter("q5")==""?"0":request.getParameter("q5"));
int q6=Integer.parseInt(request.getParameter("q6")==""?"0":request.getParameter("q6"));
int q7=Integer.parseInt(request.getParameter("q7")==""?"0":request.getParameter("q7"));
int q8=Integer.parseInt(request.getParameter("q8")==""?"0":request.getParameter("q8"));

int items=0;
int totalQty=0;

int prices[]={p1,p2,p3,p4,p5,p6,p7,p8};
int qty[]={q1,q2,q3,q4,q5,q6,q7,q8};
String names[]={"Laptop","Mobile","Headphones","Keyboard","Mouse","Monitor","Printer","USB"};

int total=0;

for(int i=0;i<8;i++)
{
if(qty[i]>0)
{
items++;
totalQty+=qty[i];
total+=qty[i]*prices[i];
}
}
%>

<h3>Customer: <%=name%></h3>

<table border="1">
<tr>
<th>Item</th>
<th>Quantity</th>
<th>Price</th>
</tr>

<%
for(int i=0;i<8;i++)
{
if(qty[i]>0)
{
%>

<tr>
<td><%=names[i]%></td>
<td><%=qty[i]%></td>
<td><%=qty[i]*prices[i]%></td>
</tr>

<%
}
}
%>

</table>

<br>

<h3>No. of Items Selected: <%=items%></h3>
<h3>Total Quantity: <%=totalQty%></h3>
<h3>Total Amount: ₹ <%=total%></h3>

<%
}
%>

</body>
</html>