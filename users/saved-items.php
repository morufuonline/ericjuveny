<?php if(!isset($_REQUEST["gh"])){ include_once("../includes/user-header.php"); 
}else{ 
include_once("../includes/gen-header.php");
} ?>

<?php
$view = nr_input("view");
$pn = nr_input("pn");

/////////////////////////////////////////////////////////////////////////////////////////
if(isset($_POST["delete"]) && isset($_POST["del"])){
$i = 0;
if(is_array($_POST["del"])){
foreach ($_POST["del"] as $k => $c) {
if($c != ""){ 
$c = testQty($c);
$act = $db->delete("saved_items", "id = '$c'");	
$i++;			
}else{
continue;
}
}

if($act){
echo "<div class='success'>{$i} item(s) successfully unsaved.</div>";
}else{
echo "<div class='not-success'>Error. Unable to unsave item(s).</div>";
}

}else{
echo "<div class='not-success'>Atleast one item must be selected.</div>";
}
}

////////////////////////////////////////////////////******************************//////////////

$result = $db->select("saved_items", "WHERE user_id = '$id'", "*", "ORDER BY id DESC");

$per_view = 20;
$page_link = "{$users}saved-items/pn/";
$link_suffix = "/";
$style_class = "general-link";
page_numbers();

if(isset($_SESSION["msg"]) && empty($cat_id)){
echo $_SESSION["msg"];
unset($_SESSION["msg"]);
}
?>

<?php
if(empty($view)){
?>

<div class="page-title">Saved Items</div>

<?php
$d = 0;

$offset = ($per_view * $pn) - $per_view;

$result = $db->select("saved_items", "WHERE user_id = '$id'", "*", "ORDER BY id DESC", "LIMIT {$offset},{$per_view}");

if(count_rows($result) > 0){
?>
<form action="<?php echo $users; ?>saved-items/" class="general-form" id="form-div" method="post" runat="server" autocomplete="off" enctype="multipart/form-data" style="overflow-x:auto;">
<input type="hidden" name="pn" value="<?php echo $pn; ?>"> 
<input type="hidden" name="gh" value="1"> 
<input type="hidden" name="delete" value="1"> 
<table class="table table-striped table-hover">
<thead>
<tr class="gen-title">
<th>ID</th>
<th>Category</th>
<th>Name</th>
<th>Condition</th>
<th>Qty</th>
<th>Amount($)</th>
<th>More</th>
<th style="width:30px;"><input type="checkbox" name="sel_all" id="delG" class="sel-group" value=""></th>
</tr>
</thead>
<tbody>
<?php
while($row = fetch_data($result)){

$result2 = $db->select("items", "WHERE id = '" . $row["item_id"] . "'", "*");

if(count_rows($result2) == 1){
$row2 = fetch_data($result2);
$item_id = $row2["id"];
$cat_id = $row2["cat_id"];
$cat_title = in_table("cat_name","items_categories","WHERE id = '{$cat_id}'","cat_name");
$item_condition = $row2["item_condition"];
$condition_title = in_table("type","items_conditions","WHERE id = '{$item_condition}'","type");
$item_name = $row2["item_name"];
$item_price = $row2["item_price"];
$item_qty = $row2["item_qty"];
$date_added = min_sub_date($row2["date_added"]);
?>
<tr>
<td><?php echo $row["id"]; ?></td>
<td><?php echo $cat_title; ?></td>
<td><?php echo $item_name; ?></td>
<td><?php echo $condition_title; ?></td>
<td><?php echo formatQty($item_qty); ?></td>
<td><?php echo formatNumber($item_price); ?></td>
<td><a href="<?php echo $users; ?>saved-items/view/<?php echo $item_id; ?>/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link" title="View item #<?php echo $row["id"]; ?>"><i class="fa fa-eye" aria-hidden="true"></i> View</a></td>
<td><input type="checkbox" name="del[<?php echo $d; ?>]" id="del<?php echo $d; ?>" class="delG" value="<?php echo $row["id"]; ?>"></td>
</tr>
<?php 
$d++;
}
}
?>
<tr><td colspan="8"><input class="sub-del" type="submit" value=" "><button type="button" class="btn del-btn gen-btn float-right"><i class="fa fa-trash-o" aria-hidden="true"></i> Unsave selected item(s)</button></td></tr>
</tbody>
</table>
</form>
<?php
echo ($last_page>1)?"<div class=\"page-nos\">" . $center_pages . "</div>":"";
}else{
echo "<div class='not-success'>No items found at the moment.</div>";
}

}

//=======================View Item Details==============================//
if(!empty($view)){
$result = $db->select("items", "WHERE id='$view'", "*", "");

if(count_rows($result) == 1){
$row = fetch_data($result);
$item_id = $row["id"];
$cat_id = $row["cat_id"];
$cat_title = in_table("cat_name","items_categories","WHERE id = '{$cat_id}'","cat_name");
$item_condition = $row["item_condition"];
$condition_title = in_table("type","items_conditions","WHERE id = '{$item_condition}'","type");
$item_name = $row["item_name"];
$item_slug = $row["item_slug"];
$item_price = $row["item_price"];
$item_qty = $row["item_qty"];
$item_details = $row["item_details"];
$added_by = $row["added_by"];
$date_added = full_date($row["date_added"]);

$poster_name = in_table("name","admin_data","WHERE id = '{$added_by}'","name");
$poster_email = in_table("email","admin_data","WHERE id = '{$added_by}'","email");

$slide_array1 = glob("../images/items-featured/{$item_id}_{$added_by}_item_featured_*.*");
$slide_array2 = glob("../images/items-displayed/{$item_id}_{$added_by}_item_displayed_*.*");
$file_name = $slide_array1[0];
?>

<link rel="stylesheet" href="css/fotorama.css">
<script src="js/fotorama.js"></script>
<style>
<!--
div table thead tr th, div table tr th, div table tbody tr td, div table tr td{
text-align:left !important;
}
-->
</style>

<div class="reply-content-wrapper">

<div><a href="<?php echo $users; ?>saved-items/pn/<?php echo $pn; ?>/" class="btn gen-btn general-link"><i class="fa fa-arrow-left"></i> Back to items</a></div>

<div class="view-wrapper ">

<div class="view-header ">
<div class="header-img"><img src="images/<?php echo $file_name; ?>" ></div>
<div class="header-content">
<div class="view-title"><?php echo "{$item_name} (Item #{$item_id})"; ?></div>
<div class="view-title-details">Posted by: <?php echo "{$poster_name} ({$poster_email})"; ?></div>
</div>
</div>

<div class="view-content">


<div class="col-md-8">

<div class="fotorama" data-width="600" data-ratio="3/2" data-nav="thumbs" data-thumbheight="48">
<?php $c = 0;
foreach($slide_array2 as $val){
if(file_exists($val)){
?>
<a href="images/<?php echo $val; ?>"><img src="images/<?php echo (file_exists($slide_array1[$c]))?$slide_array1[$c]:""; ?>"></a>
<?php
}
$c++;
}
?>
</div> 

</div>
<div class="col-md-4">
<h3>Description</h3>
<table class="table table-striped table-hover">
<tbody>
<tr><td style="width:90px;"><b>Category</b></td><td><?php echo $cat_title; ?></td></tr>
<tr><td><b>Slug</b></td><td><?php echo $item_slug; ?></td></tr>
<tr><td><b>Condition</b></td><td><?php echo $condition_title; ?></td></tr>
<tr><td><b>Quantity</b></td><td><?php echo formatQty($item_qty); ?></td></tr>
<tr><td><b>Price</b></td><td>$<?php echo formatNumber($item_price); ?></td></tr>
<tr><td><b>Details</b></td><td><?php echo html_entity_decode($item_details); ?></td></tr>
</tbody>
</table>
 
<div class="tooltip float-right"><a href="details/<?php echo $item_slug; ?>/pn/1/" class="btn gen-btn"><i class="fa fa-eye" aria-hidden="true"></i> More</a><span class="tooltiptext">View details</span></div>

</div>


</div>

</div>
</div>

<?php
}else{
echo "<div class='not-success'>No items found at the moment.</div>";
}
}
?>

<script>
<!--
var conf_text = "item";
//-->
</script>

<script src="js/general-form.js"></script>

<?php  if(!isset($_REQUEST["gh"])){?>
</div>
</div>

</div>

<?php require_once("../includes/portal-footer.php"); } ?>