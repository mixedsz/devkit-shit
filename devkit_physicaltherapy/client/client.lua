local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = nil
L1_1 = nil
L2_1 = CreateThread
function L3_1()
  local L0_2, L1_2
  L0_2 = GetResourceState
  L1_2 = Config
  L1_2 = L1_2.ESXgetSharedObject
  L0_2 = L0_2(L1_2)
  if "started" == L0_2 then
    L0_2 = exports
    L1_2 = Config
    L1_2 = L1_2.ESXgetSharedObject
    L0_2 = L0_2[L1_2]
    L1_2 = L0_2
    L0_2 = L0_2.getSharedObject
    L0_2 = L0_2(L1_2)
    L0_1 = L0_2
  end
  L0_2 = GetResourceState
  L1_2 = Config
  L1_2 = L1_2.QBCoreGetCoreObject
  L0_2 = L0_2(L1_2)
  if "started" == L0_2 then
    L0_2 = exports
    L1_2 = Config
    L1_2 = L1_2.QBCoreGetCoreObject
    L0_2 = L0_2[L1_2]
    L1_2 = L0_2
    L0_2 = L0_2.GetCoreObject
    L0_2 = L0_2(L1_2)
    L1_1 = L0_2
  end
end
L2_1(L3_1)
L2_1 = false
L3_1 = RegisterNetEvent
L4_1 = "devkit_physicaltherapy:RemoveCrutchItem"
function L5_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L0_2 = GetResourceState
  L1_2 = "wasabi_crutch"
  L0_2 = L0_2(L1_2)
  L0_2 = "started" == L0_2
  L1_2 = GetResourceState
  L2_2 = "ak47_crutch"
  L1_2 = L1_2(L2_2)
  L1_2 = "started" == L1_2
  L2_2 = GetResourceState
  L3_2 = "ak47_qb_crutch"
  L2_2 = L2_2(L3_2)
  L2_2 = "started" == L2_2
  L3_2 = GetPlayerServerId
  L4_2 = PlayerId
  L4_2, L5_2, L6_2, L7_2 = L4_2()
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if L0_2 then
    L4_2 = exports
    L4_2 = L4_2.wasabi_crutch
    L5_2 = L4_2
    L4_2 = L4_2.IsCrutchActive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = exports
      L5_2 = L5_2.wasabi_crutch
      L6_2 = L5_2
      L5_2 = L5_2.RemoveCrutch
      L7_2 = L3_2
      L5_2(L6_2, L7_2)
      L5_2 = Config
      L5_2 = L5_2.Notify
      L6_2 = "You used the doctor slip. Your wasabi crutch has been removed!"
      L7_2 = "success"
      L5_2(L6_2, L7_2)
      return
    elseif L1_2 then
      L5_2 = TriggerServerEvent
      L6_2 = "ak47_crutch:remove"
      L7_2 = L3_2
      L5_2(L6_2, L7_2)
      L5_2 = Config
      L5_2 = L5_2.Notify
      L6_2 = "You used the doctor slip. Your ak47 crutch has been removed!"
      L7_2 = "success"
      L5_2(L6_2, L7_2)
      return
    elseif L2_2 then
      L5_2 = TriggerServerEvent
      L6_2 = "ak47_qb_crutch:remove"
      L7_2 = L3_2
      L5_2(L6_2, L7_2)
      L5_2 = Config
      L5_2 = L5_2.Notify
      L6_2 = "You used the doctor slip. Your ak47_qb crutch has been removed!"
      L7_2 = "success"
      L5_2(L6_2, L7_2)
      return
    else
      L5_2 = Config
      L5_2 = L5_2.Notify
      L6_2 = "You aren't currently using a crutch."
      L7_2 = "error"
      L5_2(L6_2, L7_2)
      return
    end
  elseif L1_2 then
    L4_2 = TriggerServerEvent
    L5_2 = "ak47_crutch:remove"
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L4_2 = Config
    L4_2 = L4_2.Notify
    L5_2 = "You used the doctor slip. Your ak47 crutch has been removed!"
    L6_2 = "success"
    L4_2(L5_2, L6_2)
  elseif L2_2 then
    L4_2 = TriggerServerEvent
    L5_2 = "ak47_qb_crutch:remove"
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L4_2 = Config
    L4_2 = L4_2.Notify
    L5_2 = "You used the doctor slip. Your ak47_qb crutch has been removed!"
    L6_2 = "success"
    L4_2(L5_2, L6_2)
  else
    L4_2 = Config
    L4_2 = L4_2.Notify
    L5_2 = "You aren't currently using a crutch."
    L6_2 = "error"
    L4_2(L5_2, L6_2)
  end
end
L3_1(L4_1, L5_1)
function L3_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = GetPlayerServerId
  L1_2 = PlayerId
  L1_2, L2_2, L3_2 = L1_2()
  L0_2 = L0_2(L1_2, L2_2, L3_2)
  L1_2 = GetResourceState
  L2_2 = "wasabi_crutch"
  L1_2 = L1_2(L2_2)
  if "started" == L1_2 then
    L1_2 = exports
    L1_2 = L1_2.wasabi_crutch
    L2_2 = L1_2
    L1_2 = L1_2.RemoveCrutch
    L3_2 = L0_2
    L1_2(L2_2, L3_2)
  else
    L1_2 = GetResourceState
    L2_2 = "ak47_crutch"
    L1_2 = L1_2(L2_2)
    if "started" == L1_2 then
      L1_2 = TriggerServerEvent
      L2_2 = "ak47_crutch:remove"
      L3_2 = L0_2
      L1_2(L2_2, L3_2)
    else
      L1_2 = GetResourceState
      L2_2 = "ak47_qb_crutch"
      L1_2 = L1_2(L2_2)
      if "started" == L1_2 then
        L1_2 = TriggerServerEvent
        L2_2 = "ak47_qb_crutch:remove"
        L3_2 = L0_2
        L1_2(L2_2, L3_2)
      end
    end
  end
end
L4_1 = CreateThread
function L5_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L0_2 = pairs
  L1_2 = Config
  L1_2 = L1_2.TherapyLocations
  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)
  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
    L6_2 = joaat
    L7_2 = L5_2.ped
    L7_2 = L7_2.model
    L6_2 = L6_2(L7_2)
    L7_2 = RequestModel
    L8_2 = L6_2
    L7_2(L8_2)
    while true do
      L7_2 = HasModelLoaded
      L8_2 = L6_2
      L7_2 = L7_2(L8_2)
      if L7_2 then
        break
      end
      L7_2 = Wait
      L8_2 = 10
      L7_2(L8_2)
    end
    L7_2 = CreatePed
    L8_2 = 4
    L9_2 = L6_2
    L10_2 = L5_2.ped
    L10_2 = L10_2.coords
    L10_2 = L10_2.x
    L11_2 = L5_2.ped
    L11_2 = L11_2.coords
    L11_2 = L11_2.y
    L12_2 = L5_2.ped
    L12_2 = L12_2.coords
    L12_2 = L12_2.z
    L12_2 = L12_2 - 1.0
    L13_2 = L5_2.ped
    L13_2 = L13_2.coords
    L13_2 = L13_2.w
    L14_2 = false
    L15_2 = true
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L8_2 = SetEntityInvincible
    L9_2 = L7_2
    L10_2 = true
    L8_2(L9_2, L10_2)
    L8_2 = SetBlockingOfNonTemporaryEvents
    L9_2 = L7_2
    L10_2 = true
    L8_2(L9_2, L10_2)
    L8_2 = SetPedDiesWhenInjured
    L9_2 = L7_2
    L10_2 = false
    L8_2(L9_2, L10_2)
    L8_2 = SetEntityAsMissionEntity
    L9_2 = L7_2
    L10_2 = true
    L11_2 = true
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = FreezeEntityPosition
    L9_2 = L7_2
    L10_2 = true
    L8_2(L9_2, L10_2)
    L8_2 = Config
    L8_2 = L8_2.System
    if "ox_target" == L8_2 then
      L8_2 = exports
      L8_2 = L8_2.ox_target
      L9_2 = L8_2
      L8_2 = L8_2.addLocalEntity
      L10_2 = L7_2
      L11_2 = {}
      L12_2 = {}
      L13_2 = "therapy_option_"
      L14_2 = L4_2
      L13_2 = L13_2 .. L14_2
      L12_2.name = L13_2
      L13_2 = "Physical Therapy ($"
      L14_2 = L5_2.cost
      L15_2 = ")"
      L13_2 = L13_2 .. L14_2 .. L15_2
      L12_2.label = L13_2
      L12_2.icon = "fa-solid fa-person"
      function L13_2(A0_3, A1_3)
        local L2_3
        L2_3 = A1_3 < 3.0
        return L2_3
      end
      L12_2.canInteract = L13_2
      function L13_2()
        local L0_3, L1_3, L2_3
        L0_3 = StartTherapy
        L1_3 = L4_2
        L2_3 = L5_2
        L0_3(L1_3, L2_3)
      end
      L12_2.onSelect = L13_2
      L11_2[1] = L12_2
      L8_2(L9_2, L10_2, L11_2)
    else
      L8_2 = Config
      L8_2 = L8_2.System
      if "qb-target" == L8_2 then
        L8_2 = exports
        L8_2 = L8_2["qb-target"]
        L9_2 = L8_2
        L8_2 = L8_2.AddTargetEntity
        L10_2 = L7_2
        L11_2 = {}
        L12_2 = {}
        L13_2 = {}
        L13_2.type = "client"
        L13_2.event = "devkit_physicaltherapy:Start"
        L13_2.icon = "fa-solid fa-person"
        L14_2 = "Physical Therapy ($"
        L15_2 = L5_2.cost
        L16_2 = ")"
        L14_2 = L14_2 .. L15_2 .. L16_2
        L13_2.label = L14_2
        L13_2.locName = L4_2
        L12_2[1] = L13_2
        L11_2.options = L12_2
        L12_2 = Config
        L12_2 = L12_2.Distance
        L11_2.distance = L12_2
        L8_2(L9_2, L10_2, L11_2)
      else
        L8_2 = CreateThread
        function L9_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
          while true do
            L0_3 = GetEntityCoords
            L1_3 = PlayerPedId
            L1_3, L2_3, L3_3, L4_3, L5_3 = L1_3()
            L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3, L5_3)
            L1_3 = vec3
            L2_3 = L5_2.ped
            L2_3 = L2_3.coords
            L2_3 = L2_3.x
            L3_3 = L5_2.ped
            L3_3 = L3_3.coords
            L3_3 = L3_3.y
            L4_3 = L5_2.ped
            L4_3 = L4_3.coords
            L4_3 = L4_3.z
            L1_3 = L1_3(L2_3, L3_3, L4_3)
            L1_3 = L0_3 - L1_3
            L1_3 = #L1_3
            L2_3 = Config
            L2_3 = L2_3.Distance
            if L1_3 < L2_3 then
              L2_3 = Config
              L2_3 = L2_3.showTextUI
              L3_3 = "[E] - Physical Therapy ($"
              L4_3 = L5_2.cost
              L5_3 = ")"
              L3_3 = L3_3 .. L4_3 .. L5_3
              L2_3(L3_3)
              L2_3 = IsControlJustPressed
              L3_3 = 0
              L4_3 = 38
              L2_3 = L2_3(L3_3, L4_3)
              if L2_3 then
                L2_3 = StartTherapy
                L3_3 = L4_2
                L4_3 = L5_2
                L2_3(L3_3, L4_3)
              end
            else
              L2_3 = Config
              L2_3 = L2_3.Distance
              if L1_3 >= L2_3 and L1_3 <= 4.0 then
                L2_3 = Config
                L2_3 = L2_3.hideTextUI
                L2_3()
              end
            end
            L2_3 = Wait
            L3_3 = 0
            L2_3(L3_3)
          end
        end
        L8_2(L9_2)
      end
    end
    L8_2 = CreateThread
    function L9_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3
      while true do
        L0_3 = GetEntityCoords
        L1_3 = PlayerPedId
        L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3 = L1_3()
        L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3)
        L1_3 = vec3
        L2_3 = L5_2.coords
        L2_3 = L2_3.x
        L3_3 = L5_2.coords
        L3_3 = L3_3.y
        L4_3 = L5_2.coords
        L4_3 = L4_3.z
        L1_3 = L1_3(L2_3, L3_3, L4_3)
        L1_3 = L0_3 - L1_3
        L1_3 = #L1_3
        if L1_3 < 15.0 then
          L2_3 = DrawMarker
          L3_3 = 2
          L4_3 = L5_2.coords
          L4_3 = L4_3.x
          L5_3 = L5_2.coords
          L5_3 = L5_3.y
          L6_3 = L5_2.coords
          L6_3 = L6_3.z
          L7_3 = 0.0
          L8_3 = 0.0
          L9_3 = 0.0
          L10_3 = 0.0
          L11_3 = 0.0
          L12_3 = 0.0
          L13_3 = 0.3
          L14_3 = 0.3
          L15_3 = 0.3
          L16_3 = 0
          L17_3 = 255
          L18_3 = 0
          L19_3 = 150
          L20_3 = false
          L21_3 = false
          L22_3 = 2
          L23_3 = true
          L24_3 = nil
          L25_3 = nil
          L26_3 = false
          L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3)
        end
        L2_3 = Wait
        L3_3 = 0
        L2_3(L3_3)
      end
    end
    L8_2(L9_2)
  end
end
L4_1(L5_1)
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = GetResourceState
  L3_2 = "wasabi_crutch"
  L2_2 = L2_2(L3_2)
  L2_2 = "started" == L2_2
  L3_2 = false
  if L2_2 then
    L4_2 = exports
    L4_2 = L4_2.wasabi_crutch
    L5_2 = L4_2
    L4_2 = L4_2.IsCrutchActive
    L4_2 = L4_2(L5_2)
    L3_2 = L4_2
    if not L3_2 then
      L4_2 = Config
      L4_2 = L4_2.Notify
      L5_2 = "You are not on a crutch! You can't do therapy right now."
      L6_2 = "error"
      L4_2(L5_2, L6_2)
      return
    end
  end
  L4_2 = L2_1
  if L4_2 then
    L4_2 = Config
    L4_2 = L4_2.Notify
    L5_2 = "You're already in a therapy session!"
    L6_2 = "error"
    L4_2(L5_2, L6_2)
    return
  end
  L4_2 = lib
  L4_2 = L4_2.callback
  L5_2 = "devkit_physicaltherapy:attemptTherapy"
  L6_2 = false
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = A0_3.success
    if not L1_3 then
      L1_3 = A0_3.reason
      if "EMS_UNAVAILABLE" == L1_3 then
        L1_3 = Config
        L1_3 = L1_3.Notify
        L2_3 = "There are "
        L3_3 = A0_3.emsCount
        if not L3_3 then
          L3_3 = 0
        end
        L4_3 = " EMS online, we're unavailable now."
        L2_3 = L2_3 .. L3_3 .. L4_3
        L3_3 = "error"
        L1_3(L2_3, L3_3)
      else
        L1_3 = A0_3.reason
        if "NO_MONEY" == L1_3 then
          L1_3 = Config
          L1_3 = L1_3.Notify
          L2_3 = "You don't have enough money to start therapy!"
          L3_3 = "error"
          L1_3(L2_3, L3_3)
        else
          L1_3 = A0_3.reason
          if "COOLDOWN" == L1_3 then
            L1_3 = A0_3.timeLeft
            if not L1_3 then
              L1_3 = 0
            end
            L2_3 = math
            L2_3 = L2_3.ceil
            L3_3 = L1_3
            L2_3 = L2_3(L3_3)
            L3_3 = Config
            L3_3 = L3_3.Notify
            L4_3 = "You must wait "
            L5_3 = L2_3
            L6_3 = " more second(s) before starting therapy again."
            L4_3 = L4_3 .. L5_3 .. L6_3
            L5_3 = "error"
            L3_3(L4_3, L5_3)
          else
            L1_3 = Config
            L1_3 = L1_3.Notify
            L2_3 = "Unable to start therapy due to an error."
            L3_3 = "error"
            L1_3(L2_3, L3_3)
          end
        end
      end
      return
    end
    L1_3 = Config
    L1_3 = L1_3.Notify
    L2_3 = "Complete all 3 steps of therapy to finish the session."
    L3_3 = "inform"
    L1_3(L2_3, L3_3)
    L1_3 = true
    L2_1 = L1_3
    L1_3 = BeginTherapySteps
    L2_3 = A1_2
    L1_3(L2_3)
  end
  L8_2 = A1_2.cost
  L4_2(L5_2, L6_2, L7_2, L8_2)
end
StartTherapy = L4_1
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  if A0_2 then
    L1_2 = A0_2.steps
    if L1_2 then
      goto lbl_9
    end
  end
  L1_2 = false
  L2_1 = L1_2
  do return end
  ::lbl_9::
  L1_2 = A0_2.steps
  L2_2 = DoTherapyStep
  L3_2 = L1_2.step1
  L4_2 = 1
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = DoTherapyStep
    L1_3 = L1_2.step2
    L2_3 = 2
    function L3_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = DoTherapyStep
      L1_4 = L1_2.step3
      L2_4 = 3
      function L3_4()
        local L0_5, L1_5, L2_5
        L0_5 = Config
        L0_5 = L0_5.Notify
        L1_5 = "You have completed your therapy. Your crutch is off."
        L2_5 = "success"
        L0_5(L1_5, L2_5)
        L0_5 = L3_1
        L0_5()
        L0_5 = false
        L2_1 = L0_5
      end
      L0_4(L1_4, L2_4, L3_4)
    end
    L0_3(L1_3, L2_3, L3_3)
  end
  L2_2(L3_2, L4_2, L5_2)
end
BeginTherapySteps = L4_1
function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  if A0_2 then
    L3_2 = A0_2.coords
    if L3_2 then
      goto lbl_11
    end
  end
  if A2_2 then
    L3_2 = A2_2
    L3_2()
  end
  do return end
  ::lbl_11::
  L3_2 = vec3
  L4_2 = A0_2.coords
  L4_2 = L4_2.x
  L5_2 = A0_2.coords
  L5_2 = L5_2.y
  L6_2 = A0_2.coords
  L6_2 = L6_2.z
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.coords
  L4_2 = L4_2.w
  L5_2 = CreateThread
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3
    L0_3 = false
    while not L0_3 do
      L1_3 = Wait
      L2_3 = 0
      L1_3(L2_3)
      L1_3 = GetEntityCoords
      L2_3 = PlayerPedId
      L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3 = L2_3()
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3)
      L2_3 = L3_2
      L2_3 = L1_3 - L2_3
      L2_3 = #L2_3
      if L2_3 < 50.0 then
        L3_3 = DrawMarker
        L4_3 = 2
        L5_3 = L3_2.x
        L6_3 = L3_2.y
        L7_3 = L3_2.z
        L8_3 = 0.0
        L9_3 = 0.0
        L10_3 = 0.0
        L11_3 = 0.0
        L12_3 = 0.0
        L13_3 = 0.0
        L14_3 = 0.3
        L15_3 = 0.3
        L16_3 = 0.3
        L17_3 = 255
        L18_3 = 255
        L19_3 = 0
        L20_3 = 150
        L21_3 = false
        L22_3 = false
        L23_3 = 2
        L24_3 = true
        L25_3 = nil
        L26_3 = nil
        L27_3 = false
        L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3)
      end
      if L2_3 < 2.0 then
        L3_3 = Config
        L3_3 = L3_3.showTextUI
        L4_3 = "[E] - Begin Step "
        L5_3 = A1_2
        L4_3 = L4_3 .. L5_3
        L3_3(L4_3)
        L3_3 = IsControlJustPressed
        L4_3 = 0
        L5_3 = 38
        L3_3 = L3_3(L4_3, L5_3)
        if L3_3 then
          L0_3 = true
          L3_3 = Config
          L3_3 = L3_3.hideTextUI
          L3_3()
          L3_3 = Config
          L3_3 = L3_3.Notify
          L4_3 = "Keep going, you're almost done!"
          L5_3 = "success"
          L3_3(L4_3, L5_3)
          L3_3 = SetEntityHeading
          L4_3 = PlayerPedId
          L4_3 = L4_3()
          L5_3 = L4_2
          L3_3(L4_3, L5_3)
          L3_3 = lib
          L3_3 = L3_3.progressBar
          L4_3 = A0_2.progress
          L3_3 = L3_3(L4_3)
          L4_3 = A2_2
          if L4_3 then
            L4_3 = A2_2
            L4_3()
          end
        end
      else
        L3_3 = Config
        L3_3 = L3_3.hideTextUI
        L3_3()
      end
    end
  end
  L5_2(L6_2)
end
DoTherapyStep = L4_1
