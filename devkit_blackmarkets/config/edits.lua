--#Notifications
Config.Notify = function(message, type)
  lib.notify({
      title = 'Black Market',
      description = message,
      type = type,
      position = 'top',
      duration = 6000
  })
end

Config.Notifications = {
  press_menu    = "Press ~INPUT_CONTEXT~ to open",
  shops         = "Black Market Shop",
  bought        = "I appreciate the good business, have a good day!",
  not_enough    = "You are missing %s",
  pick_up_blip  = "Order Pickup",
  order_placed  = "Order placed! Pick up once it's ready. Head to the pickup location to get your items.",
  items_ready   = "Your items are ready for pickup!",
  not_ready =  'Your order is not ready yet!'
}
