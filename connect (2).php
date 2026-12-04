<!DOCTYPE html>
<html lang="en-ie">
<head>
<meta charset="utf-8">
<title>Drive Now (Cars)</title>
</head>
<body>
<?php
$host = "localhost";
$user = "root";
$pass = "";
$db= "db_ET4132_Group21";
$cnct= new mysqli($host,$user,$pass,$db); 
if($cnct->connect_errno>0) {
die ("Cannot access this database!!" <br />)
}
if(isset($_POST["carID"])) {
$ID=$_POST["carID"];
$sql="SELECT * FROM cars WHERE car_id= '$ID';"
if(!$result=$cnct->query($sql)) {
die("Cannot run SQL Command!! <br />");
}
echo "<table><tr><th>PHONE NO.</th>th>CAR</th><th>PRICE</th></tr>";
while($row=$result->fetchassoc())
{
$ID=$row["car_id"];
$Car=$row["model_name"];
$price=$row["daily_rate"];
echo "<tr><td>$ID</td><td>$Car</td><td>$price</td></tr>";
}
echo "</table>";
}
?>
<?php
$result->free();
$cnct->close();
</body>
</html>
