<?php require_once("../includes/header.php"); ?>

<?php
$a = tr_input("a");
$status = $status_desc = "";

$trans_id = $_SESSION["trans_id"];

$btn_class = "danger";

$result = $db->select("transaction_log", "WHERE id = '$trans_id'", "*", "");
if(count_rows($result) == 1){
$row = fetch_data($result);
$order_id = $row["order_id"];
$user_id = $row["user_id"];
$trans_ref = $row["txnref"];
$amount = $row["amount"];
$payment_means = $row["payment_means"];
$confirmed = $row["confirmed"];
$invoice_no = in_table("invoice_no","cart_orders","WHERE id='{$order_id}'","invoice_no");

$success = 0;
$fail = 1;

$success_hash = sha1($trans_ref.$trans_id.$success);
$fail_hash = sha1($trans_ref.$trans_id.$fail);

$status = ($a == $success_hash)?"<div class=\"btn btn-success\">Successful</div>":"<div class=\"btn btn-danger\">Not Successful! Try again later.</div>";
$status_description = ($a == $success_hash)?"Successful":"Not Successful";
$resp = ($a == $success_hash)?"yes":"no";

if($confirmed == 0){

$data_array = array(
"resp" => $resp,
"description" => $status_description,
);
$db->update($data_array, "transaction_log", "id = '$trans_id'");

if($a == $success_hash){

$btn_class = "success";

$data_array = array(
"payment_option" => 4,
"status" => 1,
"date_confirmed" => $date_time
);
$db->update($data_array, "cart_orders", "id = '$order_id'");

///=====Send mail==================//
$to = "{$user_email}";
$subject = "Successful Payment - BitCoin [#{$trans_ref}]";
$message = "<p>Dear {$username}, this is to inform you that your payment of $" . formatNumber($amount) . " for items order with transaction reference no. #{$trans_ref} was successful and your order with invoice no. #{$invoice_no} has been confirmed.</p>
<p>Kindly login to your profile on {$domain}.</p>";
$message2 = $message;
$message = message_template();
$headers = "{$gen_name} <no-reply@{$domain}>";

send_mail(1);

$user_data_array = array(
"ticket_id" => "'$ticket_id'",
"sender_name" => "'$gen_name'",
"sender_email" => "'$gen_email'",
"recipient_name" => "'$username'",
"recipient_email" => "'$user_email'",
"subject" => "'$subject'",
"message" => "'$message2'",
"date_time" => "'$date_time'"
);
$db->insert($user_data_array, "users_messages");

$admin_data_array = array(
"ticket_id" => "'$ticket_id'",
"sender_name" => "'$gen_name'",
"sender_email" => "'$gen_email'",
"recipient_name" => "'$username'",
"recipient_email" => "'$user_email'",
"subject" => "'$subject'",
"message" => "'$message2'",
"date_time" => "'$date_time'"
);
$db->insert($admin_data_array, "admin_messages");
///======================================================//
}

}
?>

<style>
<!--
.content-container a.manage{
padding:10px;
color:#2387a0;
font-weight:bold;
}
.content-container a.manage:hover{
color:#127690;
text-decoration:none;
}
-->
</style>

<div class="home-body-wrapper"> 
<div class="container">

<!-- Content Body -->
<div class="col-md-2">
</div>
<div class="col-md-8 white-bg shadow padding-20">

<div class="body-header">Bitcoin <span>Payment Response</span></div>

<p><table class="table table-striped table-hover">
<tr><td class="bold" style="width:200px;">Transaction Ref.</td><td><?php echo $trans_ref; ?></td></tr>
<tr><td class="bold">Depositor&#039;s Name</td><td><?php echo $username; ?></td></tr>
<tr><td class="bold">Depositor&#039;s Email</td><td><?php echo $user_email; ?></td></tr>
<tr><td class="bold">Service</td><td>Payment for item order with invoice number #<?php echo $invoice_no; ?></td></tr>
<tr><td class="bold">Amount</td><td>$<?php echo formatNumber($amount); ?></td></tr>
<tr><td class="bold">Status Message</td><td><div class="btn btn-<?php echo $btn_class; ?>"><?php echo $status_description; ?></div></td></tr>
</table></p>

<p>Kindly view your orders <a href="<?php echo "{$directory}{$users}manage-orders/"; ?>" class="btn gen-btn">HERE</a>.</p>
</div>

<!-- Ends Content Body -->
</div>

</div>
</div>

<?php require_once("../includes/footer.php"); ?>