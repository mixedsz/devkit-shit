$(function() {

    let itemCount = 0;
    let shopData  = null; // store the data from the 'shop' NUI message

    // Helper: recalc total price
    function calculateTotal(t, a) {
        let total = 0;
        const textareas = document.getElementsByClassName("textareas");

        for (let i = 0; i < textareas.length; i++) {
            const value = parseInt(textareas[i].value);
            if (!isNaN(value) && value > 0) {
                const price = parseInt($("#" + textareas[i].id).attr("price")) || 0;
                total += (price * value);
            }
        }
        // If removing an item (t=price, a=qty)
        if (t && a) {
            total -= (t * a);
        }

        $(".total").html('TOTAL: <span class="price">$' + total + "</span>");
    }

    // Listen for NUI messages from client.lua
    window.addEventListener("message", function(event) {
        const data = event.data;

        // If we got shop data
        if (data.type === "shop") {
            shopData = data;
            $("#wrapper, #menuwrap, #bg").fadeIn();
            $("#shopname").html(data.name);

            // Optional: add a shop logo
            $("#menuwrap").prepend(`
                <div class="logo">
                    <img src="img/blackmarket.png" height="80px" />
                </div>
            `);

            const baseUrl     = data.imageBaseUrl;
            const SHOP_RESULT = data.result || [];
            $("#itembox").empty();

            // Shop status
            if (SHOP_RESULT.length > 0) {
                $("#status").html('<span style="color:#00FF00">OPEN</span>');
            } else {
                $("#status").html('<span style="color:#FF0000">CLOSED</span>');
            }

            // Build each item
            SHOP_RESULT.forEach((item) => {
                if (item && item.label && item.item) {
                    $("#itembox").append(`
                        <div class="image"
                             id="${item.item}"
                             label="${item.label}"
                             price="${item.price}">
                            <div class="itemimg">
                                <img src="nui://${baseUrl}/${item.item}.png" width="120px"/>
                            </div>
                            <div class="textwrap">
                                <h3 class="h4">${item.label}</h3>
                                <h4 class="price">$${item.price}</h4>
                            </div>
                        </div>
                    `);
                }
            });

            // Clicking an item => add to cart
            $(".image").on("click", function() {
                const $this     = $(this);
                itemCount++;
                $("#cartCount").html(itemCount + " ITEMS");

                const itemId    = $this.attr("id");
                const itemLabel = $this.attr("label");
                const itemPrice = $this.attr("price");

                // Hide it so user can't add duplicates easily
                $this.hide();

                // Send to client.lua
                $.post("https://devkit_blackmarkets/putcart", JSON.stringify({
                    item:  itemId,
                    price: itemPrice,
                    label: itemLabel
                }), function(cartData) {
                    // Rebuild #cart from cartData
                    $("#cart").html('<div id="cart_inner"></div>');

                    cartData.forEach((cartItem) => {
                        $("#cart_inner").append(`
                            <div class="cartitem"
                                 item="${cartItem.item}"
                                 price="${cartItem.price}">
                                <span class="remove" item="${cartItem.item}">
                                    <img src="img/delete.png" height="16px"/>
                                </span>
                                <h4 class="cartlabel">
                                    ${cartItem.label} -
                                    <span class="priceperitem">$${cartItem.price}</span>
                                </h4>
                                <div class="quantity">
                                    <input type="text"
                                           maxlength="2"
                                           id="${cartItem.item}"
                                           class="textareas"
                                           placeholder=""
                                           price="${cartItem.price}"
                                           value="1"/>
                                </div>
                            </div>
                        `);
                    });

                    // Build payment buttons from data.currencies
                    const paymentButtons = (data.currencies || []).map(currency => {
                        return `
                            <button class="purchase"
                                    id="buybutton"
                                    data-method="${currency.name}">
                                Pay with ${currency.label}
                            </button>
                        `;
                    }).join('');

                    // Insert total + payment buttons
                    $("#cart").append(`
                        <div id="buy">
                            <div class="total"></div>
                            ${paymentButtons}
                        </div>
                    `);

                    // Remove item from cart on click
                    $(".remove").on("click", function() {
                        const itemToRemove = $(this).attr("item");
                        const itemPrice    = $(".cartitem[item=" + itemToRemove + "]").attr("price");
                        const itemQuantity = $(".textareas#" + itemToRemove).val();

                        if (itemCount > 0) {
                            itemCount--;
                        }
                        $("#cartCount").html(itemCount + " ITEMS");

                        // Show the item back in #itembox
                        $("#" + itemToRemove).show();

                        // Slide up + remove
                        $(".cartitem[item=" + itemToRemove + "]").slideUp(200, function() {
                            calculateTotal(itemPrice, itemQuantity);
                            $(this).remove();

                            // Also remove from client.lua's local cart
                            $.post("https://devkit_blackmarkets/removecart", JSON.stringify({
                                item: itemToRemove
                            }));
                        });
                    });

                    // Update total
                    calculateTotal();
                });
            });

            // Handle final purchase
            $("body").on("click", "#buybutton", function() {
                const paymentMethod = $(this).data("method");
                const shopName      = data.name;
                const textareas     = document.getElementsByClassName("textareas");

                let cartItems      = [];
                let allItemsValid  = true;

                for (let i = 0; i < textareas.length; i++) {
                    const value = parseInt(textareas[i].value);
                    if (value > 0 && value <= 150 && !isNaN(value)) {
                        const itemId    = textareas[i].id;
                        const itemPrice = parseInt($("#" + itemId).attr("price")) || 0;
                        const itemLabel = $(`.cartitem[item="${itemId}"] .cartlabel`).text() || "Unknown";

                        cartItems.push({
                            item:  itemId,
                            count: value,
                            price: itemPrice,
                            label: itemLabel
                        });
                    } else {
                        allItemsValid = false;
                    }
                }

                if (!allItemsValid) {
                    $.post("https://devkit_blackmarkets/notify", JSON.stringify({
                        msg: "One of the items has an invalid amount."
                    }));
                    return;
                }

                // Close the UI
                $.post("https://devkit_blackmarkets/escape", JSON.stringify({}));

                // Submit purchase
                $.post("https://devkit_blackmarkets/buyCart", JSON.stringify({
                    Zone:      shopName,
                    payMethod: paymentMethod,
                    Cart:      cartItems
                }));

                location.reload(true);
                $("#wrapper").fadeOut();
                $("#cart").fadeOut();
            });
        }
    });

    // Recalc total on quantity change
    $("body").on("keyup", ".textareas", function() {
        calculateTotal();
    });

    // Live search
    $("#search").on("input", function() {
        const searchFor = $(this).val().toLowerCase();
        $(".image").each(function() {
            const label = $(this).attr("label").toLowerCase();
            if (label.indexOf(searchFor) < 0) {
                $(this).hide();
            } else {
                $(this).show();
            }
        });
    });

    // ESC key => close everything + empty cart
    document.onkeyup = function(event) {
        if (event.which === 27) {
            $.post("https://devkit_blackmarkets/escape", JSON.stringify({}));
            $.post("https://devkit_blackmarkets/emptycart", JSON.stringify({}));

            location.reload(true);
            $("#wrapper, #menuwrap, #bg, #cart").fadeOut();
        }
    };
});
