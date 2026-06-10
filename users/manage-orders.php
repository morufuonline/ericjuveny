<?php if(!isset($_REQUEST["gh"])){ include_once("../includes/user-header.php"); 
}else{ 
include_once("../includes/gen-header.php");
} ?>

<?php
$view = nr_input("view");
$pn = nr_input("pn");
$pay = nr_input("pay");
$notify = nr_input("notify");
$cancel = nr_input("cancel");
$payment_option = np_input("payment_option");

$payment_date = tp_input("payment_date");
$payment_mode = np_input("payment_mode");
$bank_name = tp_input("bank_name");
$bank_ref = tp_input("bank_ref");

/////////////==============Payment Notification====================/////////////////////
if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($notify) && !empty($payment_date) && !empty($payment_mode) && !empty($bank_name) && !empty($bank_ref)){

$invoice_no = in_table("invoice_no","cart_orders","WHERE id='{$notify}'","invoice_no");
$sub_total = in_table("sub_total","cart_orders","WHERE id='{$notify}'","sub_total");
$delivery_expenses = in_table("delivery_expenses","cart_orders","WHERE id='{$notify}'","delivery_expenses");
$total = $sub_total + $delivery_expenses;

$data_array = array(
"user_id" => "'$id'",
"invoice_no" => "'$invoice_no'",
"amount" => "'$total'",
"payment_date" => "'$payment_date'",
"payment_mode" => "'$payment_mode'",
"bank_name" => "'$bank_name'",
"bank_ref" => "'$bank_ref'",
"notification_date" => "'$date_time'"
);
$act = $db->insert($data_array, "payment_notifications");

if($act){

///=====Send mail==================//////
$to = "{$gen_email}";
$subject = "Payment Notification [#{$invoice_no}]";
$message = "<p>Dear Admin,<p> 
<p>A notice was recently sent regarding an order for a total amount of $" . formatNumber($total) . " with invoice no. #{$invoice_no}</p>
<p>Thank you.</p>";
$message = message_template();
$headers = "{$gen_name} <no-reply@{$domain}>";

send_mail();

$activity = "Sent payment notification on order with invoice #{$invoice_no}.";

$audit_data_array = array(
"user_id" => "'$id'",
"name" => "'$username'",
"email" => "'$user_email'",
"activity" => "'$activity'",
"date_time" => "'$date_time'"
);
$db->insert($audit_data_array, "admin_log");

$error = 0;

echo "<div class='success'>Payment notification has been successfully sent.</div>";

}else{
echo "<div class='not-success'>Error occured.</div>";
}

}

if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($notify) && (empty($payment_date) || empty($payment_mode) || empty($bank_name) || empty($bank_ref))){
echo "<div class='not-success'>Not submitted! All the fields are required.</div>";
}

///====== Make Payment ====///
if(!empty($pay) && !empty($payment_option)){

$invoice_no = in_table("invoice_no","cart_orders","WHERE id='{$pay}'","invoice_no");
$sub_total = in_table("sub_total","cart_orders","WHERE id='{$pay}'","sub_total");
$delivery_expenses = in_table("delivery_expenses","cart_orders","WHERE id='{$pay}'","delivery_expenses");
$total = $sub_total + $delivery_expenses;

if($payment_option == 2){

$time = time() . $rand_no;
$txn_ref = trans_ref($time);
$description = "Payment for item order with invoice number #{$invoice_no}.";

$data_array = array(
"order_id" => "'$pay'",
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
"order_id" => "'$pay'",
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


//////========== Cancel Order ============/////
if(!empty($cancel)){

$invoice_no = in_table("invoice_no","cart_orders","WHERE id='{$cancel}'","invoice_no");
$act = $db->query("UPDATE cart_orders SET status = '3', date_cancelled = '$date_time' WHERE id = '{$cancel}' AND user_id = '$id'");

if($act){
$activity = "Cancelled invoice #{$invoice_no}.";
$audit_data_array = array(
"user_id" => "'$id'",
"name" => "'$username'",
"email" => "'$user_email'",
"activity" => "'$activity'",
"date_time" => "'$date_time'"
);
$db->insert($audit_data_array, "admin_log");

$_SESSION["msg"] = "<div class='success'>Invoice #{$invoice_no} successfully cancelled.</div>";
redirect("{$directory}{$users}manage-orders/pn/{$pn}/");
}

}

////////////////////////////////////////////////////******************************//////////////

$result = $db->select("cart_orders", "WHERE user_id = '$id'", "*", "ORDER BY id DESC");

$per_view = 20;
$page_link = "{$users}manage-orders/pn/";
$link_suffix = "/";
$style_class = "general-link";
page_numbers();

if(isset($_SESSION["msg"]) && empty($cat_id) && empty($cancel)){
echo $_SESSION["msg"];
unset($_SESSION["msg"]);
}
?>

<?php
if(empty($view) && empty($pay) && empty($notify)){
?>

<div class="page-title">Manage Orders</div>

<?php
$offset = ($per_view * $pn) - $per_view;

$result = $db->select("cart_orders", "WHERE user_id = '$id'", "*", "ORDER BY id DESC", "LIMIT {$offset},{$per_view}");

if(count_rows($result) > 0){
?>
<table class="table table-striped table-hover">
<thead>
<tr class="gen-title">
<th>Order Date</th>
<th>Inv. No.</th>
<th>Delivery Option</th>
<th>Payment Option</th>
<th>Amount($)</th>
<th>Status</th>
<th colspan="2">Payment/Notify Us</th>
<th>View</th>
<th>Action</th>
</tr>
</thead>
<tbody>
<?php
while($row = fetch_data($result)){
$order_id = $row["id"];
$invoice_no = $row["invoice_no"];
$delivery_option = $row["delivery_option"];
$delivery_option = in_table("delivery_option","delivery_options","WHERE id = '{$delivery_option}'","delivery_option");
$payment_option = $row["payment_option"];
$payment_option = in_table("payment_option","payment_options","WHERE id = '{$payment_option}'","payment_option");
$sub_total = $row["sub_total"];
$delivery_expenses = $row["delivery_expenses"];
$load_status = $row["status"];
$status = "";
if($load_status == 0){
$status = "<div class=\"btn btn-danger\">Pending</div>";
}else if($load_status == 1){
$status = "<div class=\"btn btn-success\">Confirmed</div>";
}else if($load_status == 2){
$status = "<div class=\"btn btn-primary\">Delivered</div>";
}else if($load_status == 3){
$status = "<div class=\"btn btn-warning\">Cancelled</div>";
}
$order_date = min_full_date($row["date_time"]);
?>
<tr>
<td><?php echo $order_date; ?></td>
<td><?php echo $invoice_no; ?></td>
<td><?php echo $delivery_option; ?></td>
<td><?php echo $payment_option; ?></td>
<td><?php echo formatNumber($sub_total + $delivery_expenses); ?></td>
<td><?php echo $status; ?></td>
<td><?php if($load_status == 0){ ?> <a href="<?php echo $users; ?>manage-orders/notify/<?php echo $order_id; ?>/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link" title="Send us payment notification on order #<?php echo $invoice_no; ?>"><i class="fa fa-bullhorn" aria-hidden="true"></i> Notify Us</a> <?php } ?></td>
<td><?php if($load_status == 0){ ?> <a href="<?php echo $users; ?>manage-orders/pay/<?php echo $order_id; ?>/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link" title="Pay for order #<?php echo $invoice_no; ?>"><i class="fa fa-money" aria-hidden="true"></i> Pay Online</a> <?php } ?></td>
<td><a href="<?php echo $users; ?>manage-orders/view/<?php echo $order_id; ?>/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link" title="View order #<?php echo $invoice_no; ?>"><i class="fa fa-eye" aria-hidden="true"></i> View</a></td>
<td><?php if($load_status == 0){ ?><a onClick="javascript:my_confirm('Cancellation Confirmation','Are you sure you want to cancel order #<?php echo $invoice_no; ?>?','<?php echo $users; ?>manage-orders/cancel/<?php echo $order_id; ?>/pn/<?php echo $pn; ?>/');" class="btn gen-btn" title="Cancel order #<?php echo $invoice_no; ?>"><i class="fa fa-times" aria-hidden="true"></i> Cancel</a><?php } ?></td>
</tr>
<?php 
}
?>
</tbody>
</table>
<?php
echo ($last_page>1)?"<div class=\"page-nos\">" . $center_pages . "</div>":"";
}else{
echo "<div class='not-success'>No orders found at the moment.</div>";
}

}

//=======================View Item Details==============================//
if(!empty($view)){
$result = $db->select("cart_orders", "WHERE user_id = '$id' AND id='$view'", "*", "");

if(count_rows($result) == 1){
$row = fetch_data($result);
$order_id = $row["id"];
$invoice_no = $row["invoice_no"];
$selected_items = $row["selected_items"];
$sub_total = $row["sub_total"];
$delivery_expenses = $row["delivery_expenses"];
$name = $row["name"];
$email = $row["email"];
$country = $row["country"];
$state = $row["state"];
$city= $row["city"];
$address = $row["address"];
$phone = $row["phone"];
$delivery_option = $row["delivery_option"];
$delivery_option = in_table("delivery_option","delivery_options","WHERE id = '{$delivery_option}'","delivery_option");
$payment_option = $row["payment_option"];
$payment_option = in_table("payment_option","payment_options","WHERE id = '{$payment_option}'","payment_option");
$order_date = full_date($row["date_time"]);

$date_confirmed = ($row["date_confirmed"] != "0000-00-00 00:00:00")?full_date($row["date_confirmed"]):"";
$date_delivered = ($row["date_delivered"] != "0000-00-00 00:00:00")?full_date($row["date_delivered"]):"";
$date_cancelled = ($row["date_cancelled"] != "0000-00-00 00:00:00")?full_date($row["date_cancelled"]):"";

$load_status = $row["status"];
$status = "";
if($load_status == 0){
$status = "<div class=\"btn btn-danger\">Pending</div>";
}else if($load_status == 1){
$status = "<div class=\"btn btn-success\">Confirmed</div> on {$date_confirmed}";
}else if($load_status == 2){
$status = "<div class=\"btn btn-primary\">Delivered</div> on {$date_delivered}";
}else if($load_status == 3){
$status = "<div class=\"btn btn-warning\">Cancelled</div> on {$date_cancelled}";
}
?>

<div class="reply-content-wrapper">

<div><a href="<?php echo $users; ?>manage-orders/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link"><i class="fa fa-arrow-left"></i> Back to orders</a></div>

<div class="view-wrapper">

<div class="view-header">
<div class="header-img"><img src="images/avatar.png" ></div>
<div class="header-content">
<div class="view-title">Invoice #<?php echo $invoice_no; ?></div>
<div class="view-title-details">Ordered on: <?php echo $order_date; ?></div>
</div>
</div>

<div class="view-content">

<div class="body-header">Delivery <span>Details</span></div>
<table class="table preview-table">
<tr>
<td class="align-left"><b>Full Name:</b> <?php echo $name; ?></td>
<td class="align-left"><b>Email:</b> <?php echo $email; ?></td>
</tr>
<tr>
<td class="align-left"><b>Delivery Address:</b> <?php echo "{$address}, {$city}, {$state}, {$country}. "; ?></td>
<td class="align-left"><b>Phone:</b> <?php echo $phone; ?></td>
</tr>
<tr>
<td class="align-left"><b>Delivery Option:</b> <?php echo $delivery_option; ?></td>
<td class="align-left"><b>Status:</b> <?php echo $status; ?></td>
</tr>
</table>

<div class="body-header">Selected <span>Items</span></div>

<div class="auto-scroll">
<table class="table table-striped table-hover">
<thead><tr>
<th style="width:70px;"></th>
<th class="align-left">Description</th>
<th class="align-center" style="width:50px;">Qty</th>
<th class="align-center" style="width:70px;">Price($)</th>
<th class="align-center" style="width:70px;">Amount($)</th>
</tr></thead>
<tbody>
<?php 
$grand_total = 0;
$selected_items = explode(",",$selected_items);
foreach($selected_items as $value){
if(!empty($value)){
$new_selected_items = explode("#",$value);
$key = $new_selected_items[0];
$val = $new_selected_items[1];
$result = $db->select("items", "WHERE id='$key'", "*", "");
if(count_rows($result) == 1){
$row = fetch_data($result);
$item_condition = $row["item_condition"];
$item_condition_title = in_table("type","items_conditions","WHERE id='$item_condition'","type");
$item_condition_indicator = in_table("indicator","items_conditions","WHERE id='$item_condition'","indicator");
$added_by = $row["added_by"];
$item_name = $row["item_name"];
$item_price = $row["item_price"];
$total_price = $item_price * $val;
$grand_total += $total_price;
$slide_array1 = glob("../images/items-featured/{$key}_{$added_by}_item_featured_*.*");
$file_name = $slide_array1[0];
?>
<tr>
<td><img src="images/<?php echo $file_name; ?>" ></td>
<td class="align-left"><?php echo "<div class=\"btn btn-{$item_condition_indicator}\">{$item_condition_title}</div> {$item_name}"; ?></td>
<td class="align-center"><?php echo formatQty($val); ?></td>
<td class="align-right"><?php echo formatNumber($item_price); ?></td>
<td class="align-right"><?php echo formatNumber($total_price); ?></td>
</tr>
<?php
}
}

}
?>
<tr>
<th class="align-right" colspan="4">Sub-Total($)</th>
<th class="align-right"><?php echo formatNumber($sub_total); ?></th>
</tr>
<tr>
<tr>
<td class="align-right" colspan="4">Delivery Charges($)</td>
<td class="align-right"><?php echo formatNumber($delivery_expenses); ?></td>
</tr>
<tr>
<th class="align-right" colspan="4">Total($)</th>
<th class="align-right"><?php echo formatNumber($sub_total + $delivery_expenses); ?></th>
</tr>
</tbody>
</table>
</div>


</div>

</div>
</div>

<?php
}else{
echo "<div class='not-success'>No orders found at the moment.</div>";
}
}

//======================= Payment for Items ==============================//
if(!empty($pay)){
$result = $db->select("cart_orders", "WHERE user_id = '$id' AND id='$pay'", "*", "");

if(count_rows($result) == 1){
$row = fetch_data($result);
$order_id = $row["id"];
$invoice_no = $row["invoice_no"];
$selected_items = $row["selected_items"];
$sub_total = $row["sub_total"];
$delivery_expenses = $row["delivery_expenses"];
$name = $row["name"];
$email = $row["email"];
$country = $row["country"];
$state = $row["state"];
$city= $row["city"];
$address = $row["address"];
$phone = $row["phone"];
$delivery_option = $row["delivery_option"];
$delivery_option = in_table("delivery_option","delivery_options","WHERE id = '{$delivery_option}'","delivery_option");
$payment_option = $row["payment_option"];
$payment_option = in_table("payment_option","payment_options","WHERE id = '{$payment_option}'","payment_option");
$date_time = full_date($row["date_time"]);

$two_checkout_title = in_table("payment_option","payment_options","WHERE id='2'","payment_option");
$bitcoin_title = in_table("payment_option","payment_options","WHERE id='4'","payment_option");
?>

<div class="reply-content-wrapper">

<div><a href="<?php echo $users; ?>manage-orders/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link"><i class="fa fa-arrow-left"></i> Back to orders</a></div>

<div class="view-wrapper ">

<div class="view-header ">
<div class="header-img"><img src="images/avatar.png" ></div>
<div class="header-content">
<div class="view-title">Pay for Invoice #<?php echo $invoice_no; ?></div>
<div class="view-title-details">Ordered on: <?php echo $date_time; ?></div>
</div>
</div>

<div class="view-content">

<div class="body-header">Selected <span>Items</span></div>

<div class="auto-scroll">
<table class="table table-striped table-hover">
<thead><tr>
<th style="width:70px;"></th>
<th class="align-left">Description</th>
<th class="align-center" style="width:50px;">Qty</th>
<th class="align-center" style="width:70px;">Price($)</th>
<th class="align-center" style="width:70px;">Amount($)</th>
</tr></thead>
<tbody>
<?php 
$grand_total = 0;
$selected_items = explode(",",$selected_items);
foreach($selected_items as $value){
if(!empty($value)){
$new_selected_items = explode("#",$value);
$key = $new_selected_items[0];
$val = $new_selected_items[1];
$result = $db->select("items", "WHERE id='$key'", "*", "");
if(count_rows($result) == 1){
$row = fetch_data($result);
$item_condition = $row["item_condition"];
$item_condition_title = in_table("type","items_conditions","WHERE id='$item_condition'","type");
$item_condition_indicator = in_table("indicator","items_conditions","WHERE id='$item_condition'","indicator");
$added_by = $row["added_by"];
$item_name = $row["item_name"];
$item_price = $row["item_price"];
$total_price = $item_price * $val;
$grand_total += $total_price;
$slide_array1 = glob("../images/items-featured/{$key}_{$added_by}_item_featured_*.*");
$file_name = $slide_array1[0];
?>
<tr>
<td><img src="images/<?php echo $file_name; ?>" ></td>
<td class="align-left"><?php echo "<div class=\"btn btn-{$item_condition_indicator}\">{$item_condition_title}</div> {$item_name}"; ?></td>
<td class="align-center"><?php echo formatQty($val); ?></td>
<td class="align-right"><?php echo formatNumber($item_price); ?></td>
<td class="align-right"><?php echo formatNumber($total_price); ?></td>
</tr>
<?php
}
}

}
?>
<tr>
<th class="align-right" colspan="4">Sub-Total($)</th>
<th class="align-right"><?php echo formatNumber($sub_total); ?></th>
</tr>
<tr>
<tr>
<td class="align-right" colspan="4">Delivery Charges($)</td>
<td class="align-right"><?php echo formatNumber($delivery_expenses); ?></td>
</tr>
<tr>
<th class="align-right" colspan="4">Total($)</th>
<th class="align-right"><?php echo formatNumber($sub_total + $delivery_expenses); ?></th>
</tr>
</tbody>
</table>
</div>

<!-- Payment Form -->
<form action="<?php echo $users; ?>manage-orders/" class="general-form" id="form-div" method="post" runat="server" autocomplete="off" enctype="multipart/form-data">  
<input type="hidden" name="pay" value="<?php echo $pay; ?>">
<input type="hidden" name="gh" value="1"> 
<input type="hidden" name="pn" value="<?php echo $pn; ?>">
<div class="col-sm-7">
<div class="body-header">Delivery <span>Details</span></div>
<table class="table preview-table">
<tr><td class="align-left"><b>Full Name:</b> <?php echo $name; ?></td></tr>
<tr><td class="align-left"><b>Email:</b> <?php echo $email; ?></td></tr>
<tr><td class="align-left"><b>Delivery Address:</b> <?php echo "{$address}, {$city}, {$state}, {$country}. "; ?></td></tr>
<tr><td class="align-left"><b>Phone:</b> <?php echo $phone; ?></td></tr>
</table>
</div>
<div class="col-sm-5">

<div class="body-header">Select a <span>Payment Option*</span></div>

<div class="align-center" style="color:#f33;">(You are on demo)</div>

<div class="form-group">
<label style="font-size:16px"><input type="radio" name="payment_option" id="payment_option" required value="2">
 <?php echo $two_checkout_title; ?></label>
</div>
<div class="form-group">
<label style="font-size:16px"><input type="radio" name="payment_option" id="payment_option" required value="4">
 <?php echo $bitcoin_title; ?></label>
</div>

<div class="align-right">
<button class="btn gen-btn"><i class="fa fa-money" aria-hidden="true"></i> Pay</button>
</div>

</div>

</form>

<!-- Ends Payment Form -->

</div>

</div>
</div>

<?php
}else{
echo "<div class='not-success'>No orders found at the moment.</div>";
}
}

//======================= Payment Notification ==============================//
if(!empty($notify)){
$result = $db->select("cart_orders", "WHERE user_id = '$id' AND id='$notify'", "*", "");

if(count_rows($result) == 1){
$row = fetch_data($result);
$order_id = $row["id"];
$invoice_no = $row["invoice_no"];
$selected_items = $row["selected_items"];
$sub_total = $row["sub_total"];
$delivery_expenses = $row["delivery_expenses"];
$name = $row["name"];
$email = $row["email"];
$country = $row["country"];
$state = $row["state"];
$city= $row["city"];
$address = $row["address"];
$phone = $row["phone"];
$delivery_option = $row["delivery_option"];
$delivery_option = in_table("delivery_option","delivery_options","WHERE id = '{$delivery_option}'","delivery_option");
$payment_option = $row["payment_option"];
$payment_option = in_table("payment_option","payment_options","WHERE id = '{$payment_option}'","payment_option");
$order_date = full_date($row["date_time"]);
?>

<div class="reply-content-wrapper">

<div><a href="<?php echo $users; ?>manage-orders/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link"><i class="fa fa-arrow-left"></i> Back to orders</a></div>

<div class="view-wrapper ">

<div class="view-header ">
<div class="header-img"><img src="images/avatar.png" ></div>
<div class="header-content">
<div class="view-title">Payment Notification for Invoice #<?php echo $invoice_no; ?></div>
<div class="view-title-details">Ordered on: <?php echo $order_date; ?></div>
</div>
</div>

<div class="view-content">

<div class="body-header">Selected <span>Items</span></div>

<div class="auto-scroll">
<table class="table table-striped table-hover">
<thead><tr>
<th style="width:70px;"></th>
<th class="align-left">Description</th>
<th class="align-center" style="width:50px;">Qty</th>
<th class="align-center" style="width:70px;">Price($)</th>
<th class="align-center" style="width:70px;">Amount($)</th>
</tr></thead>
<tbody>
<?php 
$grand_total = 0;
$selected_items = explode(",",$selected_items);
foreach($selected_items as $value){
if(!empty($value)){
$new_selected_items = explode("#",$value);
$key = $new_selected_items[0];
$val = $new_selected_items[1];
$result = $db->select("items", "WHERE id='$key'", "*", "");
if(count_rows($result) == 1){
$row = fetch_data($result);
$item_condition = $row["item_condition"];
$item_condition_title = in_table("type","items_conditions","WHERE id='$item_condition'","type");
$item_condition_indicator = in_table("indicator","items_conditions","WHERE id='$item_condition'","indicator");
$added_by = $row["added_by"];
$item_name = $row["item_name"];
$item_price = $row["item_price"];
$total_price = $item_price * $val;
$grand_total += $total_price;
$slide_array1 = glob("../images/items-featured/{$key}_{$added_by}_item_featured_*.*");
$file_name = $slide_array1[0];
?>
<tr>
<td><img src="images/<?php echo $file_name; ?>" ></td>
<td class="align-left"><?php echo "<div class=\"btn btn-{$item_condition_indicator}\">{$item_condition_title}</div> {$item_name}"; ?></td>
<td class="align-center"><?php echo formatQty($val); ?></td>
<td class="align-right"><?php echo formatNumber($item_price); ?></td>
<td class="align-right"><?php echo formatNumber($total_price); ?></td>
</tr>
<?php
}
}

}
?>
<tr>
<th class="align-right" colspan="4">Sub-Total($)</th>
<th class="align-right"><?php echo formatNumber($sub_total); ?></th>
</tr>
<tr>
<tr>
<td class="align-right" colspan="4">Delivery Charges($)</td>
<td class="align-right"><?php echo formatNumber($delivery_expenses); ?></td>
</tr>
<tr>
<th class="align-right" colspan="4">Total($)</th>
<th class="align-right"><?php echo formatNumber($sub_total + $delivery_expenses); ?></th>
</tr>
</tbody>
</table>
</div>

<!-- Payment Form -->
<form action="<?php echo $users; ?>manage-orders/" class="general-form" id="form-div" method="post" runat="server" autocomplete="off" enctype="multipart/form-data">  
<input type="hidden" name="notify" value="<?php echo $notify; ?>">
<input type="hidden" name="gh" value="1"> 
<input type="hidden" name="pn" value="<?php echo $pn; ?>">
<div class="col-sm-4" style="padding:2px;">
<div class="body-header">Delivery <span>Details</span></div>
<table class="table preview-table">
<tr><td class="align-left"><b>Full Name:</b> <?php echo $name; ?></td></tr>
<tr><td class="align-left"><b>Email:</b> <?php echo $email; ?></td></tr>
<tr><td class="align-left"><b>Delivery Address:</b> <?php echo "{$address}, {$city}, {$state}, {$country}. "; ?></td></tr>
<tr><td class="align-left"><b>Phone:</b> <?php echo $phone; ?></td></tr>
</table>
</div>
<div class="col-sm-8" style="padding:2px;">

<div class="body-header">Payment <span>Details</span></div>

<div class="align-center" style="color:#f33;">(You are on demo)</div>

<div class="col-md-6" style="padding:2px;">
<label for="payment_date">Payment Date *</label>
<div class="form-group input-group"> 
<span class="input-group-addon"><i class="fa fa-calendar"></i></span>
<input type="text" name="payment_date" id="payment_date" class="form-control gen-date" onclick="javascript:$(this).blur();" placeholder="YYYY-MM-DD" value="<?php check_inputted("payment_date"); ?>" required>
</div>
</div>

<div class="col-md-6" style="padding:2px;">
<label for="payment_mode">Payment Mode *</label>
<div class="form-group input-group">
<span class="input-group-addon"><i class="fa fa-money"></i></span>
<select name="payment_mode" id="payment_mode" title="Select a payment mode" class="form-control" required>
<option value="">[Select a payment mode]</option>
<?php 
$result2 = $db->select("payment_modes", "WHERE enabled = '1'", "*", "ORDER BY id ASC");
if(count_rows($result2) > 0){
while($row2 = fetch_data($result2)){
$mode_id = $row2["id"];
$mode = $row2["mode"];
echo "<option value='{$mode_id}'";
check_selected("payment_mode", $mode_id); 
echo ">{$mode}</option>";
}
}
?>
</select>
</div>
</div>

<div class="col-md-6" style="padding:2px;">
<label for="bank_name">Bank Name *</label>
<div class="form-group input-group"> 
<span class="input-group-addon"><i class="fa fa-money"></i></span>
<input type="text" name="bank_name" id="bank_name" class="form-control" placeholder="Type our bank name that you paid into" value="<?php check_inputted("bank_name"); ?>" required>
</div>
</div>

<div class="col-md-6" style="padding:2px;">
<label for="bank_ref">Bank Ref. No. (Type "N/A" if not available.) *</label>
<div class="form-group input-group"> 
<span class="input-group-addon"><i class="fa fa-code"></i></span>
<input type="text" name="bank_ref" id="bank_ref" class="form-control" placeholder="E.g. teller no., trans. ref, etc." value="<?php check_inputted("bank_ref"); ?>" required>
</div>
</div>

<div class="clear-fix"></div>

<div class="align-right col-md-12" style="padding:2px;">
<button class="btn gen-btn"><i class="fa fa-bullhorn" aria-hidden="true"></i> Notify</button>
</div>

</div>

</form>

<!-- Ends Payment Form -->

</div>

</div>
</div>

<?php
}else{
echo "<div class='not-success'>No orders found at the moment.</div>";
}
}
?>

<script src="js/general-form.js"></script>

<?php  if(!isset($_REQUEST["gh"])){?>
</div>
</div>

</div>

<?php require_once("../includes/portal-footer.php"); } ?>