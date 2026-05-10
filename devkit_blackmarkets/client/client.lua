local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = GetResourceState
L1_1 = Config
L1_1 = L1_1.ESXgetSharedObject
L0_1 = L0_1(L1_1)
if "started" == L0_1 then
  L0_1 = exports
  L1_1 = Config
  L1_1 = L1_1.ESXgetSharedObject
  L0_1 = L0_1[L1_1]
  L1_1 = L0_1
  L0_1 = L0_1.getSharedObject
  L0_1 = L0_1(L1_1)
  ESX = L0_1
else
  L0_1 = GetResourceState
  L1_1 = Config
  L1_1 = L1_1.QBCoreGetCoreObject
  L0_1 = L0_1(L1_1)
  if "started" == L0_1 then
    L0_1 = exports
    L1_1 = Config
    L1_1 = L1_1.QBCoreGetCoreObject
    L0_1 = L0_1[L1_1]
    L1_1 = L0_1
    L0_1 = L0_1.GetCoreObject
    L0_1 = L0_1(L1_1)
    QBCore = L0_1
  end
end
L0_1 = {}
L1_1 = false
L2_1 = {}
function L3_1()
  local L0_2, L1_2
  L0_2 = TriggerServerEvent
  L1_2 = "devkit_blackmarkets:requestMarkets"
  L0_2(L1_2)
end
RequestBlackMarkets = L3_1
function L3_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L0_2 = ipairs
  L1_2 = L2_1
  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)
  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
    L6_2 = DoesBlipExist
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = RemoveBlip
      L7_2 = L5_2
      L6_2(L7_2)
    end
  end
  L0_2 = {}
  L2_1 = L0_2
end
ClearBlackMarketBlips = L3_1
L3_1 = RegisterNetEvent
L4_1 = "devkit_blackmarkets:sendMarkets"
L3_1(L4_1)
L3_1 = AddEventHandler
L4_1 = "devkit_blackmarkets:sendMarkets"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2 or nil
  if not A0_2 then
    L1_2 = {}
  end
  L0_1 = L1_2
  L1_2 = true
  L1_1 = L1_2
  L1_2 = ClearBlackMarketBlips
  L1_2()
  L1_2 = pairs
  L2_2 = L0_1
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = L6_2.Blip
    if L7_2 then
      L7_2 = L6_2.Pos
      if L7_2 then
        L7_2 = ipairs
        L8_2 = L6_2.Pos
        L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
        for L11_2, L12_2 in L7_2, L8_2, L9_2, L10_2 do
          L13_2 = AddBlipForCoord
          L14_2 = L12_2
          L13_2 = L13_2(L14_2)
          L14_2 = SetBlipSprite
          L15_2 = L13_2
          L16_2 = L6_2.Blip
          L16_2 = L16_2.sprite
          if not L16_2 then
            L16_2 = 459
          end
          L14_2(L15_2, L16_2)
          L14_2 = SetBlipDisplay
          L15_2 = L13_2
          L16_2 = L6_2.Blip
          L16_2 = L16_2.display
          if not L16_2 then
            L16_2 = 4
          end
          L14_2(L15_2, L16_2)
          L14_2 = SetBlipScale
          L15_2 = L13_2
          L16_2 = L6_2.Blip
          L16_2 = L16_2.scale
          if not L16_2 then
            L16_2 = 0.8
          end
          L14_2(L15_2, L16_2)
          L14_2 = SetBlipColour
          L15_2 = L13_2
          L16_2 = L6_2.Blip
          L16_2 = L16_2.colour
          if not L16_2 then
            L16_2 = 3
          end
          L14_2(L15_2, L16_2)
          L14_2 = SetBlipAsShortRange
          L15_2 = L13_2
          L16_2 = L6_2.Blip
          L16_2 = L16_2.shortRange
          L16_2 = false ~= L16_2
          L14_2(L15_2, L16_2)
          L14_2 = BeginTextCommandSetBlipName
          L15_2 = "STRING"
          L14_2(L15_2)
          L14_2 = AddTextComponentString
          L15_2 = L6_2.Blip
          L15_2 = L15_2.name
          if not L15_2 then
            L15_2 = "Black Market"
          end
          L14_2(L15_2)
          L14_2 = EndTextCommandSetBlipName
          L15_2 = L13_2
          L14_2(L15_2)
          L14_2 = table
          L14_2 = L14_2.insert
          L15_2 = L2_1
          L16_2 = L13_2
          L14_2(L15_2, L16_2)
        end
      end
    end
  end
end
L3_1(L4_1, L5_1)
L3_1 = CreateThread
function L4_1()
  local L0_2, L1_2, L2_2
  L0_2 = ESX
  if L0_2 then
    L0_2 = RegisterNetEvent
    L1_2 = "esx:playerLoaded"
    function L2_2(A0_3)
      local L1_3
      if A0_3 then
        L1_3 = RequestBlackMarkets
        L1_3()
      end
    end
    L0_2(L1_2, L2_2)
  else
    L0_2 = QBCore
    if L0_2 then
      L0_2 = RegisterNetEvent
      L1_2 = "QBCore:Client:OnPlayerLoaded"
      function L2_2()
        local L0_3, L1_3
        L0_3 = RequestBlackMarkets
        L0_3()
      end
      L0_2(L1_2, L2_2)
    end
  end
end
L3_1(L4_1)
L3_1 = AddEventHandler
L4_1 = "onResourceStart"
function L5_1(A0_2)
  local L1_2
  L1_2 = GetCurrentResourceName
  L1_2 = L1_2()
  if L1_2 ~= A0_2 then
    return
  end
  L1_2 = RequestBlackMarkets
  L1_2()
end
L3_1(L4_1, L5_1)
L3_1 = {}
L4_1 = RegisterNUICallback
L5_1 = "escape"
function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = SetNuiFocus
  L3_2 = false
  L4_2 = false
  L2_2(L3_2, L4_2)
  L2_2 = SendNUIMessage
  L3_2 = {}
  L3_2.type = "close"
  L2_2(L3_2)
end
L4_1(L5_1, L6_1)
L4_1 = RegisterNUICallback
L5_1 = "putcart"
function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = L3_1
  L4_2 = {}
  L5_2 = A0_2.item
  L4_2.item = L5_2
  L5_2 = A0_2.label
  L4_2.label = L5_2
  L5_2 = A0_2.id
  L4_2.id = L5_2
  L5_2 = A0_2.price
  L4_2.price = L5_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = L3_1
  L2_2(L3_2)
end
L4_1(L5_1, L6_1)
L4_1 = RegisterNUICallback
L5_1 = "removecart"
function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = ipairs
  L3_2 = L3_1
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = L7_2.item
    L9_2 = A0_2.item
    if L8_2 == L9_2 then
      L8_2 = table
      L8_2 = L8_2.remove
      L9_2 = L3_1
      L10_2 = L6_2
      L8_2(L9_2, L10_2)
      break
    end
  end
  L2_2 = A1_2
  L3_2 = L3_1
  L2_2(L3_2)
end
L4_1(L5_1, L6_1)
L4_1 = RegisterNUICallback
L5_1 = "emptycart"
function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = {}
  L3_1 = L2_2
end
L4_1(L5_1, L6_1)
L4_1 = RegisterNUICallback
L5_1 = "notify"
function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = Config
  L2_2 = L2_2.Notify
  L3_2 = A0_2.msg
  L4_2 = "info"
  L2_2(L3_2, L4_2)
end
L4_1(L5_1, L6_1)
L4_1 = RegisterNUICallback
L5_1 = "buyCart"
function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = TriggerServerEvent
  L3_2 = "devkit_blackmarkets:buyCart"
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L3_1 = L2_2
  if A1_2 then
    L2_2 = A1_2
    L3_2 = {}
    L3_2.success = true
    L2_2(L3_2)
  end
end
L4_1(L5_1, L6_1)
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = lib
  L1_2 = L1_2.callback
  L1_2 = L1_2.await
  L2_2 = "devkit_blackmarkets:shopItems"
  L3_2 = 5000
  L4_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  if not L1_2 then
    return
  end
  L2_2 = L1_2.items
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L1_2.currency
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L2_2
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L4_2
    L13_2 = {}
    L14_2 = L10_2.label
    L13_2.label = L14_2
    L14_2 = L10_2.item
    L13_2.item = L14_2
    L14_2 = L10_2.price
    L13_2.price = L14_2
    L11_2(L12_2, L13_2)
  end
  L5_2 = SetNuiFocus
  L6_2 = true
  L7_2 = true
  L5_2(L6_2, L7_2)
  L5_2 = SendNUIMessage
  L6_2 = {}
  L6_2.type = "shop"
  L6_2.result = L4_2
  L6_2.owner = false
  L6_2.name = A0_2
  L6_2.currencies = L3_2
  L7_2 = Config
  L7_2 = L7_2.InventoryImgUrl
  L6_2.imageBaseUrl = L7_2
  L5_2(L6_2)
end
OpenShopMenu = L4_1
L4_1 = false
L5_1 = nil
L6_1 = nil
L7_1 = {}
L8_1 = AddEventHandler
L9_1 = "devkit_blackmarkets:hasEnteredMarker"
function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = SetTextComponentFormat
  L2_2 = "STRING"
  L1_2(L2_2)
  L1_2 = AddTextComponentString
  L2_2 = Config
  L2_2 = L2_2.Notifications
  L2_2 = L2_2.press_menu
  L1_2(L2_2)
  L1_2 = DisplayHelpTextFromStringLabel
  L2_2 = 0
  L3_2 = 0
  L4_2 = 1
  L5_2 = -1
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = "shop_menu"
  L6_1 = L1_2
  L1_2 = {}
  L1_2.market = A0_2
  L7_1 = L1_2
end
L8_1(L9_1, L10_1)
L8_1 = AddEventHandler
L9_1 = "devkit_blackmarkets:hasExitedMarker"
function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = nil
  L6_1 = L1_2
  L1_2 = ClearHelp
  L2_2 = true
  L1_2(L2_2)
end
L8_1(L9_1, L10_1)
L8_1 = Citizen
L8_1 = L8_1.CreateThread
function L9_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2
  while true do
    L0_2 = Citizen
    L0_2 = L0_2.Wait
    L1_2 = 0
    L0_2(L1_2)
    L0_2 = L1_1
    if not L0_2 then
      L0_2 = Citizen
      L0_2 = L0_2.Wait
      L1_2 = 500
      L0_2(L1_2)
    else
      L0_2 = GetEntityCoords
      L1_2 = PlayerPedId
      L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2 = L1_2()
      L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2)
      L1_2 = false
      L2_2 = nil
      L3_2 = pairs
      L4_2 = L0_1
      L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
      for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
        L9_2 = L8_2.Pos
        if L9_2 then
          L9_2 = ipairs
          L10_2 = L8_2.Pos
          L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2)
          for L13_2, L14_2 in L9_2, L10_2, L11_2, L12_2 do
            L15_2 = L0_2 - L14_2
            L15_2 = #L15_2
            L16_2 = Config
            L16_2 = L16_2.DrawDistance
            if L15_2 < L16_2 then
              L16_2 = DrawMarker
              L17_2 = Config
              L17_2 = L17_2.Type
              L18_2 = L14_2.x
              L19_2 = L14_2.y
              L20_2 = L14_2.z
              L20_2 = L20_2 + 0.08
              L21_2 = 0.0
              L22_2 = 0.0
              L23_2 = 0.0
              L24_2 = 0.0
              L25_2 = 0.0
              L26_2 = 0.0
              L27_2 = Config
              L27_2 = L27_2.Size
              L27_2 = L27_2.x
              L28_2 = Config
              L28_2 = L28_2.Size
              L28_2 = L28_2.y
              L29_2 = Config
              L29_2 = L29_2.Size
              L29_2 = L29_2.z
              L30_2 = Config
              L30_2 = L30_2.Color
              L30_2 = L30_2.r
              L31_2 = Config
              L31_2 = L31_2.Color
              L31_2 = L31_2.g
              L32_2 = Config
              L32_2 = L32_2.Color
              L32_2 = L32_2.b
              L33_2 = 100
              L34_2 = false
              L35_2 = true
              L36_2 = 2
              L37_2 = false
              L38_2 = false
              L39_2 = false
              L40_2 = false
              L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2)
              L16_2 = Config
              L16_2 = L16_2.Size
              L16_2 = L16_2.x
              if L15_2 < L16_2 then
                L1_2 = true
                L2_2 = L7_2
                L5_1 = L7_2
              end
            end
          end
        end
      end
      if L1_2 then
        L3_2 = L4_1
        if not L3_2 then
          L3_2 = true
          L4_1 = L3_2
          L3_2 = TriggerEvent
          L4_2 = "devkit_blackmarkets:hasEnteredMarker"
          L5_2 = L2_2
          L3_2(L4_2, L5_2)
        end
      end
      if not L1_2 then
        L3_2 = L4_1
        if L3_2 then
          L3_2 = false
          L4_1 = L3_2
          L3_2 = TriggerEvent
          L4_2 = "devkit_blackmarkets:hasExitedMarker"
          L5_2 = L5_1
          L3_2(L4_2, L5_2)
        end
      end
    end
  end
end
L8_1(L9_1)
L8_1 = Citizen
L8_1 = L8_1.CreateThread
function L9_1()
  local L0_2, L1_2, L2_2
  while true do
    L0_2 = Citizen
    L0_2 = L0_2.Wait
    L1_2 = 0
    L0_2(L1_2)
    L0_2 = L6_1
    if nil ~= L0_2 then
      L0_2 = IsControlJustReleased
      L1_2 = 0
      L2_2 = 38
      L0_2 = L0_2(L1_2, L2_2)
      if L0_2 then
        L0_2 = L6_1
        if "shop_menu" == L0_2 then
          L0_2 = OpenShopMenu
          L1_2 = L7_1.market
          L0_2(L1_2)
        end
        L0_2 = nil
        L6_1 = L0_2
      end
    else
      L0_2 = Citizen
      L0_2 = L0_2.Wait
      L1_2 = 500
      L0_2(L1_2)
    end
  end
end
L8_1(L9_1)
L8_1 = nil
L9_1 = nil
L10_1 = false
L11_1 = 0
L12_1 = RegisterNetEvent
L13_1 = "devkit_blackmarkets:orderCreated"
L12_1(L13_1)
L12_1 = AddEventHandler
L13_1 = "devkit_blackmarkets:orderCreated"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if not A1_2 then
    return
  end
  L2_2 = false
  L10_1 = L2_2
  L2_2 = GetGameTimer
  L2_2 = L2_2()
  L2_2 = L2_2 + A0_2
  L11_1 = L2_2
  L2_2 = DoesBlipExist
  L3_2 = L9_1
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = RemoveBlip
    L3_2 = L9_1
    L2_2(L3_2)
    L2_2 = nil
    L9_1 = L2_2
  end
  L2_2 = AddBlipForCoord
  L3_2 = A1_2.coords
  L3_2 = L3_2.x
  L4_2 = A1_2.coords
  L4_2 = L4_2.y
  L5_2 = A1_2.coords
  L5_2 = L5_2.z
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L9_1 = L2_2
  L2_2 = SetBlipSprite
  L3_2 = L9_1
  L4_2 = 568
  L2_2(L3_2, L4_2)
  L2_2 = SetBlipDisplay
  L3_2 = L9_1
  L4_2 = 4
  L2_2(L3_2, L4_2)
  L2_2 = SetBlipScale
  L3_2 = L9_1
  L4_2 = 1.0
  L2_2(L3_2, L4_2)
  L2_2 = SetBlipColour
  L3_2 = L9_1
  L4_2 = 5
  L2_2(L3_2, L4_2)
  L2_2 = BeginTextCommandSetBlipName
  L3_2 = "STRING"
  L2_2(L3_2)
  L2_2 = AddTextComponentString
  L3_2 = Config
  L3_2 = L3_2.Notifications
  L3_2 = L3_2.pick_up_blip
  L2_2(L3_2)
  L2_2 = EndTextCommandSetBlipName
  L3_2 = L9_1
  L2_2(L3_2)
  L2_2 = SpawnPickupPed
  L3_2 = A1_2
  L2_2(L3_2)
  if A0_2 > 0 then
    L2_2 = Citizen
    L2_2 = L2_2.CreateThread
    function L3_2()
      local L0_3, L1_3, L2_3
      while true do
        L0_3 = L10_1
        if L0_3 then
          break
        end
        L0_3 = Citizen
        L0_3 = L0_3.Wait
        L1_3 = 1000
        L0_3(L1_3)
        L0_3 = GetGameTimer
        L0_3 = L0_3()
        L1_3 = L11_1
        if L0_3 >= L1_3 then
          L0_3 = true
          L10_1 = L0_3
          L0_3 = Config
          L0_3 = L0_3.Notify
          L1_3 = Config
          L1_3 = L1_3.Notifications
          L1_3 = L1_3.items_ready
          L2_3 = "success"
          L0_3(L1_3, L2_3)
          L0_3 = SetNewWaypoint
          L1_3 = A1_2.coords
          L1_3 = L1_3.x
          L2_3 = A1_2.coords
          L2_3 = L2_3.y
          L0_3(L1_3, L2_3)
        end
      end
    end
    L2_2(L3_2)
  else
    L2_2 = true
    L10_1 = L2_2
    L2_2 = Config
    L2_2 = L2_2.Notify
    L3_2 = "Items are instantly ready at the pickup spot!"
    L4_2 = "success"
    L2_2(L3_2, L4_2)
    L2_2 = SetNewWaypoint
    L3_2 = A1_2.coords
    L3_2 = L3_2.x
    L4_2 = A1_2.coords
    L4_2 = L4_2.y
    L2_2(L3_2, L4_2)
  end
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNetEvent
L13_1 = "devkit_blackmarkets:orderPickedUp"
L12_1(L13_1)
L12_1 = AddEventHandler
L13_1 = "devkit_blackmarkets:orderPickedUp"
function L14_1()
  local L0_2, L1_2
  L0_2 = DoesBlipExist
  L1_2 = L9_1
  L0_2 = L0_2(L1_2)
  if L0_2 then
    L0_2 = RemoveBlip
    L1_2 = L9_1
    L0_2(L1_2)
    L0_2 = nil
    L9_1 = L0_2
  end
  L0_2 = DoesEntityExist
  L1_2 = L8_1
  L0_2 = L0_2(L1_2)
  if L0_2 then
    L0_2 = DeleteEntity
    L1_2 = L8_1
    L0_2(L1_2)
    L0_2 = nil
    L8_1 = L0_2
  end
  L0_2 = false
  L10_1 = L0_2
  L0_2 = 0
  L11_1 = L0_2
end
L12_1(L13_1, L14_1)
function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = DoesEntityExist
  L2_2 = L8_1
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = DeleteEntity
    L2_2 = L8_1
    L1_2(L2_2)
    L1_2 = nil
    L8_1 = L1_2
  end
  L1_2 = GetHashKey
  L2_2 = A0_2.pedModel
  L1_2 = L1_2(L2_2)
  L2_2 = RequestModel
  L3_2 = L1_2
  L2_2(L3_2)
  L2_2 = GetGameTimer
  L2_2 = L2_2()
  while true do
    L3_2 = HasModelLoaded
    L4_2 = L1_2
    L3_2 = L3_2(L4_2)
    if L3_2 then
      break
    end
    L3_2 = Citizen
    L3_2 = L3_2.Wait
    L4_2 = 10
    L3_2(L4_2)
    L3_2 = GetGameTimer
    L3_2 = L3_2()
    L3_2 = L3_2 - L2_2
    L4_2 = 10000
    if L3_2 > L4_2 then
      return
    end
  end
  L3_2 = CreatePed
  L4_2 = 4
  L5_2 = L1_2
  L6_2 = A0_2.coords
  L6_2 = L6_2.x
  L7_2 = A0_2.coords
  L7_2 = L7_2.y
  L8_2 = A0_2.coords
  L8_2 = L8_2.z
  L8_2 = L8_2 - 1.0
  L9_2 = A0_2.coords
  L9_2 = L9_2.w
  L10_2 = false
  L11_2 = true
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L8_1 = L3_2
  L3_2 = DoesEntityExist
  L4_2 = L8_1
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = SetEntityAsMissionEntity
    L4_2 = L8_1
    L5_2 = true
    L6_2 = true
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = SetBlockingOfNonTemporaryEvents
    L4_2 = L8_1
    L5_2 = true
    L3_2(L4_2, L5_2)
    L3_2 = SetEntityInvincible
    L4_2 = L8_1
    L5_2 = true
    L3_2(L4_2, L5_2)
    L3_2 = FreezeEntityPosition
    L4_2 = L8_1
    L5_2 = true
    L3_2(L4_2, L5_2)
  end
end
SpawnPickupPed = L12_1
L12_1 = Citizen
L12_1 = L12_1.CreateThread
function L13_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
  while true do
    L0_2 = Citizen
    L0_2 = L0_2.Wait
    L1_2 = 0
    L0_2(L1_2)
    L0_2 = L8_1
    if L0_2 then
      L0_2 = DoesEntityExist
      L1_2 = L8_1
      L0_2 = L0_2(L1_2)
      if L0_2 then
        L0_2 = GetEntityCoords
        L1_2 = PlayerPedId
        L1_2, L2_2, L3_2, L4_2, L5_2 = L1_2()
        L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2)
        L1_2 = GetEntityCoords
        L2_2 = L8_1
        L1_2 = L1_2(L2_2)
        L0_2 = L0_2 - L1_2
        L0_2 = #L0_2
        if L0_2 < 2.0 then
          L1_2 = L10_1
          if L1_2 then
            L1_2 = SetTextComponentFormat
            L2_2 = "STRING"
            L1_2(L2_2)
            L1_2 = AddTextComponentString
            L2_2 = "Press ~INPUT_CONTEXT~ to pick up your order."
            L1_2(L2_2)
            L1_2 = DisplayHelpTextFromStringLabel
            L2_2 = 0
            L3_2 = 0
            L4_2 = 1
            L5_2 = -1
            L1_2(L2_2, L3_2, L4_2, L5_2)
            L1_2 = IsControlJustReleased
            L2_2 = 0
            L3_2 = 38
            L1_2 = L1_2(L2_2, L3_2)
            if L1_2 then
              L1_2 = TriggerServerEvent
              L2_2 = "devkit_blackmarkets:pickupOrder"
              L1_2(L2_2)
            end
          else
            L1_2 = SetTextComponentFormat
            L2_2 = "STRING"
            L1_2(L2_2)
            L1_2 = AddTextComponentString
            L2_2 = Config
            L2_2 = L2_2.Notifications
            L2_2 = L2_2.not_ready
            L1_2(L2_2)
            L1_2 = DisplayHelpTextFromStringLabel
            L2_2 = 0
            L3_2 = 0
            L4_2 = 1
            L5_2 = -1
            L1_2(L2_2, L3_2, L4_2, L5_2)
          end
        end
    end
    else
      L0_2 = Citizen
      L0_2 = L0_2.Wait
      L1_2 = 1000
      L0_2(L1_2)
    end
  end
end
L12_1(L13_1)
