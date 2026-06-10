<?php require_once("../includes/header.php"); 

$clear = nr_input("clear"); 
if(!empty($clear)){
unset($_SESSION["cart"]);
redirect("{$directory}{$privates}cart/");
}
?>

<link rel="stylesheet" href="css/toastr.min.css">
<script src="js/toastr.min.js" type="text/javascript"></script>
<style>
<!--
#toast-container *{
color:#fff;
}
.padding-20{
padding:20px;
}
-->
</style>

<div class="home-body-wrapper"> 
<div class="container container2">
<div class="container-bg">
<div class="body-header2">Your Cart Items</div>
</div>
</div>
</div>

<div class="home-body-wrapper"> 
<div class="container cart-result auto-scroll white-bg shadow padding-20">

<?php cart_items_updatable(); ?>

</div>
</div>

<?php require_once("../includes/footer.php"); ?>