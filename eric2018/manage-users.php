<?php if(!isset($_REQUEST["gh"])){ include_once("../includes/admin-header.php"); 
}else{ 
include_once("../includes/gen-header.php");
require_once("../includes/resize-image.php");
} ?>

<?php
//////////=============Add New User===================///////////////////////////////////////

$activate = tr_input("activate");
$unblock = tr_input("unblock");
$block = tr_input("block");

$add = nr_input("add");
$edit = nr_input("edit");
$view = nr_input("view");
$upload = tp_input("upload");
$name = tp_input("name");
$email = tp_input("email");
$password = tp_input("password");
$password2 = $password;
$check_user = tp_input("check_user");

$conf_password = tp_input("conf_password");
$reset = tp_input("reset");

$uniq_id = "";

if(!empty($activate)){
$uniq_id = $activate;
}else if(!empty($unblock)){
$uniq_id = $unblock;
}else if(!empty($block)){
$uniq_id = $block;
}else if(!empty($reset)){
$uniq_id = $reset;
}else if(!empty($edit)){
$uniq_id = $edit;
}else if(!empty($upload)){
$uniq_id = $upload;
}

$uniq_name = (!empty($uniq_id))?get_table_data("reg_users", $uniq_id, "name"):"";
$uniq_email = (!empty($uniq_id))?get_table_data("reg_users", $uniq_id, "email"):"";

if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($add) && !empty($name) && !empty($email) && filter_var($email, FILTER_VALIDATE_EMAIL) && !empty($password) && strlen($password) >= 5 && $check_user == $_SESSION["spam_checker"]){
	
$email = strtolower($email);
$password = sha1($password);

$result = $db->select("reg_users", "Where email = '{$email}'", "*", "");

if(count_rows($result) < 1){

$data_array = array(
"name" => "'$name'",
"email" => "'$email'",
"password" => "'$password'",
"date" => "'$date'",
"registered_by" => "'$id'"
);
$act = $db->insert($data_array, "reg_users");

$news_result = $db->select("newsletter", "Where email = '{$email}'", "*", "");
if(count_rows($news_result) < 1){
$newsletter_array = array(
"email" => "'$email'",
"date_time" => "'$date_time'"
);
$db->insert($newsletter_array, "newsletter");
}

if($act){

$activity = "Added a new user with the email: {$email}.";
$audit_data_array = array(
"user_id" => "'$id'",
"name" => "'$username'",
"email" => "'$user_email'",
"activity" => "'$activity'",
"date_time" => "'$date_time'"
);
$act = $db->insert($audit_data_array, "audit_log");

$error = 0;

$reg_id = in_table("id", "reg_users", "WHERE email = '$email'", "id");
$enc_email = sha1($email);

$to = "{$email}";
$subject = "Account Activation";
$message = "<p>Dear {$name},</p>
<p>Thank you. Your request for being registered on {$domain} has been granted and successfully acted upon.</p>
<p>Please confirm your registration request by following this link: {$directory}privates/login/a/{$reg_id}/b/{$enc_email}/</p>
<p>You may also copy and paste this link in the address bar of your browser.</p>
<p>Then you can log in to your user account with your email ({$email}) and password ({$password2})</p>";
$foot_note .= "<p>If you did not request for being registered on {$domain}, it means you are getting this message in error. Please delete it. No further action is necessary.</p>";
$message = message_template();
$headers = "{$gen_name} <no-reply@{$domain}>";
send_mail(1);

echo "<div class='success'>Account successfully created.</div>";
}else{
echo "<div class='not-success'>Error occured.</div>";
}

}else{
echo "<div class='not-success'>Email already exists.</div>";
}

}

if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($add) && (empty($name) or empty($email) or empty($password2) or empty($check_user))){
echo "<div class='not-success'>Not submitted! All the fields are required.</div>";
}else if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($add) && !empty($email) && !filter_var($email, FILTER_VALIDATE_EMAIL)){
echo "<div class='not-success'>Not submitted! Invalid  email format.</div>";
}else if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($add) && !empty($password2) && strlen($password2) < 5){
echo "<div class='not-success'>Not submitted! Password must be atleast 5 characters.</div>";
}else if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($add) && !empty($check_user) && $check_user != $_SESSION["spam_checker"]){
echo "<div class='not-success'>Not submitted! Incorrect check code.</div>";
}

////////Update User's Profile//////////////////////
if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($edit) && !empty($name)){

$data_array = array(
"name" => $name
);
$act = $db->update($data_array, "reg_users", "id = '$edit'");

if($act){

$activity = "Updated the profile of user " . user_id($edit) . ".";
$audit_data_array = array(
"user_id" => "'$id'",
"name" => "'$username'",
"email" => "'$user_email'",
"activity" => "'$activity'",
"date_time" => "'$date_time'"
);
$act = $db->insert($audit_data_array, "audit_log");

$error = 0;

$to = "{$uniq_email}";
$subject = "Profile Update";
$message = "<p>Dear {$name},</p>
<p>This is to notify you that your profile data has been modified by an admin user - {$username} ({$user_email}).</p>
<p>Thank you.</p>";
$message2 = $message;
$message = message_template();
$headers = "{$gen_name} <no-reply@{$domain}>";
send_mail(1);

$user_data_array = array(
"ticket_id" => "'$ticket_id'",
"sender_name" => "'$gen_name'",
"sender_email" => "'$gen_email'",
"recipient_name" => "'$uniq_name'",
"recipient_email" => "'$uniq_email'",
"subject" => "'$subject'",
"message" => "'$message2'",
"inbox" => "'1'",
"date_time" => "'$date_time'"
);
$db->insert($user_data_array, "users_messages");

$admin_data_array = array(
"ticket_id" => "'$ticket_id'",
"sender_name" => "'$gen_name'",
"sender_email" => "'$gen_email'",
"recipient_name" => "'$uniq_name'",
"recipient_email" => "'$uniq_email'",
"subject" => "'$subject'",
"message" => "'$message2'",
"sent" => "'1'",
"date_time" => "'$date_time'"
);
$db->insert($admin_data_array, "admin_messages");

echo "<div class='success'>Profile successfully updated.</div>";
}else{
echo "<div class='not-success'>Error occured.</div>";
}

}

if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($edit) && empty($name)){
echo "<div class='not-success'>Not submitted! All the fields are required.</div>";
}

//////////////////////////////////=====Block Or Unblock User============//////////////////////////////////////////
if($_SERVER['REQUEST_METHOD'] == "GET" && (!empty($unblock) || !empty($block))){

$used_val = (!empty($unblock))?0:1;

$data_array = array(
"blocked" => $used_val
);
$act = $db->update($data_array, "reg_users", "id = '$uniq_id'");

if($act){
$activity = (!empty($unblock))?"Unblocked user #" . user_id($uniq_id) . " to gain login access.":"Blocked user #" . user_id($uniq_id) . " from logging in.";
$audit_data_array = array(
"user_id" => "'$id'",
"name" => "'$username'",
"email" => "'$user_email'",
"activity" => "'$activity'",
"date_time" => "'$date_time'"
);
$db->insert($audit_data_array, "audit_log");

///=====Send mail==================//
$to = "{$uniq_email}";
$subject = (!empty($unblock))?"Account Activation Notice":"Account Deactivation Notice";
$message = (!empty($block))?"<p>Dear {$uniq_name},</p><p>This is to notify you that your account has been deactivated due to some reasons. Therefore, you can not log in with your email({$uniq_email}). Kindly contact the customer service for account activation.</p>":"<p>Dear {$uniq_name},</p><p>This is to notify you that your account has been activated. Your email({$uniq_email}) has just been confirmed. You can always log in with your email ({$uniq_email}) and password.</p>";
$message2 = $message;
$message = message_template();
$headers = "{$gen_name} <no-reply@{$domain}>";

send_mail(1);

$user_data_array = array(
"ticket_id" => "'$ticket_id'",
"sender_name" => "'$gen_name'",
"sender_email" => "'$gen_email'",
"recipient_name" => "'$uniq_name'",
"recipient_email" => "'$uniq_email'",
"subject" => "'$subject'",
"message" => "'$message2'",
"inbox" => "'1'",
"date_time" => "'$date_time'"
);
$db->insert($user_data_array, "users_messages");

$admin_data_array = array(
"ticket_id" => "'$ticket_id'",
"sender_name" => "'$gen_name'",
"sender_email" => "'$gen_email'",
"recipient_name" => "'$uniq_name'",
"recipient_email" => "'$uniq_email'",
"subject" => "'$subject'",
"message" => "'$message2'",
"sent" => "'1'",
"date_time" => "'$date_time'"
);
$db->insert($admin_data_array, "admin_messages");
///======================================================//

echo (!empty($unblock))?"<div class='success'>User successfully enabled.</div>":"<div class='success'>User successfully disabled.</div>";
}else{
echo "<div class='not-success'>Error. Unable to process data.</div>";
}

}

//////////////////////////////////=====Activate User============//////////////////////////////////////////
if($_SERVER['REQUEST_METHOD'] == "GET" && !empty($activate)){

$data_array = array(
"active" => 1
);
$act = $db->update($data_array, "reg_users", "id = '$activate'");

if($act){
$activity = "Activated a user - {$uniq_name}({$uniq_email}) with ID #" . user_id($uniq_id) . ".";
$audit_data_array = array(
"user_id" => "'$id'",
"name" => "'$username'",
"email" => "'$user_email'",
"activity" => "'$activity'",
"date_time" => "'$date_time'"
);
$db->insert($audit_data_array, "audit_log");

///=====Send mail==================//
$to = "{$uniq_email}";
$subject = "Successful Account Activation";
$message = "<p>Dear {$uniq_name}, this is to notify you that your account has been activated. Your email ({$uniq_email}) has just been confirmed. You can always log in with your email ({$uniq_email}) and password.</p>";
$message2 = $message;
$message = message_template();
$headers = "{$gen_name} <no-reply@{$domain}>";

send_mail(1);

$user_data_array = array(
"ticket_id" => "'$ticket_id'",
"sender_name" => "'$gen_name'",
"sender_email" => "'$gen_email'",
"recipient_name" => "'$uniq_name'",
"recipient_email" => "'$uniq_email'",
"subject" => "'$subject'",
"message" => "'$message2'",
"inbox" => "'1'",
"date_time" => "'$date_time'"
);
$db->insert($user_data_array, "users_messages");

$admin_data_array = array(
"ticket_id" => "'$ticket_id'",
"sender_name" => "'$gen_name'",
"sender_email" => "'$gen_email'",
"recipient_name" => "'$uniq_name'",
"recipient_email" => "'$uniq_email'",
"subject" => "'$subject'",
"message" => "'$message2'",
"sent" => "'1'",
"date_time" => "'$date_time'"
);
$db->insert($admin_data_array, "admin_messages");
///======================================================//

echo "<div class='success'>User successfully activated.</div>";
}else{
echo "<div class='not-success'>Error. Unable to activate user.</div>";
}

}

/////////////=================Reset Password for User=================/////////////
if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($reset) && !empty($password) && !empty($conf_password) && $password == $conf_password && strlen($password) >= 5){

$password = sha1($password);

$data_array = array(
"password" => $password
);
$act = $db->update($data_array, "reg_users", "id = '$reset'");

if($act){

$activity = "Reset password for " . user_id($uniq_id) . ".";
$audit_data_array = array(
"user_id" => "'$id'",
"name" => "'$username'",
"email" => "'$user_email'",
"activity" => "'$activity'",
"date_time" => "'$date_time'"
);
$db->insert($audit_data_array, "audit_log");

$error = 0;

///=====Send mail==================//
$to = "{$uniq_email}";
$subject = "Successful Password Reset";
$message = "<p>Dear {$uniq_name}, this is to notify you that your password has been reset to <b>{$password2}</b> . You can now log in with your email ({$uniq_email}) and the new password.</p>";
$message2 = $message;
$message = message_template();
$headers = "{$gen_name} <no-reply@{$domain}>";

send_mail(1);

$user_data_array = array(
"ticket_id" => "'$ticket_id'",
"sender_name" => "'$gen_name'",
"sender_email" => "'$gen_email'",
"recipient_name" => "'$uniq_name'",
"recipient_email" => "'$uniq_email'",
"subject" => "'$subject'",
"message" => "'$message2'",
"inbox" => "'1'",
"date_time" => "'$date_time'"
);
$db->insert($user_data_array, "users_messages");

$admin_data_array = array(
"ticket_id" => "'$ticket_id'",
"sender_name" => "'$gen_name'",
"sender_email" => "'$gen_email'",
"recipient_name" => "'$uniq_name'",
"recipient_email" => "'$uniq_email'",
"subject" => "'$subject'",
"message" => "'$message2'",
"sent" => "'1'",
"date_time" => "'$date_time'"
);
$db->insert($admin_data_array, "admin_messages");
///======================================================//

echo "<div class='success'>Password successfully updated for {$uniq_name} ({$uniq_email}).</div>";
}else{
echo "<div class='not-success'>Error occured.</div>";
}

}

if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($reset) && (empty($password2) or empty($conf_password))){
echo "<div class='not-success'>Not updated! All the fields are required.</div>";
}else if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($reset) && !empty($password2) && $password2 != $conf_password){
echo "<div class='not-success'>Not updated! Passwords do not match.</div>";
}else if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($reset) && !empty($password2) && strlen($password2) < 5){
echo "<div class='not-success'>Not updated! Password must be at least 5 digits.</div>";
}


$where = "WHERE id > '0'";

////////////////////////////////////////////////////******************************//////////////
$activities = tr_input("activities");
$table = (!empty($activities))?"admin_log":"reg_users";
$where = (!empty($activities))?"WHERE user_id = '{$activities}'":$where;
$result = $db->select("$table", "$where", "*", "ORDER BY id DESC");
$count = count_rows($result);

$per_view = (!empty($activities))?50:20;
if(empty($activities)){
$per_view = (!empty($no_of_rows))?$no_of_rows:$per_view;
}
$page_link = "{$admin}manage-users/pn/";
$link_suffix = (!empty($activities))?"/activities/{$activities}/":"/";
$style_class = "general-link";
page_numbers();

if(empty($view) && empty($activities) && empty($edit) && (empty($add) || (!empty($add) && $error == 0))){ ?>

<div class="page-title">Manage Registered Users (<?php echo formatQty(in_table("COUNT(id) AS Total","reg_users","$where","Total")); ?>) <a href="<?php echo $admin; ?>manage-users/add/1/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link float-right"><i class="fa fa-upload" aria-hidden="true"></i> New User</a></div>

<?php
$offset = ($per_view * $pn) - $per_view;

$result = $db->select("$table", "$where", "*", "ORDER BY id DESC", "LIMIT {$offset},{$per_view}");

if(count_rows($result) > 0){
?>
<div class="overflow">
<table class="table table-striped table-hover">
<thead>
<tr class="gen-title">
<th>ID</th>
<th style="width:50px">Picture</th>
<th>Name</th>
<th>Email</th>
<th>Last Login</th>
<th>Status</th>
<th>Activities</th>
<th style="width:30px;">Profile</th>
</tr>
</thead>
<tbody>
<?php
while($row = fetch_data($result)){
$get_id = $row["id"];
$user_id = user_id($get_id);
$name = $row["name"];
$email = $row["email"];
$date_time = ($row["date_time"] != "0000-00-00 00:00:00")?min_full_date($row["date_time"]):"Never logged in";
$active = $row["active"];
$blocked = $row["blocked"];
$status = "";
if($blocked == 1){
$status = "Blocked";
}else if($active == 1){
$status = "Active";
}else if($active == 0){
$status = "Not active";
}

$file_array = glob("../images/users/{$get_id}pic*.jpg");
$file_name = ($file_array)?"images/" . $file_array[0]:"images/post.jpg";
?>
<tr>
<td><?php echo $user_id; ?></td>
<td><img src="<?php echo $file_name; ?>" class="img-rounded"></td>
<td><?php echo $name; ?></td>
<td><?php echo $email; ?></td>
<td><?php echo $date_time; ?></td>
<td><?php echo $status; ?></td>
<td><a href="<?php echo $admin; ?>manage-users/activities/<?php echo $get_id; ?>/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link" title="View <?php echo $name; ?>&#039;s activities"><i class="fa fa-history" aria-hidden="true"></i> View Log</a></td>
<td><a href="<?php echo $admin; ?>manage-users/view/<?php echo $get_id; ?>/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link" title="View <?php echo $name; ?>&#039;s profile"><i class="fa fa-eye" aria-hidden="true"></i> View</a></td>
</tr>
<?php 
}
?>
</tbody>
</table>
</div>
<?php
echo ($last_page>1)?"<div class=\"page-nos\">" . $center_pages . "</div>":"";
}else{
echo "<div class='not-success'>No users found.</div>";
}

}

/////====================== View Activities===============////////
if(!empty($activities)){
$users_name = get_table_data("reg_users", $activities, "name");
$users_email = get_table_data("reg_users", $activities, "email");
?>
<div><a href="<?php echo $admin; ?>manage-users/pn/<?php echo $pn ?>/" class="btn gen-btn general-link"><i class="fa fa-arrow-left" aria-hidden="true"></i> Back to registered users list</a></div>
<?php
if(count_rows($result) > 0){
$row = fetch_data($result);
$get_id = $row["user_id"];
$user_id = user_id($get_id);
$name = $row["name"];
$email = $row["email"];

$file_array = glob("../images/users/{$get_id}pic*.jpg");
$file_name = ($file_array)?"images/" . $file_array[0]:"images/post.jpg";
?>
<style>
<!--
div table thead tr th, div table tr th, div table tbody tr td, div table tr td{
text-align:left !important;
}
-->
</style>
<div class="overflow">
<table class="table table-striped table-hover">
<thead>
<tr class="gen-title">
<th style="width:80px"><?php echo $user_id; ?></th>
<th style="width:120px"><img src="<?php echo $file_name; ?>" class="img-rounded"></th>
<th><?php echo "{$name} ({$email})"; ?></th>
</tr>
<tr>
<th colspan="2" class="center">Date and Time</th>
<th>Activities</th>
</tr>
</thead>
<tbody>
<?php
$offset = ($per_view * $pn) - $per_view;

$result = $db->select("$table", "$where", "*", "ORDER BY id DESC", "LIMIT {$offset},{$per_view}");

while($row = fetch_data($result)){
$activity = $row["activity"];
$activity_date = min_full_date($row["date_time"]);
?>
<tr>
<td colspan="2" class="center"><?php echo $activity_date; ?></td>
<td><?php echo $activity; ?></td>
</tr>
<?php 
}
?>
</tbody>
</table>
</div>
<?php
echo ($last_page>1)?"<div class=\"page-nos\">" . $center_pages . "</div>":"";
}else{
echo "<div class='not-success'>No activities found for {$users_name} ({$users_email}).</div>";
}

}

//=======================View User's Profile==============================//
if(!empty($view) && (empty($edit) || (!empty($edit) && $error == 0))){
$result = $db->select("reg_users", "WHERE id='$view'", "*", "");

if(count_rows($result) == 1){
$row = fetch_data($result);
$get_id = $row["id"];
$user_id = user_id($get_id);
$name = $row["name"];
$email = $row["email"];

$date_registered = full_date($row["date_registered"]);
$registered_by_id = $row["registered_by"];
$registered_by_name = ($registered_by_id > 0)?get_table_data("admin_data", $registered_by_id, "name"):"";
$registered_by_email = ($registered_by_id > 0)?get_table_data("admin_data", $registered_by_id, "email"):"";
$registered_by = ($registered_by_id > 0)?admin_id($registered_by_id) . " - {$registered_by_name} ({$registered_by_email})":"Self";
$logged_in = ($row["logged_in"] == 1)?"Yes":"No";
$active = $row["active"];
$blocked = $row["blocked"];
$status = "";
if($blocked == 1){
$status = "Blocked";
}else if($active == 1){
$status = "Active";
}else if($active == 0){
$status = "Not active";
}
$date_time = ($row["date_time"] != "0000-00-00 00:00:00")?full_date($row["date_time"]):"Never logged in";

$file_array = glob("../images/users/{$get_id}pic*.jpg");
$file_name = ($file_array)?"images/" . $file_array[0]:"images/post.jpg";
?>

<style>
<!--
div table thead tr th, div table tr th, div table tbody tr td, div table tr td{
text-align:left !important;
}
.table .reset-row{
display:none;
}
-->
</style>

<div><a href="<?php echo $admin; ?>manage-users/pn/<?php echo $pn ?>/" class="btn gen-btn general-link float-left"><i class="fa fa-arrow-left" aria-hidden="true"></i> Back to registered users list</a></div>
<table class="table table-striped table-hover">
<tr><td class="gen-title" colspan="2"><img src="<?php echo $file_name; ?>" class="img-rounded"></td></tr>
<tr><td style="width:175px;" class="gen-title"><i class="fa fa-user" aria-hidden="true"></i> User ID</td><td><?php echo $user_id; ?></td></tr>
<tr><td class="gen-title"><i class="fa fa-user" aria-hidden="true"></i> Full Name</td><td><?php echo $name; ?></td></tr>
<tr><td class="gen-title"><i class="fa fa-envelope" aria-hidden="true"></i> Registered Email</td><td><?php echo $email; ?></td></tr>
<tr><td class="gen-title"><i class="fa fa-user" aria-hidden="true"></i> Account Status</td><td><?php echo $status; ?></td></tr>
<tr><td class="gen-title"><i class="fa fa-calendar" aria-hidden="true"></i> Date Registered</td><td><?php echo $date_registered; ?></td></tr>
<tr><td class="gen-title"><i class="fa fa-user" aria-hidden="true"></i> Registered by</td><td><?php echo $registered_by; ?></td></tr>
<tr><td class="gen-title"><i class="fa fa-sign-in" aria-hidden="true"></i> Logged In</td><td><?php echo $logged_in; ?></td></tr>
<tr><td class="gen-title"><i class="fa fa-calendar" aria-hidden="true"></i> Last Login</td><td><?php echo $date_time; ?></td></tr>
<tr><td class="gen-title"><i class="fa fa-cog" aria-hidden="true"></i> Action</td><td><?php 
if($active == 0){ ?> 
<a href="<?php echo $admin; ?>manage-users/view/<?php echo $get_id; ?>/activate/<?php echo $get_id; ?>/pn/<?php echo $pn ?>/" class="btn gen-btn general-link"><i class="fa fa-check" aria-hidden="true"></i> Activate user</a> 
<?php
}

if($blocked == 0){ ?><a href="<?php echo $admin; ?>manage-users/view/<?php echo $get_id; ?>/block/<?php echo $get_id; ?>/pn/<?php echo $pn ?>/" class="btn gen-btn general-link"><i class="fa fa-times" aria-hidden="true"></i> Block user</a> <?php } 

if($blocked == 1){ ?> <a href="<?php echo $admin; ?>manage-users/view/<?php echo $get_id; ?>/unblock/<?php echo $get_id; ?>/pn/<?php echo $pn ?>/" class="btn gen-btn general-link"><i class="fa fa-check" aria-hidden="true"></i> Unblock user</a> <?php } 
?> 
<a onClick="javascript:$('.reset-row').slideToggle();" class="btn gen-btn"><i class="fa fa-lock" aria-hidden="true"></i> Reset password <i class="fa fa-angle-down" aria-hidden="true"></i></a>
<a href="<?php echo $admin; ?>manage-users/edit/<?php echo $get_id; ?>/pn/<?php echo $pn ?>/" class="btn gen-btn general-link"><i class="fa fa-pencil" aria-hidden="true"></i> Edit Profile</a></td></tr>
<tr><td colspan="2">

<form action="<?php echo $admin; ?>manage-users" class="general-form reset-row" id="form-div" method="post" runat="server" autocomplete="off" enctype="multipart/form-data" style="width:100%;">  
<div class="gen-title">Change <?php echo $name; ?>&#039;s Password</div>    

<input type="hidden" name="gh" value="1">
<input type="hidden" name="reset" value="<?php echo $get_id; ?>">
<input type="hidden" name="view" value="<?php echo $view; ?>">
<input type="hidden" name="pn" value="<?php echo $pn; ?>">

<div>
<label for="password">New Password (atleast 5 characters)</label>
<div class="form-group input-group">
<span class="input-group-addon"><i class="fa fa-lock"></i></span>
<input type="password" name="password" id="password" class="form-control" placeholder="Password to log in" required value="<?php check_inputted("password"); ?>">
</div>
</div>

<div>
<label for="conf_pass">Retype Password</label>
<div class="form-group input-group">
<span class="input-group-addon"><i class="fa fa-lock"></i></span>
<input type="password" name="conf_password" id="conf_password" class="form-control" placeholder="Retype password" required value="<?php check_inputted("conf_password"); ?>">
</div>
</div>
                     
<div class="submit-div">
<button class="btn gen-btn float-right" name="update"><i class="fa fa-upload"></i> Update</button>
</div>
</form>
</td></tr>
</table>

<?php
}else{
echo "<div class='not-success'>This user does not exist.</div>";
}
}

//=======================Add New User==============================//
if(!empty($add) && $error == 1){ ?>

<style>
<!--
.check-code{
color:#f00;
}
-->
</style>

<div><a href="<?php echo $admin; ?>manage-users/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link float-left"><i class="fa fa-arrow-left" aria-hidden="true"></i> Back to registered users list</a></div>

<form action="<?php echo $admin; ?>manage-users" method="post" class="general-form" id="form-div" runat="server" autocomplete="off" enctype="multipart/form-data">
<div class="gen-title">Add a New User</div>    

<div class="required">All fields are required.</div>

<input type="hidden" name="gh" value="1">
<input type="hidden" name="add" value="1">
<input type="hidden" name="pn" value="<?php echo $pn; ?>">

<div class="col-sm-6">
<label for="name">Full Name*</label>
<div class="form-group input-group"> 
<span class="input-group-addon"><i class="fa fa-user"></i></span>
<input type="text" name="name" id="name" class="form-control" placeholder="Type user&#039;s full name" value="<?php check_inputted("name"); ?>" required>
</div>
</div>

<div class="col-sm-6">
<label for="email">Email*</label>
<div class="form-group input-group">
<span class="input-group-addon"><i class="fa fa-envelope-o"></i></span>
<input type="email" name="email" id="email" class="form-control" placeholder="Email Address" required value="<?php check_inputted("email"); ?>">
</div>
</div>

<div class="col-sm-6">
<label for="password">Password (atleast 5 characters)*</label>
<div class="form-group input-group">
<span class="input-group-addon"><i class="fa fa-lock"></i></span>
<input type="password" name="password" id="password" class="form-control" placeholder="Your password for login" required value="<?php check_inputted("password"); ?>">
</div>
</div>

<div class="col-sm-6">
<label for="check_user">Type this check code below: <span class="check-code"><?php $_SESSION["spam_checker"] = rand(1001,9999); echo $_SESSION["spam_checker"]; ?></span></label>
<div class="form-group input-group">
<span class="input-group-addon"><i class="fa fa-code"></i></span>
<input type="text" name="check_user" id="check_user" class="form-control only_no"  maxlength="4" placeholder="Type the check code here" required value="">
</div>
</div>
                     
<div class="col-sm-12 submit-div">
<button class="btn gen-btn float-right" name="create"><i class="fa fa-upload"></i> Save</button>
</div>
</form>

<?php
}

//=======================Edit User==============================//
if(!empty($edit) && $error == 1){ 

$result = $db->select("reg_users", "Where id = '{$edit}'", "*", "");

if(count_rows($result) == 1){
$row = fetch_data($result);
$name = $row["name"];
?>

<div><a href="<?php echo $admin; ?>manage-users/view/<?php echo $edit; ?>/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link float-left"><i class="fa fa-arrow-left" aria-hidden="true"></i> Back to registered user&#039;s profile</a></div>

<form action="<?php echo $admin; ?>manage-users" method="post" class="general-form" id="form-div" runat="server" autocomplete="off" enctype="multipart/form-data">
<div class="gen-title">Edit User&#039;s Profile</div>    

<div class="required">All fields are required.</div>

<input type="hidden" name="gh" value="1">
<input type="hidden" name="view" value="<?php echo $edit; ?>">
<input type="hidden" name="edit" value="<?php echo $edit; ?>">
<input type="hidden" name="pn" value="<?php echo $pn; ?>">

<div class="col-sm-12">
<label for="name">Full Name</label>
<div class="form-group input-group"> 
<span class="input-group-addon"><i class="fa fa-user"></i></span>
<input type="text" name="name" id="name" class="form-control" placeholder="Type user&#039;s full name" value="<?php check_inputted("name", $name); ?>" required>
</div>
</div>
                  
<div class="col-sm-12 submit-div">
<button class="btn gen-btn float-right" name="create"><i class="fa fa-upload"></i> Update</button>
</div>
</form>

<?php
}
}
?>

<script src="js/general-form.js"></script>

<?php  if(!isset($_REQUEST["gh"])){?>

</div>
</div>

</div>
<?php require_once("../includes/portal-footer.php"); } ?>