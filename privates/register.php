<?php
require_once("../includes/login-header.php");

if(isset($_SESSION["login"])){
redirect("{$directory}{$users}");
}
if(isset($_SESSION["admin_login"])){
redirect("{$directory}{$admin}");
}
?>

<div class="home-body-wrapper"> 
<div class="container">

<div class="col-md-2">
</div>
<div class="col-md-8 subscribe">

<?php
$name = tp_input("name");
$email = tp_input("email");
$password = tp_input("password");
$password2 = $password;
$check_user = tp_input("check_user");

if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($name) && !empty($password) && strlen($password) >= 5 && !empty($email) && filter_var($email, FILTER_VALIDATE_EMAIL) && $check_user == $_SESSION["spam_checker"]){
	
$email = strtolower($email);
$password = sha1($password);

$email_exists = in_table("email", "reg_users", "WHERE email = '{$email}'", "email");

$result = $db->select("reg_users", "WHERE email = '{$email}'", "*", "");

if(count_rows($result) > 0){

echo "<div class='not-success'>Email already exists. Log <a href='{$privates}login/'>HERE</a> in instead.</div>";

}else{

$data_array = array(
"name" => "'$name'",
"email" => "'$email'",
"password" => "'$password'",
"date_registered" => "'$date_time'",
"logged_in" => "'1'",
"date_time" => "'$date_time'"
);
$act = $db->insert($data_array, "reg_users");

$news_result = $db->select("newsletter", "Where email = '{$email}'", "*", "");
if(count_rows($news_result) < 1){
$newsletter_array = array(
"name" => "'$name'",
"email" => "'$email'",
"date_time" => "'$date_time'"
);
$db->insert($newsletter_array, "newsletter");
}

if($act){

$reg_id = in_table("id", "reg_users", "WHERE email = '$email'", "id");
$enc_email = sha1($email);

$_SESSION["email"] = $email;
$_SESSION["name"] = $name;
$_SESSION["id"] = $reg_id;
$_SESSION["login"] = 1;

$activity = "Logged in to own account.";
$audit_data_array = array(
"user_id" => "'$reg_id'",
"name" => "'$name'",
"email" => "'$email'",
"activity" => "'$activity'",
"date_time" => "'$date_time'"
);
$db->insert($audit_data_array, "admin_log");

$error = 0;

if(isset($_SESSION['prev_url']) && !empty($_SESSION['prev_url'])){
$prev_url = $_SESSION['prev_url'];
}else{
$prev_url = $directory;
}

$to = "{$email}";
$subject = "Account Activation";
$message = "<p>Dear {$name},</p>
<p>Thank you for signing up for an account on {$domain}.</p>{
<p>Please confirm your registration request by following this link: <a href=\"{$directory}{$privates}login.php/a/{$reg_id}/b/{$enc_email}/\">{$directory}{$privates}login.php/a/{$reg_id}/b/{$enc_email}/</a></p>
<p>You may also copy and paste this link in the address bar of your browser.</p>";
$foot_note .= "<p>If you did not complete a registration form on {$domain}, it means you are getting this message in error. Please delete it. No further action is necessary.</p>";
$message = message_template();
$headers = "{$gen_name} <no-reply@{$domain}>";
send_mail();


?>

<form name="temp" action="<?php echo $prev_url; ?>" method="get"></form>
<script>
<!--
document.temp.submit();
//-->
</script>

<?php
}else{
echo "<div class='not-success'>Error occured.</div>";
}

}

}

if($_SERVER['REQUEST_METHOD'] == "POST" && (empty($name) || empty($email) || empty($password2) || empty($check_user))){
echo "<div class='not-success'>Not submitted! All the fields are required.</div>";
}else if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($email) && !filter_var($email, FILTER_VALIDATE_EMAIL)){
echo "<div class='not-success'>Not submitted! Invalid  email format.</div>";
}else if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($password2) && strlen($password2) < 5){
echo "<div class='not-success'>Not submitted! Password must be atleast 5 characters.</div>";
}else if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($check_user) && $check_user != $_SESSION["spam_checker"]){
echo "<div class='not-success'>Not submitted! Incorrect check code.</div>";
}

if(isset($_SESSION["msg"]) && !empty($_SESSION["msg"]) && empty($email)){
echo $_SESSION["msg"];
$_SESSION["msg"] = NULL;
unset($_SESSION["msg"]);
session_destroy();
}
?>

<form action="<?php echo $privates ?>register/" method="post" runat="server" autocomplete="off" enctype="multipart/form-data">  

<div class="special-title"><i class="fa fa-laptop"></i> Register your profile</div>

<div class="col-sm-6">
<label for="name">Full Name*</label>
<div class="form-group input-group">
<span class="input-group-addon"><i class="fa fa-user" aria-hidden="true"></i></span>
<input type="text" name="name" id="name" class="form-control" placeholder="Your Full Name" required value="<?php check_inputted("name"); ?>">
</div>
</div>

<div class="col-sm-6">
<label for="email">Email*</label>
<div class="form-group input-group">
<span class="input-group-addon"><i class="fa fa-envelope-o" aria-hidden="true"></i></span>
<input type="email" name="email" id="email" class="form-control" placeholder="Your E-mail Address" required value="<?php check_inputted("email"); ?>">
</div>
</div>

<div class="col-sm-6">
<label for="password">Password (atleast 5 characters)*</label>
<div class="form-group input-group">
<span class="input-group-addon"><i class="fa fa-lock" aria-hidden="true"></i></span>
<input type="password" name="password" id="password" class="form-control" placeholder="Your Password" required value="<?php check_inputted("password"); ?>">
</div>
</div>

<div class="col-sm-6">
<label for="check_user">Type this check code below: <span class="check-spam" style="color:#fff;"><?php $_SESSION["spam_checker"] = rand(1000,9999); echo $_SESSION["spam_checker"]; ?></span></label>
<div class="form-group input-group">
<span class="input-group-addon"><i class="fa fa-lock"></i></span>
<input type="text" name="check_user" id="check_user" class="form-control only-no"  maxlength="4" placeholder="Type the check code here" required value="">
</div>
</div>

<div class="col-sm-12 align-right">
<button class="btn special" name="send"><i class="fa fa-upload"></i> Register</button>
</div>

</form>

<script src="js/general-form.js"></script>

</div>

</div>
</div>

<?php require_once("../includes/footer.php"); ?>