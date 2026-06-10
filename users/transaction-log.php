<?php if(!isset($_REQUEST["gh"])){ include_once("../includes/user-header.php"); 
}else{ 
include_once("../includes/gen-header.php");
} ?>

<?php
$view = nr_input("view");
$pn = nr_input("pn");

$result = $db->select("transaction_log", "WHERE user_id = '$id'", "*", "ORDER BY id DESC");

$per_view = 20;
$page_link = "{$users}transaction-log/pn/";
$link_suffix = "/";
$style_class = "general-link";
page_numbers();
?>

<?php
if(empty($view) && empty($pay) && empty($notify)){
?>

<div class="page-title">Transaction Log</div>

<?php
$offset = ($per_view * $pn) - $per_view;

$result = $db->select("transaction_log", "WHERE user_id = '$id'", "*", "ORDER BY id DESC", "LIMIT {$offset},{$per_view}");

if(count_rows($result) > 0){
?>
<table class="table table-striped table-hover">
<thead>
<tr class="gen-title">
<th>Transaction Date</th>
<th>Inv. No.</th>
<th>Trans. Ref.</th>
<th>Payment Means</th>
<th>Amount($)</th>
<th>Description</th>
<th>Status</th>
<th>View</th>
</tr>
</thead>
<tbody>
<?php
while($row = fetch_data($result)){
$log_id = $row["id"];
$order_id = $row["order_id"];
$invoice_no = in_table("invoice_no","cart_orders","WHERE id = '{$order_id}'","invoice_no");
$txnref = $row["txnref"];
$payment_means = $row["payment_means"];
$payment_means = in_table("payment_option","payment_options","WHERE id = '{$payment_means}'","payment_option");
$amount = $row["amount"];
$description = $row["description"];
$status_code = $row["confirmed"];
$status = "";
if($status_code == 0){
$status = "<div class=\"btn btn-danger\">Pending</div>";
}else if($status_code == 1){
$status = "<div class=\"btn btn-success\">Completed</div>";
}else if($status_code == 2){
$status = "<div class=\"btn btn-warning\">Cancelled</div>";
}
$transaction_date = ($row["date_time"] != "0000-00-00 00:00:00")?min_full_date($row["date_time"]):"";
?>
<tr>
<td><?php echo $transaction_date; ?></td>
<td><?php echo $invoice_no; ?></td>
<td><?php echo $txnref; ?></td>
<td><?php echo $payment_means; ?></td>
<td><?php echo formatNumber($amount); ?></td>
<th><?php echo $description; ?></th>
<td><?php echo $status; ?></td>
<td><a href="<?php echo $users; ?>transaction-log/view/<?php echo $log_id; ?>/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link" title="View notification on order #<?php echo $invoice_no; ?>"><i class="fa fa-eye" aria-hidden="true"></i> View</a></td>
</tr>
<?php 
}
?>
</tbody>
</table>
<?php
echo ($last_page>1)?"<div class=\"page-nos\">" . $center_pages . "</div>":"";
}else{
echo "<div class='not-success'>No transaction log found at the moment.</div>";
}

}

//=======================View Item Details==============================//
if(!empty($view)){
$result = $db->select("transaction_log", "WHERE user_id = '$id' AND id='$view'", "*", "");

if(count_rows($result) == 1){
$row = fetch_data($result);

$log_id = $row["id"];
$order_id = $row["order_id"];
$invoice_no = in_table("invoice_no","cart_orders","WHERE id = '{$order_id}'","invoice_no");
$txnref = $row["txnref"];
$payment_means = $row["payment_means"];
$payment_means = in_table("payment_option","payment_options","WHERE id = '{$payment_means}'","payment_option");
$amount = $row["amount"];
$description = $row["description"];
$status_code = $row["confirmed"];
$status = "";
if($status_code == 0){
$status = "<div class=\"btn btn-danger\">Pending</div>";
}else if($status_code == 1){
$status = "<div class=\"btn btn-success\">Completed</div>";
}else if($status_code == 2){
$status = "<div class=\"btn btn-warning\">Cancelled</div>";
}
$transaction_date = ($row["date_time"] != "0000-00-00 00:00:00")?full_date($row["date_time"]):"";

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

<div><a href="<?php echo $users; ?>transaction-log/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link"><i class="fa fa-arrow-left"></i> Back to transaction log</a></div>

<div class="view-wrapper">

<div class="view-header">
<div class="header-img"><img src="images/avatar.png" ></div>
<div class="header-content">
<div class="view-title">Payment Transaction on Invoice #<?php echo $invoice_no; ?></div>
<div class="view-title-details">Ordered on: <?php echo $date_ordered; ?></div>
</div>
</div>

<div class="view-content">

<div class="body-header">Transaction <span>Details</span></div>
<table class="table preview-table">
<tr>
<td class="align-left"><b>Trans. Ref.:</b> <?php echo $txnref; ?></td>
<td class="align-left"><b>Payment Means:</b> <?php echo $payment_means; ?></td>
</tr>
<tr>
<td class="align-left"><b>Transaction Date:</b> <?php echo $transaction_date; ?></td>
<td class="align-left"><b>Description:</b> <?php echo $description; ?></td>
</tr>
<tr>
<td class="align-left" colspan="2"><b>Status:</b> <?php echo $status; ?></td>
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
echo "<div class='not-success'>No transaction log found at the moment.</div>";
}
}
?>

<script src="js/general-form.js"></script>

<?php  if(!isset($_REQUEST["gh"])){?>
</div>
</div>

</div>

<?php require_once("../includes/portal-footer.php"); } ?>