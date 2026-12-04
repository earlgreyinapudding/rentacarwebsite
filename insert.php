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
if(isset($_POST["price"], $_POST["Model"])){
$price=$_POST["price"];
$model=$_POST["Model"];
$SQL= INSERT INTO car_models (daily_rate, model_name) VALUES($price, $model);
if(!$result=$cnct->query($SQL)) {
die("Cannot run ths SQL Command <br />");
} else {
echo "<p>New record created successfully!!</p>";
}
?>
<?php
$result->free();
$cnct->close();
</body> 
</html>