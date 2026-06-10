<?php require_once("../includes/header.php"); 

if(!isset($_SESSION["login"])){
$_SESSION["prev_url"] = $actual_link;
$_SESSION["msg2"] = "<div class='not-success'>Kindly log in to continue</div>";
redirect("{$directory}{$privates}login/");
}

if(!isset($_SESSION["cart"]) || empty($_SESSION["cart"])){
redirect("{$directory}{$privates}cart/");
}

$name = cart_tp_input("name"); 
$email = cart_tp_input("email"); 
$country = cart_tp_input("country"); 
$state = cart_tp_input("state"); 
$city = cart_tp_input("city"); 
$address = cart_tp_input("address"); 
$phone = cart_np_input("phone"); 
$delivery_option = cart_tp_input("delivery_option"); 

$merchant_delivery = in_table("price","delivery_options","WHERE id='1'","price");
$merchant_delivery_title = in_table("delivery_option","delivery_options","WHERE id='1'","delivery_option");
$customer_pickup = in_table("price","delivery_options","WHERE id='2'","price");
$customer_pickup_title = in_table("delivery_option","delivery_options","WHERE id='2'","delivery_option");

if($_SERVER['REQUEST_METHOD'] == "POST" && !empty($name) && !empty($email) && !empty($country) && !empty($state) && !empty($city) && !empty($address) && !empty($phone) && !empty($delivery_option)){

$_SESSION["cart_details"]["name"] = $name;
$_SESSION["cart_details"]["email"] = $email;
$_SESSION["cart_details"]["country"] = $country;
$_SESSION["cart_details"]["state"] = $state;
$_SESSION["cart_details"]["city"] = $city;
$_SESSION["cart_details"]["address"] = $address;
$_SESSION["cart_details"]["phone"] = $phone;
$_SESSION["cart_details"]["delivery_option"] = $delivery_option;

redirect("{$directory}{$privates}cart-preview/");

}
?>

<div class="home-body-wrapper"> 
<div class="container container2">
<div class="container-bg">
<div class="body-header2">Delivery Information</div>
</div>
</div>
</div>

<div class="home-body-wrapper"> 
<div class="container white-bg shadow">

<form action="<?php echo $privates ?>checkout/" method="post" runat="server" autocomplete="off" enctype="multipart/form-data">  
<div class="col-md-8">

<div class="col-md-6">
<label for="name">Full Name*</label>
<div class="form-group input-group">
<span class="input-group-addon"><i class="fa fa-user" aria-hidden="true"></i></span>
<input type="text" name="name" id="name" class="form-control" placeholder="Your Full Name" required value="<?php cart_check_inputted("name", $username); ?>">
</div>
</div>

<div class="col-md-6">
<label for="email">Email*</label>
<div class="form-group input-group">
<span class="input-group-addon"><i class="fa fa-envelope-o" aria-hidden="true"></i></span>
<input type="email" name="email" id="email" class="form-control" placeholder="Your E-mail Address" required value="<?php cart_check_inputted("email", $user_email); ?>">
</div>
</div>

<div class="col-md-4">
<label for="country">Country*</label>
<div class="form-group input-group">
<span class="input-group-addon"><i class="fa fa-map-marker" aria-hidden="true"></i></span>
<input type="text" name="country" id="country" class="form-control" placeholder="Your Country" required value="<?php cart_check_inputted("country"); ?>">
</div>
</div>

<div class="col-md-4">
<label for="state">State*</label>
<div class="form-group input-group">
<span class="input-group-addon"><i class="fa fa-map-marker" aria-hidden="true"></i></span>
<input type="text" name="state" id="state" class="form-control" placeholder="Your State" required value="<?php cart_check_inputted("state"); ?>">
</div>
</div>

<div class="col-md-4">
<label for="city">City*</label>
<div class="form-group input-group">
<span class="input-group-addon"><i class="fa fa-map-marker" aria-hidden="true"></i></span>
<input type="text" name="city" id="city" class="form-control" placeholder="Your City" required value="<?php cart_check_inputted("city"); ?>">
</div>
</div>

<div class="col-md-12">
<label for="address">Address*</label>
<div class="form-group input-group">
<span class="input-group-addon"><i class="fa fa-map-marker" aria-hidden="true"></i></span>
<textarea name="address" id="address" class="form-control" rows="2" placeholder="Your Contact Address" required><?php cart_check_inputted("address"); ?></textarea>
</div>
</div>

</div>
<div class="col-md-4">

<div class="col-md-12">
<label for="phone">Phone Number*</label>
<div class="form-group input-group">
<span class="input-group-addon"><i class="fa fa-phone" aria-hidden="true"></i></span>
<input type="text" name="phone" id="phone" class="form-control only-no" placeholder="Your Phone Number" required value="<?php cart_check_inputted("phone"); ?>">
</div>
</div>

<div class="col-md-12">
<label for="delivery_option">Select Delivery Option*</label>
<div class="form-group">
<label style="font-size:16px"><input type="radio" name="delivery_option" id="delivery_option" required value="1"<?php cart_check_checked("delivery_option", "1"); ?>>
 <?php echo $merchant_delivery_title; ?> <?php echo (!empty($merchant_delivery))?"(&#36;" . formatNumber($merchant_delivery) . ")":"(&#36;" . formatNumber(0) . ")"; ?></label>
</div>
<div class="form-group">
<label style="font-size:16px"><input type="radio" name="delivery_option" id="delivery_option" required value="2"<?php cart_check_checked("delivery_option", "2"); ?>>
 <?php echo $customer_pickup_title; ?> <?php echo (!empty($customer_pickup))?"($" . formatNumber($customer_pickup) . ")":""; ?></label>
</div>
</div>

<div class="col-sm-12 align-right">
<button class="btn gen-btn"><i class="fa fa-eye" aria-hidden="true"></i> Preview Order</button>
</div>

</div>

</form>

</div>
</div>

<script src="js/general-form.js"></script>

<?php require_once("../includes/footer.php"); ?>