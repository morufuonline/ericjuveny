<?php if(!isset($_REQUEST["gh"])){ include_once("../includes/admin-header.php"); 
}else{ 
include_once("../includes/gen-header.php");
} ?>

<?php
$view = nr_input("view");
$pn = nr_input("pn");
$deliver = nr_input("deliver");

//////========== Deliver Order ============/////
if(!empty($deliver)){

$invoice_no = in_table("invoice_no","cart_orders","WHERE id='{$deliver}'","invoice_no");
$user_id = in_table("user_id","cart_orders","WHERE id='{$deliver}'","user_id");
$users_name = in_table("name","reg_users","WHERE id='{$user_id}'","name");
$users_email = in_table("email","reg_users","WHERE id='{$user_id}'","email");
$act = $db->query("UPDATE cart_orders SET status = '2', date_delivered = '$date_time' WHERE id = '{$deliver}'");

if($act){

///=====Send mail==================//////
$to = $users_email;
$subject = "Order Delivery [#{$invoice_no}]";
$message = "<p>Dear {$users_name},<p> 
<p>This is to notify you that an order with invoice no. {$invoice_no} has been successfully delivered to you.</p>
<p>Thank you.</p>";
$message = message_template();
$headers = "{$gen_name} <no-reply@{$domain}>";

send_mail();

$activity = "Order delivery (#{$invoice_no}).";
$audit_data_array = array(
"user_id" => "'$id'",
"name" => "'$username'",
"email" => "'$user_email'",
"activity" => "'$activity'",
"date_time" => "'$date_time'"
);
$db->insert($audit_data_array, "audit_log");

$_SESSION["msg"] = "<div class='success'>Order #{$invoice_no} successfully delivered.</div>";
redirect("{$directory}{$admin}manage-orders/pn/{$pn}/");
}

}

////////////////////////////////////////////////////******************************//////////////

$result = $db->select("cart_orders", "", "*", "ORDER BY id DESC");

$per_view = 20;
$page_link = "{$admin}manage-orders/pn/";
$link_suffix = "/";
$style_class = "general-link";
page_numbers();

if(isset($_SESSION["msg"]) && empty($cat_id) && empty($deliver)){
echo $_SESSION["msg"];
unset($_SESSION["msg"]);
}
?>

<?php
if(empty($view)){
?>

<div class="page-title">Manage Orders</div>

<?php
$offset = ($per_view * $pn) - $per_view;

$result = $db->select("cart_orders", "", "*", "ORDER BY id DESC", "LIMIT {$offset},{$per_view}");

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
<td><a href="<?php echo $admin; ?>manage-orders/view/<?php echo $order_id; ?>/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link" title="View order #<?php echo $invoice_no; ?>"><i class="fa fa-eye" aria-hidden="true"></i> View</a></td>
<td><?php if($load_status == 1){ ?><a onClick="javascript:my_confirm('Delivery Confirmation','Are you sure you want to confirm order #<?php echo $invoice_no; ?> as delivered?','<?php echo $admin; ?>manage-orders/deliver/<?php echo $order_id; ?>/pn/<?php echo $pn; ?>/');" class="btn gen-btn" title="Deliver order #<?php echo $invoice_no; ?>"><i class="fa fa-bus" aria-hidden="true"></i> Deliver</a><?php } ?></td>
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
$result = $db->select("cart_orders", "WHERE id='$view'", "*", "");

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
$order_date = min_full_date($row["date_time"]);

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

<div><a href="<?php echo $admin; ?>manage-orders/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link"><i class="fa fa-arrow-left"></i> Back to orders</a></div>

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
?>

<script src="js/general-form.js"></script>

<?php  if(!isset($_REQUEST["gh"])){?>
</div>
</div>

</div>

<?php require_once("../includes/portal-footer.php"); } ?>