<?php require_once("../includes/header.php"); 

$where = "WHERE id > '0'";
if(!empty($keyword)){
$keyword = "{$keyword} ";
$keyword_array = explode(" ",$keyword);
foreach($keyword_array as $val){
if(!empty($val)){
$where .= " AND item_name LIKE '%{$val}%'";
}
}
}
if($_SERVER['REQUEST_METHOD'] == "POST"){
redirect("{$directory}{$privates}search/");
}

$result = $db->select("items", "$where", "*", "");

$per_view = 8;
$page_link = "{$privates}search/pn/";
$link_suffix = "/";
$style_class = "general-link";
page_numbers();
?>

<div class="home-body-wrapper"> 
<div class="container container2">
<div class="container-bg">
<div class="body-header2">Search Result for "<?php echo $keyword; ?>"</div>
</div>
</div>
</div>

<div class="home-body-wrapper"> 
<div class="container">

<?php
//=======================View Event Details==============================//
$offset = ($per_view * $pn) - $per_view;

$result = $db->select("items", "$where", "*", "ORDER BY id DESC", "LIMIT {$offset},{$per_view}");

if(count_rows($result) > 0){
?>
<div class="item-wrapper">
<?php
while($row = fetch_data($result)){
$item_id = $row["id"];
$item_name = $row["item_name"];
$item_price = $row["item_price"];
$item_slug = $row["item_slug"];
$slide_array = glob("../images/items-featured/" . $row["id"] . "_" . $row["added_by"] . "_item_featured_*.*");
$file_name = $slide_array[0];
?>
<div class="item-inner white-bg shadow <?php echo det_browser("fly"); ?>">
<div class="item-picture"><a href="details/<?php echo $item_slug; ?>/pn/1/"><img src="images/<?php echo $file_name; ?>" /></a></div>
<div class="item-title"><a href="details/<?php echo $item_slug; ?>/pn/1/"><?php echo $item_name; ?></a>
<div class="item-price">&#36;<?php echo formatNumber($item_price); ?></div>
<div class="item-options">
<div class="tooltip add-to-cart" name="add<?php echo $item_id; ?>" value="1" dir="<?php echo $item_id; ?>" id="add<?php echo $item_id; ?>" lang="<?php echo $privates; ?>process-data/"><a><i class="fa fa-shopping-cart" aria-hidden="true"></i></a><span class="tooltiptext">Add to cart</span></div>

<?php if(isset($_SESSION["login"]) && !empty($_SESSION["login"])){ 
$check_save = in_table("COUNT(id) AS Total","saved_items","WHERE user_id='$id' AND item_id='$item_id'","Total");
$save_content = ($check_save == 1)?"<a><i class=\"fa fa-heart gen-heart\"></i></a><span class=\"tooltiptext\">Unsave item</span>":"<a><i class=\"fa fa-heart-o gen-heart\"></i></a><span class=\"tooltiptext\">Save item</span>";
?>
<div class="tooltip gen-save" name="<?php echo $item_id; ?>" id="save<?php echo $item_id; ?>" lang="<?php echo $privates; ?>process-data/">
<?php echo $save_content; ?>
</div>
<?php }else{ ?>
<div class="tooltip">
<a onClick="javascript: sweetAlert('Notice', 'You must log in to save this item', 'error');"><i class="fa fa-heart-o"></i></a>
<span class="tooltiptext">Save item</span>
</div>
<?php } ?>

<div class="tooltip"><a href="details/<?php echo $item_slug; ?>/pn/1/"><i class="fa fa-eye" aria-hidden="true"></i></a><span class="tooltiptext">View details</span></div>
</div>
</div>
</div>
<?php
}
?>
</div>
<?php
echo ($last_page>1)?"<div class=\"page-nos\">" . $center_pages . "</div>":"";
}else{
?>
<div style="padding-bottom:20px;"><a href="<?php directory(); ?>"  onclick="javascript: history.back(1);"class="btn gen-btn general-link"><i class="fa fa-arrow-left"></i> Back</a></div>
<div class="not-success">No results found.</div>
<?php
} 
?>

</div>
</div>

<?php require_once("../includes/footer.php"); ?>