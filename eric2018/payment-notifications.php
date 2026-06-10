<?php if(!isset($_REQUEST["gh"])){ include_once("../includes/admin-header.php"); 
}else{ 
include_once("../includes/gen-header.php");
} ?>

<?php
$view = nr_input("view");
$pn = nr_input("pn");
$confirm = nr_input("confirm");
$cancel = nr_input("cancel");

//////========== Transaction Confirmation  ============/////
if(!empty($confirm)){

$invoice_no = in_table("invoice_no","payment_notifications","WHERE id='{$confirm}'","invoice_no");
$user_id = in_table("user_id","payment_notifications","WHERE id='{$confirm}'","user_id");
$users_name = in_table("name","reg_users","WHERE id='{$user_id}'","name");
$users_email = in_table("email","reg_users","WHERE id='{$user_id}'","email");

$data_array = array(
"status" => 1,
"date_confirmed" => $date_time
);
$act1 = $db->update($data_array, "payment_notifications", "id = '$confirm'");

$data_array = array(
"status" => 1,
"date_confirmed" => $date_time
);
$act2 = $db->update($data_array, "cart_orders", "invoice_no = '$invoice_no'");

if($act1 && $act2){

///=====Send mail==================//////
$to = $users_email;
$subject = "Successful Payment Confirmation on {$invoice_no}";
$message = "<p>Dear {$users_name},<p> 
<p>This is to notify you that your payment notification on invoice no. {$invoice_no} has been confirmed successful. Therefore, your order is under processing.</p>
<p>Thank you.</p>";
$message = message_template();
$headers = "{$gen_name} <no-reply@{$domain}>";

send_mail();

$activity = "Confirmed payment notification on invoice #{$invoice_no} as paid.";
$audit_data_array = array(
"user_id" => "'$id'",
"name" => "'$username'",
"email" => "'$user_email'",
"activity" => "'$activity'",
"date_time" => "'$date_time'"
);
$db->insert($audit_data_array, "audit_log");

$_SESSION["msg"] = "<div class='success'>Payment notification on invoice #{$invoice_no} successfully confirmed as paid.</div>";
redirect("{$directory}{$admin}payment-notifications/pn/{$pn}/");
}

}

//////========== Transaction Cancellation  ============/////
if(!empty($cancel)){

$invoice_no = in_table("invoice_no","payment_notifications","WHERE id='{$cancel}'","invoice_no");
$user_id = in_table("user_id","payment_notifications","WHERE id='{$cancel}'","user_id");
$users_name = in_table("name","reg_users","WHERE id='{$user_id}'","name");
$users_email = in_table("email","reg_users","WHERE id='{$user_id}'","email");

$data_array = array(
"status" => 2,
"date_cancelled" => $date_time
);
$act = $db->update($data_array, "payment_notifications", "id = '$cancel'");

if($act){
$_SESSION["msg"] = "<div class='success'>Payment notification on invoice #{$invoice_no} successfully cancelled.</div>";
redirect("{$directory}{$admin}payment-notifications.php/pn/{$pn}/");
}

}

if(isset($_SESSION["msg"]) && empty($confirm) && empty($cancel)){
echo $_SESSION["msg"];
unset($_SESSION["msg"]);
}

///////////////////////////////////////////////////
$result = $db->select("payment_notifications", "", "*", "ORDER BY id DESC");

$per_view = 20;
$page_link = "{$admin}payment-notifications/pn/";
$link_suffix = "/";
$style_class = "general-link";
page_numbers();
?>

<?php
if(empty($view) && empty($pay) && empty($notify)){
?>

<div class="page-title">Payment Notifications</div>

<?php
$offset = ($per_view * $pn) - $per_view;

$result = $db->select("payment_notifications", "", "*", "ORDER BY id DESC", "LIMIT {$offset},{$per_view}");

if(count_rows($result) > 0){
?>
<table class="table table-striped table-hover">
<thead>
<tr class="gen-title">
<th>Note ID</th>
<th>Notification Date</th>
<th>Inv. No.</th>
<th>Payment Mode</th>
<th>Bank</th>
<th>Payment Date</th>
<th>Amount($)</th>
<th>Status</th>
<th>View</th>
<th>Option</th>
<th>Action</th>
</tr>
</thead>
<tbody>
<?php
while($row = fetch_data($result)){
$note_id = $row["id"];
$invoice_no = $row["invoice_no"];
$amount = $row["amount"];
$payment_date = min_sub_date($row["payment_date"]);
$payment_mode = $row["payment_mode"];
$payment_mode = in_table("mode","payment_modes","WHERE id = '{$payment_mode}'","mode");
$bank_name = $row["bank_name"];
$bank_ref = $row["bank_ref"];
$status_code = $row["status"];
$status = "";
if($status_code == 0){
$status = "<div class=\"btn btn-danger\">Pending</div>";
}else if($status_code == 1){
$status = "<div class=\"btn btn-success\">Confirmed</div>";
}else if($status_code == 2){
$status = "<div class=\"btn btn-warning\">Cancelled</div>";
}
$notification_date = ($row["notification_date"] != "0000-00-00 00:00:00")?min_full_date($row["notification_date"]):"";
?>
<tr>
<td><?php echo $note_id; ?></td>
<td><?php echo $notification_date; ?></td>
<td><?php echo $invoice_no; ?></td>
<td><?php echo $payment_mode; ?></td>
<td><?php echo $bank_name; ?></td>
<td><?php echo $payment_date; ?></td>
<td><?php echo formatNumber($amount); ?></td>
<td><?php echo $status; ?></td>
<td><a href="<?php echo $admin; ?>payment-notifications/view/<?php echo $note_id; ?>/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link" title="View payment notification on order #<?php echo $invoice_no; ?>"><i class="fa fa-eye" aria-hidden="true"></i> View</a></td>
<td><?php if($status_code == 0){ ?><a onClick="javascript:my_confirm('Confirmation Approval','Are you sure you want to confirm payment notification #<?php echo $note_id; ?> as paid?','<?php echo $admin; ?>payment-notifications/confirm/<?php echo $note_id; ?>/pn/<?php echo $pn; ?>/');" class="btn gen-btn" title="Confirm payment notification #<?php echo $note_id; ?> as paid"><i class="fa fa-check" aria-hidden="true"></i> Confirm</a><?php } ?></td>
<td><?php if($status_code == 0){ ?><a onClick="javascript:my_confirm('Cancellation Confirmation','Are you sure you want to cancel payment notification #<?php echo $note_id; ?>?','<?php echo $admin; ?>payment-notifications/cancel/<?php echo $note_id; ?>/pn/<?php echo $pn; ?>/');" class="btn gen-btn" title="Cancel payment notification #<?php echo $note_id; ?>"><i class="fa fa-times" aria-hidden="true"></i> Cancel</a><?php } ?></td>
</tr>
<?php 
}
?>
</tbody>
</table>
<?php
echo ($last_page>1)?"<div class=\"page-nos\">" . $center_pages . "</div>":"";
}else{
echo "<div class='not-success'>No notifications found at the moment.</div>";
}

}

//=======================View Item Details==============================//
if(!empty($view)){
$result = $db->select("payment_notifications", "WHERE id='$view'", "*", "");

if(count_rows($result) == 1){
$row = fetch_data($result);

$note_id = $row["id"];
$invoice_no = $row["invoice_no"];
$amount = $row["amount"];
$payment_date = ($row["payment_date"] != "0000-00-00")?sub_date($row["payment_date"]):"";
$payment_mode = $row["payment_mode"];
$payment_mode = in_table("mode","payment_modes","WHERE id = '{$payment_mode}'","mode");
$bank_name = $row["bank_name"];
$bank_ref = $row["bank_ref"];

$date_confirmed = ($row["date_confirmed"] != "0000-00-00 00:00:00")?full_date($row["date_confirmed"]):"";
$date_cancelled = ($row["date_cancelled"] != "0000-00-00 00:00:00")?full_date($row["date_cancelled"]):"";
$notification_date = ($row["notification_date"] != "0000-00-00 00:00:00")?full_date($row["notification_date"]):"";

$status_code = $row["status"];
$status = "";
if($status_code == 0){
$status = "<div class=\"btn btn-danger\">Pending</div>";
}else if($status_code == 1){
$status = "<div class=\"btn btn-success\">Confirmed</div> on {$date_confirmed}";
}else if($status_code == 2){
$status = "<div class=\"btn btn-warning\">Cancelled</div> on {$date_cancelled}";
}

$selected_items = in_table("selected_items","cart_orders","WHERE invoice_no = '{$invoice_no}'","selected_items");
$sub_total = in_table("sub_total","cart_orders","WHERE invoice_no = '{$invoice_no}'","sub_total");
$delivery_expenses = in_table("delivery_expenses","cart_orders","WHERE invoice_no = '{$invoice_no}'","delivery_expenses");
$name = in_table("name","cart_orders","WHERE invoice_no = '{$invoice_no}'","name");
$email = in_table("email","cart_orders","WHERE invoice_no = '{$invoice_no}'","email");
$country = in_table("country","cart_orders","WHERE invoice_no = '{$invoice_no}'","country");
$state = in_table("state","cart_orders","WHERE invoice_no = '{$invoice_no}'","state");
$city= in_table("city","cart_orders","WHERE invoice_no = '{$invoice_no}'","city");
$address = in_table("address","cart_orders","WHERE invoice_no = '{$invoice_no}'","address");
$phone = in_table("phone","cart_orders","WHERE invoice_no = '{$invoice_no}'","phone");
$delivery_option = in_table("delivery_option","cart_orders","WHERE invoice_no = '{$invoice_no}'","delivery_option");
$delivery_option = in_table("delivery_option","delivery_options","WHERE id = '{$delivery_option}'","delivery_option");
$payment_option = in_table("payment_option","cart_orders","WHERE invoice_no = '{$invoice_no}'","payment_option");;
$payment_option = in_table("payment_option","payment_options","WHERE id = '{$payment_option}'","payment_option");
$date_ordered = full_date(in_table("date_time","cart_orders","WHERE invoice_no = '{$invoice_no}'","date_time"));
?>

<div class="reply-content-wrapper">

<div><a href="<?php echo $admin; ?>payment-notifications/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link"><i class="fa fa-arrow-left"></i> Back to payment notifications</a></div>

<div class="view-wrapper">

<div class="view-header">
<div class="header-img"><img src="images/avatar.png" ></div>
<div class="header-content">
<div class="view-title">Payment Notification on Invoice #<?php echo $invoice_no; ?></div>
<div class="view-title-details">Ordered on: <?php echo $date_ordered; ?></div>
</div>
</div>

<div class="view-content">

<div class="body-header">Notification <span>Details</span></div>
<table class="table preview-table">
<tr>
<td class="align-left"><b>Payment Date:</b> <?php echo $payment_date; ?></td>
<td class="align-left"><b>Payment Mode:</b> <?php echo $payment_mode; ?></td>
</tr>
<tr>
<td class="align-left"><b>Bank Name:</b> <?php echo $bank_name; ?></td>
<td class="align-left"><b>Bank Reference:</b> <?php echo $bank_ref; ?></td>
</tr>
<tr>
<td class="align-left"><b>Status:</b> <?php echo $status; ?></td>
<td class="align-left"><b>Notification Date:</b> <?php echo $notification_date; ?></td>
</tr>
</table>

<div class="body-header">Delivery <span>Details</span></div>
<table class="table preview-table">
<tr>
<td class="align-left"><b>Full Name:</b> <?php echo $name; ?></td>
<td class="align-left"><b>Email:</b> <?php echo $email; ?></td>
</tr>
<tr>
<td class="align-left" colspan="2"><b>Delivery Address:</b> <?php echo "{$address}, {$city}, {$state}, {$country}. "; ?></td>
</tr>
<tr>
<td class="align-left"><b>Phone:</b> <?php echo $phone; ?></td>
<td class="align-left"><b>Delivery Option:</b> <?php echo $delivery_option; ?></td>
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
echo "<div class='not-success'>No notifications found at the moment.</div>";
}
}
?>

<script src="js/general-form.js"></script>

<?php  if(!isset($_REQUEST["gh"])){?>
</div>
</div>

</div>

<?php require_once("../includes/portal-footer.php"); } ?>