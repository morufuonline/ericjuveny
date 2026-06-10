<?php
// Date in the past
header("Expires: Mon, 26 Jul 1997 05:00:00 GMT");
header("Cache-Control: no-cache");
header("Pragma: no-cache");

ini_set('session.gc_maxlifetime', 86400);
session_start();

require_once("classes/db-class.php");
require_once("includes/functions.php");

require_once("includes/mobile-detect.php");
$detect = new Mobile_Detect;

function detectCurrUserBrowser($a,$b,$c){
$msie = stripos($_SERVER["HTTP_USER_AGENT"], "msie") ? true : false;
if($msie){
$msiePosition = stripos($_SERVER["HTTP_USER_AGENT"], "msie");
$msiePositionNew = $msiePosition+5;
$versionNumber = substr($_SERVER["HTTP_USER_AGENT"],$msiePositionNew,1);
if($versionNumber <= $c){
echo $a;
}
else{
echo $b;
}
}
else{
echo $b;
}
}
?>

<!DOCTYPE html>
<html lang="en-US" dir="ltr">
<head>
<base href="<?php directory(); ?>" target="_top">
<meta charset="UTF-8" />
<meta name="description" content="<?php echo $full_gen_name; ?>"/>
<meta name="robots" content="noodp"/>
<meta name="keywords" content="<?php echo $full_gen_name; ?>"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=no, minimum-scale=1.0, maximum-scale=1.0">
<meta name="apple-mobile-web-app-capable" content="yes">
<title>Home - <?php echo $full_gen_name; ?></title>

<meta property="og:url" content="<?php directory(); ?>" /> 
<meta property="og:type" content="article" />
<meta property="og:title" content="<?php echo $full_gen_name; ?>" /> 
<meta property="og:description" content="<?php echo $full_gen_name; ?>" /> 
<meta property="og:image" content="<?php directory(); ?>images/eric-juveny-logo.jpg" />
<meta property="og:image:type" content="image/jpg" />
<meta property="og:image:width" content="210" />
<meta property="og:image:height" content="210" />

<link rel="shortcut icon" href="images/favicon.png"/>
<link type="text/css" rel="stylesheet" href="css/bootstrap.css" />
<link type="text/css" rel="stylesheet" href="css/font-awesome.css" />
<link type="text/css" rel="stylesheet" href="css/style.css" />
<link type="text/css" rel="stylesheet" href="css/owl.carousel.css" />
<script src="js/jquery.js" type="text/javascript"></script>
<script src="js/bootstrap.min.js" type="text/javascript"></script>
<script src="js/owl.carousel.js"></script>
<script>
<!--
var img1 = new Image();
img1.src = "images/home_bg.jpg";
//-->
</script>

</head>
<?php detectCurrUserBrowser('<table width="100%"><tr><td>','',7); ?>
<body>

<div class="header-wrapper header-wrapper1" id="bodyDiv">
<div class="header header1">
<a class="search-link"><i class="fa fa-search" aria-hidden="true"></i> Search</a>
<a href="<?php echo $privates; ?>cart/" class="cart-counter-display"><i class="fa fa-shopping-cart" aria-hidden="true"></i> Cart (<span class="cart-items-counter"><?php echo count_cart_items(); ?></span>)
<div class="cart-items-display"><?php cart_items_display(); ?></div>
</a>
<?php if(isset($_SESSION["login"])){ ?>
<a onClick="javascript:my_confirm('Logout Confirmation','Are you sure you want to log out?','<?php echo $directory . $users; ?>index/logout/1/');"><i class="fa fa-sign-out" aria-hidden="true"></i> Logout</a>
<a href="<?php echo $users; ?>profile/"><i class="fa fa-user" aria-hidden="true"></i> My Profile</a>
<?php }else if(isset($_SESSION["admin_login"])){  ?>
<a onClick="javascript:my_confirm('Logout Confirmation','Are you sure you want to log out?','<?php echo $directory . $admin; ?>index/logout/1/');"><i class="fa fa-sign-out" aria-hidden="true"></i> Logout</a>
<a href="<?php echo $admin; ?>profile/"><i class="fa fa-user" aria-hidden="true"></i> My Profile</a>
<?php }else{ ?>
<a href="<?php echo $privates; ?>login/"><i class="fa fa-sign-in" aria-hidden="true"></i> Login</a>
<a href="<?php echo $privates; ?>register/"><i class="fa fa-laptop" aria-hidden="true"></i> Register</a>
<?php } ?>

<form class="search-form" method="post" runat="server" autocomplete="off" action="<?php echo $privates; ?>search/">
<div class="search-form-guide">

<div class="search-form-div">
<div class="search-form-field"><input type="text" name="keyword" class="form-control search-field" placeholder="Type an item name" value=""></div>
<div class="search-form-field search-form-btn"><button type="submit" class="btn btn-danger float-right">Submit</button></div>
</div>

</div>
</form>

</div>
</div>

<div class="header-wrapper header-wrapper2">
<div class="header header2">
<a href="<?php directory(); ?>"><img src="images/eric-juveny-logo.jpg"></a>
<button class="collapse"><span></span><span></span><span></span></button>
<ul class="main-list">
<!--<li><a class="main-link"><i class="fa fa-list" aria-hidden="true"></i> Categories <i class="fa fa-angle-down" aria-hidden="true"></i></a>
<ul class="sub-link">
<?php
$result = $db->select("items_categories", "", "*", "ORDER BY cat_name ASC", "");
if(count_rows($result) > 0){
while($row = fetch_data($result)){
$cat_name = $row["cat_name"];
$cat_slug = $row["cat_slug"];
?>
<li><a href="cat/<?php echo $cat_slug; ?>/"><i class="fa fa-angle-right" aria-hidden="true"></i> <?php echo $cat_name; ?></a></li>
<?php
}
}
?>
</ul>
</li>-->
<li><a href="<?php echo $privates; ?>our-company/"><i class="fa fa-university" aria-hidden="true"></i> Our Company</a></li>
<li><a href="<?php echo $privates; ?>our-services/"><i class="fa fa-cog" aria-hidden="true"></i> Our Services</a></li>
<li><a href="<?php echo $privates; ?>contact-us/"><i class="fa fa-phone" aria-hidden="true"></i> Contact Us</a></li>
</ul>
</div>
</div>

<div class="header-wrapper header-wrapper3" style="overflow:visible">
<div class="header header3">

<link rel="stylesheet" href="css/swiper.min.css">

<style>.swiper-container, .swiper-container div{overflow:visible;}.swiper-container{width:100%;height:100%;}.swiper-container{width:100%;height:100%;}.swiper-slide{text-align:center;font-size:14px;background:#fff;display:-webkit-box;display:-ms-flexbox;display:-webkit-flex;display:flex;-webkit-box-pack:center;-ms-flex-pack:center;-webkit-justify-content:center;justify-content:center;-webkit-box-align:center;-ms-flex-align:center;-webkit-align-items:center;align-items:center;}</style>

<div class="swiper-container">
<div class="swiper-wrapper">
<div class="swiper-slide"><img src="images/slides/a1.jpg"></div>
<div class="swiper-slide"><img src="images/slides/a2.jpg"></div>
</div>
 
<div class="swiper-pagination"></div>
 
<div class="swiper-button-next"></div>
<div class="swiper-button-prev"></div>
</div>

<script src="js/swiper.min.js"></script>

<script>
    var swiper = new Swiper('.swiper-container', {
        pagination: '.swiper-pagination',
        nextButton: '.swiper-button-next',
        prevButton: '.swiper-button-prev',
        paginationClickable: true,
        spaceBetween: 0,
        centeredSlides: true,
        autoplay: 5000,

        autoplayDisableOnInteraction: false
    });
</script>

</div>
</div>

<div class="home-body-wrapper"> 
<div class="container"> 

<?php 
$items_list = "";
$result = $db->select("items_categories", "WHERE home_display = '1'", "*", "ORDER BY cat_order ASC", "");
if(count_rows($result) > 0){
while($row = fetch_data($result)){
$items_list .= $row["id"] . ",";
}
$items_list = substr($items_list,0,-1);
$items_list = explode(",",$items_list);
$count_items = count($items_list);

for($i=0;$i<$count_items;$i++){
if(!empty($items_list[$i])){
?>

<!--<div class="body-header"><span><?php echo in_table("cat_name","items_categories","WHERE id = '" . $items_list[$i] . "'","cat_name"); ?></span></div>-->

<?php
$result = $db->select("items", "WHERE cat_id = '" . $items_list[$i] . "'", "*", "ORDER BY id DESC", "LIMIT 4");
if(count_rows($result) > 0){
?>
<div class="item-wrapper">
<?php
while($row = fetch_data($result)){
$item_id = $row["id"];
$item_name = $row["item_name"];
$item_price = $row["item_price"];
$item_slug = $row["item_slug"];
$slide_array = glob("images/items-featured/" . $row["id"] . "_" . $row["added_by"] . "_item_featured_*.*");
$file_name = $slide_array[0];
?>
<div class="item-inner white-bg shadow <?php echo det_browser("fly"); ?>">
<div class="item-picture"><a href="details/<?php echo $item_slug; ?>/pn/1/"><img src="<?php echo $file_name; ?>" /></a></div>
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
}else{
echo "<div class=\"not-success\">Coming soon...</div>";
}
?>

<?php }} } ?>

</div>
</div>

<?php require_once("includes/footer.php"); ?>