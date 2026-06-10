<?php require_once("../includes/header.php"); 

$trans_id = $_SESSION["trans_id"];
$confirmed = in_table("confirmed","transaction_log","WHERE id='{$trans_id}'","confirmed");
$txnref = in_table("txnref","transaction_log","WHERE id='{$trans_id}'","txnref");
$order_id = in_table("order_id","transaction_log","WHERE id='{$trans_id}'","order_id");
$total = in_table("amount","transaction_log","WHERE id='{$trans_id}'","amount");
$invoice_no = in_table("invoice_no","cart_orders","WHERE id='{$order_id}'","invoice_no");

//Parameters returned
$order_number = tr_input("order_number");
$total = formatNumber($total);
$credit_card_processed = tr_input("credit_card_processed");
$key = tr_input("key");

$btn_class = "danger";

if(isset($order_number) && !empty($order_id)) {
$hashSecretWord = 'ZDg4ZmQ4MzctMzkzYy00OWUzLWEzYmYtZWU3NTlhYzU5MjQ2'; //2Checkout Secret Word
$hashSid = 203595002; //2Checkout account number
$hashTotal = $total; //Sale total to validate against
$hashOrder = $order_number; //2Checkout Order Number
$StringToHash = strtoupper(md5($hashSecretWord . $hashSid . $hashOrder . $hashTotal));

//$StringToHash == $key &&  echo "$StringToHash  -  $key  || $hashSecretWord - $hashSid - $hashOrder - $hashTotal";

$resp = ($credit_card_processed == "Y")?0:1;
$description = ($credit_card_processed == "Y")?"Successful":"Not Successful";

if($confirmed == 0){

$data_array = array(
"resp" => $resp,
"description" => $description,
"confirmed" => 1
);
$db->update($data_array, "transaction_log", "id = '$trans_id'");

if($credit_card_processed == "Y"){

$btn_class = "success";

$data_array = array(
"payment_option" => 2,
"status" => 1,
"date_confirmed" => $date_time

);
$db->update($data_array, "cart_orders", "id = '$order_id'");

///=====Send mail==================//
$to = "{$user_email}";
$subject = "Successful Payment - 2Checkout [#{$txnref}]";
$message = "<p>Dear {$username}, this is to inform you that your payment of $" . $total . " for items order with transaction reference no. #{$txnref} was successful and your order with invoice no. #{$invoice_no} has been confirmed.</p>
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

<div class="body-header">2Checkout <span>Payment Response</span></div>

<p><table class="table table-striped table-hover">
<tr><td class="bold" style="width:200px;">Transaction Ref.</td><td><?php echo $txnref; ?></td></tr>
<tr><td class="bold">Depositor&#039;s Name</td><td><?php echo $username; ?></td></tr>
<tr><td class="bold">Depositor&#039;s Email</td><td><?php echo $user_email; ?></td></tr>
<tr><td class="bold">Service</td><td>Payment for item order with invoice number #<?php echo $invoice_no; ?></td></tr>
<tr><td class="bold">Amount</td><td>$<?php echo $total; ?></td></tr>
<tr><td class="bold">Status Message</td><td><div class="btn btn-<?php echo $btn_class; ?>"><?php echo $description; ?></div></td></tr>
</table></p>

<p>Kindly view your orders <a href="<?php echo "{$directory}{$users}manage-orders/"; ?>" class="btn gen-btn">HERE</a>.</p>
</div>

<!-- Ends Content Body -->
</div>

</div>
</div>

<?php require_once("../includes/footer.php"); ?>