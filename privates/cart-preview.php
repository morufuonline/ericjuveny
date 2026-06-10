<?php require_once("../includes/header.php"); 

if(!isset($_SESSION["cart_details"]) || empty($_SESSION["cart_details"])){
redirect("{$directory}{$privates}checkout/");
}

$name = cart_tp_input("name"); 
$email = cart_tp_input("email"); 
$country = cart_tp_input("country"); 
$state = cart_tp_input("state"); 
$city = cart_tp_input("city"); 
$address = cart_tp_input("address"); 
$phone = cart_np_input("phone"); 
$delivery_option = cart_tp_input("delivery_option"); 
$payment_option = np_input("payment_option");
$selected_items = get_selected_items();
$sub_total = get_cart_total();

$new_delivery_option = in_table("price","delivery_options","WHERE id='$delivery_option'","price");
$delivery_option_title = in_table("delivery_option","delivery_options","WHERE id='$delivery_option'","delivery_option");

$total = $sub_total + $new_delivery_option;

$pod_title = in_table("payment_option","payment_options","WHERE id='1'","payment_option");
$two_checkout_title = in_table("payment_option","payment_options","WHERE id='2'","payment_option");
$bdt_title = in_table("payment_option","payment_options","WHERE id='3'","payment_option");
$bitcoin_title = in_table("payment_option","payment_options","WHERE id='4'","payment_option");

$payment_option_title = in_table("payment_option","payment_options","WHERE id='$payment_option'","payment_option");

if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($payment_option) && !empty($email)){

$data_array = array(
"user_id" => "'$id'",
"selected_items" => "'$selected_items'",
"sub_total" => "'$sub_total'",
"delivery_expenses" => "'$new_delivery_option'",
"name" => "'$name'",
"email" => "'$email'",
"country" => "'$country'",
"state" => "'$state'",
"city" => "'$city'",
"address" => "'$address'",
"phone" => "'$phone'",
"delivery_option" => "'$delivery_option'",
"payment_option" => "'$payment_option'",
"date_time" => "'$date_time'"
);
$act = $db->insert($data_array, "cart_orders");

$order_id = in_table("id","cart_orders","WHERE user_id='{$id}' AND date_time = '{$date_time}'","id");

$invoice_no = cart_inv_no($order_id);
$db->query("UPDATE cart_orders SET invoice_no = '$invoice_no' WHERE id = '{$order_id}'");

///=====Audit Log==================//////
$activity = "Made an order with invoice no. {$invoice_no}";
$audit_data_array = array(
"user_id" => "'$id'",
"name" => "'$username'",
"email" => "'$user_email'",
"activity" => "'$activity'",
"date_time" => "'$date_time'"
);
$db->insert($audit_data_array, "admin_log");

///=====Send mail==================//////
$to = "{$user_email}";
$subject = "New Order [#{$invoice_no}]";
$message = "<p>Dear {$username},<p> 
<p>Thank you for making an order. Your order is under review and we will get back to you soon.</p>
<p>Your order has a total amount of $" . formatNumber($total) . " with invoice no. #{$invoice_no}</p>
<p>You can login to your profile to view the order details <a href='{$directory}{$privates}login/'>HERE</a></p>";
$message2 = test_input($message);
$message = message_template();
$headers = "{$gen_name} <no-reply@{$domain}>";

send_mail();

$user_data_array = array(
"ticket_id" => "'$ticket_id'",
"sender_name" => "'$gen_name'",
"sender_email" => "'$gen_email'",
"recipient_name" => "'$username'",
"recipient_email" => "'$user_email'",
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
"recipient_name" => "'$username'",
"recipient_email" => "'$user_email'",
"subject" => "'$subject'",
"message" => "'$message2'",
"sent" => "'1'",
"date_time" => "'$date_time'"
);
$db->insert($admin_data_array, "admin_messages");
///////////////////////////////////////////////////////////

unset($_SESSION["cart"]);
unset($_SESSION["cart_details"]);

if($payment_option == 1 || $payment_option == 3){
redirect("{$directory}{$users}manage-orders/");
}else if($payment_option == 2){

$time = time() . $rand_no;
$txn_ref = trans_ref($time);
$description = "Payment for item order with invoice number #{$invoice_no}.";

$data_array = array(
"order_id" => "'$order_id'",
"user_id" => "'$id'",
"txnref" => "'$txn_ref'",
"amount" => "'$total'",
"payment_means" => "'2'",
"date_time" => "'$date_time'"
);
$db->insert($data_array, "transaction_log");

$trans_id = in_table("id","transaction_log","WHERE user_id='{$id}' AND txnref = '$txn_ref' AND date_time = '{$date_time}'","id");
$_SESSION["trans_id"] = $trans_id;
?>
<form name="payform" action="https://www.2checkout.com/checkout/purchase" method="post">
  <input type="hidden" name="sid" value="203595002" />
  <input type="hidden" name="mode" value="2CO" />
  <input type="hidden" name="li_0_type" value="product" />
  <input type="hidden" name="li_0_name" value="<?php echo $description; ?>" /> 
  <input type="hidden" name="li_0_price" value="<?php echo formatNumber($total); ?>" />
  <input type="hidden" name="currency_code" value="USD" />
  <input type="hidden" name="merchant_order_id" value="<?php echo $txn_ref; ?>" />
  <input type="hidden" name="x_receipt_link_url" value="<?php echo "{$directory}{$privates}response/"; ?>" />
</form>
<script>
<!--
var form = document.payform;
form.submit();
//-->
</script>

<?php
}else if($payment_option == 4){

$time = time() . $rand;
$trans_ref = trans_ref($time);

$suggested_memo = "Payment for item order with invoice number #{$invoice_no}.";

$data_array = array(
"order_id" => "'$order_id'",
"user_id" => "'$id'",
"txnref" => "'$trans_ref'",
"amount" => "'$total'",
"payment_means" => "'4'",
"date_time" => "'$date_time'"
);
$db->insert($data_array, "transaction_log");

$trans_id = in_table("id", "transaction_log", "WHERE user_id = '$id' AND txnref = '$trans_ref' AND date_time = '$date_time'", "id");
$_SESSION["trans_id"] = $trans_id;

$success_hash = sha1($trans_ref.$trans_id.$success);
$fail_hash = sha1($trans_ref.$trans_id.$fail);
?>
<form name="temp" action="https://www.coinpayments.net/index.php" method="post"> 
<input type="hidden" name="cmd" value="_pay_simple"> 
<input type="hidden" name="reset" value="1"> 
<input type="hidden" name="merchant" value="89f637cc5b8a3ca83a8a62ddb5755999"> 
<input type="hidden" name="currency" value="USD"> 
<input type="hidden" name="amountf" value="<?php echo $total; ?>"> 
<input type="hidden" name="invoice" value="<?php echo $trans_ref; ?>"> 
<input type="hidden" name="first_name" value="<?php echo $username; ?>"> 
<input type="hidden" name="last_name" value="<?php echo $username; ?>"> 
<input type="hidden" name="email" value="<?php echo $user_email; ?>"> 
<input type="hidden" name="ipn_url" value="<?php echo "{$directory}{$privates}bitcoin-response/"; ?>"> 
<input type="hidden" name="success_url" value="<?php "{$directory}{$privates}bitcoin-response/a/{$success_hash}/"; ?>"> 
<input type="hidden" name="cancel_url" value="<?php "{$directory}{$privates}bitcoin-response/a/{$fail_hash}/"; ?>"> 
<input type="hidden" name="item_name" value="<?php echo $suggested_memo; ?>"> 
</form>
<script>
<!--
document.temp.submit();
//-->
</script>
<?php
}

}
?>

<div class="home-body-wrapper"> 
<div class="container container2">
<div class="container-bg">
<div class="body-header2">Preview Order Details</div>
</div>
</div>
</div>

<div class="home-body-wrapper"> 
<div class="container white-bg shadow padding-20">

<div class="col-md-12">
<?php 
cart_items_display(1);
?>
<tr>
<td class="align-right" colspan="4">Delivery Charges($)</td>
<td class="align-right"><?php echo formatNumber($new_delivery_option); ?></td>
</tr>
<tr>
<th class="align-right" colspan="4">Total($)</th>
<th class="align-right"><?php echo formatNumber($total); ?></th>
</tr>
</tbody>
</table>
</div>
</div>

<form action="<?php echo $privates; ?>cart-preview/" method="post" runat="server" autocomplete="off" enctype="multipart/form-data">  
<div class="col-md-8">
<table class="table preview-table">
<tr>
<td><b>Full Name:</b> <?php echo $name; ?></td>
<td><b>Email:</b> <?php echo $email; ?></td>
</tr>
<tr>
<td colspan="2"><b>Delivery Address:</b> <?php echo "{$address}, {$city}, {$state}, {$country}. "; ?></td>
</tr>
<tr>
<td><b>Phone:</b> <?php echo $phone; ?></td>
<td><b>Delivery Option:</b> <?php echo $delivery_option_title; ?></td>
</tr>
</table>
</div>
<div class="col-md-4">

<h3 style="margin-top:0px;">Select a Payment Option*</h3>

<div class="align-center check-spam">(You are on demo)</div>

<div class="form-group">
<label style="font-size:16px"><input type="radio" name="payment_option" id="payment_option" required value="1">
 <?php echo $pod_title; ?></label>
</div>
<div class="form-group">
<label style="font-size:16px"><input type="radio" name="payment_option" id="payment_option" required value="2">
 <?php echo $two_checkout_title; ?></label>
</div>
<div class="form-group">
<label style="font-size:16px"><input type="radio" name="payment_option" id="payment_option" required value="4">
 <?php echo $bitcoin_title; ?></label>
</div>
<div class="form-group">
<label style="font-size:16px"><input type="radio" name="payment_option" id="payment_option" required value="3">
 <?php echo $bdt_title; ?></label>
</div>

</div>

<div class="col-sm-12 align-right">
<a class="btn gen-btn float-left" href="<?php echo $privates ?>checkout/"><i class="fa fa-arrow-left" aria-hidden="true"></i> Back</a>
<button class="btn gen-btn"><i class="fa fa-eye" aria-hidden="true"></i> Submit</button>
</div>
</form>


</div>
</div>

<script src="js/general-form.js"></script>

<?php require_once("../includes/footer.php"); ?>