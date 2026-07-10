<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.food.model.Cart,com.food.model.CartItem"%>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Foodie | Checkout</title>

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
            box-shadow: 0 2px 15px rgba(0, 0, 0, .08);
        }

        .logo {
            font-size: 30px;
            font-weight: 700;
            color: #ff5200;
        }

        .container {
            width: 90%;
            max-width: 1200px;
            margin: 40px auto;
        }

        .heading {
            text-align: center;
            margin-bottom: 30px;
        }

        .heading h1 {
            color: #ff5200;
            font-size: 40px;
        }

        .wrap {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 25px;
        }

        .card {
            background: #fff;
            padding: 25px;
            border-radius: 18px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, .08);
        }

        h2 {
            color: #ff5200;
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin: 12px 0 6px;
        }

        input,
        textarea,
        select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 10px;
        }

        textarea {
            height: 100px;
        }

        .item,
        .row {
            display: flex;
            justify-content: space-between;
            margin: 12px 0;
        }

        .total {
            font-size: 28px;
            color: #ff5200;
            font-weight: bold;
        }

        button {
            width: 100%;
            padding: 14px;
            background: #ff5200;
            color: #fff;
            border: none;
            border-radius: 10px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 20px;
        }

        a.back {
            display: block;
            text-align: center;
            margin-top: 15px;
            text-decoration: none;
            color: #ff5200;
        }

        @media (max-width: 768px) {
            .wrap {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>

    <div class="navbar">
        <div class="logo">Foodie</div>
    </div>

    <div class="container">

        <div class="heading">
            <h1>Checkout</h1>
            <p>Confirm your delivery details</p>
        </div>

        <%
            Cart cart = (Cart) session.getAttribute("cart");
            Integer restaurantId = (Integer) session.getAttribute("restaurantId");

            double items = 0;
            double delivery = 40;
            double platform = 5;

            if (cart != null) {
                for (CartItem i : cart.getItems().values()) {
                    items += i.getTotalPrice();
                }
            }

            double finalAmount = items + delivery + platform;

            session.setAttribute("finalAmount", finalAmount);
        %>

        <div class="wrap">

            <div class="card">

                <h2>Delivery Details</h2>

                <form action="CheckoutServlet" method="post">

                    <label>Full Name</label>
                    <input type="text" name="name" required>

                    <label>Mobile</label>
                    <input type="text" name="mobile" required>

                    <label>Address</label>
                    <textarea name="address" required></textarea>

                    <label>Payment Method</label>

                    <select name="paymentMode">
                        <option>Cash On Delivery</option>
                        <option>UPI</option>
                        <option>Credit Card</option>
                        <option>Debit Card</option>
                    </select>

                    <input type="hidden" name="restaurantId" value="<%= restaurantId %>">

                    <button type="submit">Place Order</button>

            </div>

            <div class="card">

                <h2>Order Summary</h2>

                <%
                    if (cart != null) {
                        for (CartItem i : cart.getItems().values()) {
                %>

                <div class="item">
                    <span><%= i.getName() %> x <%= i.getQuantity() %></span>
                    <span>₹<%= i.getTotalPrice() %></span>
                </div>

                <%
                        }
                    }
                %>

                <hr>

                <div class="row">
                    <span>Item Total</span>
                    <span>₹<%= items %></span>
                </div>

                <div class="row">
                    <span>Delivery Fee</span>
                    <span>₹40</span>
                </div>

                <div class="row">
                    <span>Platform Fee</span>
                    <span>₹5</span>
                </div>

                <div class="row total">
                    <span>Total</span>
                    <span>₹<%= finalAmount %></span>
                </div>

                <a class="back" href="cart.jsp">← Back to Cart</a>

                </form>

            </div>

        </div>

    </div>

</body>

</html>