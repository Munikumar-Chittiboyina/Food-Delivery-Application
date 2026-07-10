<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.food.model.Cart,com.food.model.CartItem"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Foodie | Cart</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            background: #f8f8f8;
            color: #333;
        }

        .navbar {
            background: #fff;
            padding: 18px 8%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 15px rgba(0, 0, 0, .08);
        }

        .logo {
            font-size: 30px;
            font-weight: 700;
            color: #ff5200;
        }

        .nav-links a {
            text-decoration: none;
            color: #333;
            margin-left: 25px;
            font-weight: 600;
        }

        .nav-links a:hover {
            color: #ff5200;
        }

        .cart-container {
            width: 90%;
            max-width: 1200px;
            margin: 40px auto;
        }

        .cart-heading {
            text-align: center;
            margin-bottom: 30px;
        }

        .cart-heading h1 {
            font-size: 42px;
            color: #ff5200;
        }

        .cart-box {
            background: #fff;
            border-radius: 18px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, .08);
        }

        .cart-header,
        .cart-item {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1fr 1fr;
            align-items: center;
        }

        .cart-header {
            background: #ff5200;
            color: #fff;
            padding: 15px;
            border-radius: 10px;
            font-weight: 600;
        }

        .cart-item {
            padding: 18px 10px;
            border-bottom: 1px solid #eee;
        }

        .quantity-box {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .qty-btn {
            width: 35px;
            height: 35px;
            border: none;
            border-radius: 8px;
            background: #ff5200;
            color: #fff;
            font-size: 18px;
            cursor: pointer;
        }

        .remove-btn {
            background: #ff3b30;
            color: #fff;
            border: none;
            padding: 10px 16px;
            border-radius: 8px;
            cursor: pointer;
        }

        .cart-summary {
            margin-top: 20px;
            background: #fff3eb;
            padding: 20px;
            border-radius: 10px;
            display: flex;
            justify-content: space-between;
        }

        .total-price {
            font-size: 28px;
            color: #ff5200;
            font-weight: bold;
        }

        .cart-actions {
            display: flex;
            gap: 20px;
            margin-top: 25px;
        }

        .add-more-btn,
        .checkout-btn {
            flex: 1;
            text-align: center;
            padding: 15px;
            text-decoration: none;
            border-radius: 10px;
            font-weight: bold;
        }

        .add-more-btn {
            border: 2px solid #ff5200;
            color: #ff5200;
            background: #fff;
        }

        .checkout-btn {
            background: #ff5200;
            color: #fff;
        }
        
        .browse-btn{

display:inline-block;

margin-top:25px;

padding:14px 30px;

background:#ff5200;

color:#fff;

text-decoration:none;

border-radius:10px;

font-weight:600;

transition:.3s;

}

.browse-btn:hover{

background:#e64a00;

transform:translateY(-2px);

}

        .empty-cart{

background:#fff;

padding:70px;

border-radius:18px;

text-align:center;

box-shadow:0 5px 20px rgba(0,0,0,.08);

}

.empty-cart h2{

font-size:34px;

color:#333;

margin-bottom:15px;

}

.empty-cart p{

font-size:18px;

color:#777;

margin-bottom:30px;

}

        @media(max-width:768px) {

            .navbar {
                flex-direction: column;
                gap: 15px;
            }

            .cart-header,
            .cart-item {
                grid-template-columns: 1fr;
                text-align: center;
                gap: 10px;
            }

            .cart-actions {
                flex-direction: column;
            }
        }
    </style>

</head>

<body>

    <div class="navbar">

        <div class="logo">Foodie</div>

        <div class="nav-links">
            <a href="callRestaurantServlet">Home</a>
            <a href="orderHistory">My Orders</a>
            <a href="profile">Profile</a>
        </div>

    </div>

    <div class="cart-container">

        <div class="cart-heading">
            <h1>Your Cart</h1>
            <p>Review your selected food items</p>
        </div>

        <%
            Cart cart = (Cart) session.getAttribute("cart");
            Integer restaurantId = (Integer) session.getAttribute("restaurantId");
            double grandTotal = 0;

            if (cart != null && !cart.getItems().isEmpty()) {
        %>

        <div class="cart-box">

            <div class="cart-header">
                <div>Item</div>
                <div>Price</div>
                <div>Total</div>
                <div>Quantity</div>
                <div>Action</div>
            </div>

            <%
                for (CartItem item : cart.getItems().values()) {

                    grandTotal += item.getTotalPrice();
            %>

            <div class="cart-item">

                <div><%= item.getName() %></div>

                <div>₹<%= item.getPrice() %></div>

                <div>₹<%= item.getTotalPrice() %></div>

                <div class="quantity-box">

                    <form action="cartServlet" method="post">

                        <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">

                        <input type="hidden" name="restaurantId" value="<%= restaurantId %>">

                        <%
                            if (item.getQuantity() - 1 <= 0) {
                        %>

                        <input type="hidden" name="action" value="delete">

                        <%
                            } else {
                        %>

                        <input type="hidden" name="action" value="update">

                        <input type="hidden" name="quantity"
                            value="<%= item.getQuantity() - 1 %>">

                        <%
                            }
                        %>

                        <button class="qty-btn">-</button>

                    </form>

                    <b><%= item.getQuantity() %></b>

                    <form action="cartServlet" method="post">

                        <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">

                        <input type="hidden" name="restaurantId" value="<%= restaurantId %>">

                        <input type="hidden" name="action" value="update">

                        <input type="hidden" name="quantity"
                            value="<%= item.getQuantity() + 1 %>">

                        <button class="qty-btn">+</button>

                    </form>

                </div>

                <form action="cartServlet" method="post">

                    <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">

                    <input type="hidden" name="restaurantId" value="<%= restaurantId %>">

                    <input type="hidden" name="action" value="delete">

                    <button class="remove-btn">Remove</button>

                </form>

            </div>

            <%
                }
            %>

            <div class="cart-summary">

                <div>
                    <b>Grand Total</b>
                </div>

                <div class="total-price">
                    ₹<%= grandTotal %>
                </div>

            </div>

            <div class="cart-actions">

                <a class="add-more-btn"
                    href="Menu?RestaurantID=<%= restaurantId %>">
                    Add More Items
                </a>

                <a class="checkout-btn" href="checkout.jsp">
                    Proceed to Checkout
                </a>

            </div>

        </div>

        <%
            } else {
        %>

        <div class="empty-cart">

            <h2>Your Cart is Empty</h2>

            <p>Add delicious food from your favourite restaurant.</p>


            <a class="browse-btn" href="callRestaurantServlet">
			    Browse Restaurants
			</a>

        </div>

        <%
            }
        %>

    </div>

</body>

</html>