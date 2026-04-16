--[[
Author:		ASSASSINTV2
Contribute:	(contributing names of the people)
Date:		14.04.2025
Version:		1.0.0.0
Info:		This script is open-source and can be expanded or improved by anyone who wishes to contribute.

History:	v1.0 @14.04.2025 - initial release in FS 25
]]

unmountBicycle = {}

function unmountBicycle.prerequisitesPresent(specializations)
    return true
end

function unmountBicycle.registerEventListeners(vehicleType)
    SpecializationUtil.registerEventListener(vehicleType, "onLoad", unmountBicycle)
    SpecializationUtil.registerEventListener(vehicleType, "onRegisterActionEvents", unmountBicycle)
    SpecializationUtil.registerEventListener(vehicleType, "onDraw", unmountBicycle)
end

function unmountBicycle:onLoad(savegame)
    self.spec_unmountBicycle = {
        actionEvents = {}
    }
end

function unmountBicycle:onRegisterActionEvents(isActiveForInput, isActiveForInputIgnoreSelection)
    if not self.isClient then
        return
    end

    if self.spec_unmountBicycle == nil then
        self.spec_unmountBicycle = { actionEvents = {} }
    end

    local spec = self.spec_unmountBicycle

    local actionName = nil
    if InputAction ~= nil and InputAction.UNMOUNT_BICYCLE ~= nil then
        actionName = InputAction.UNMOUNT_BICYCLE
    else
        actionName = "UNMOUNT_BICYCLE"
    end

    if actionName ~= nil then
        local ok, err = pcall(function()
            self:addActionEvent(
                spec.actionEvents,
                actionName,
                self,
                unmountBicycle.action_unmount,
                false, true, false, true
            )
        end)
        if not ok then
            print("unmountBicycle: addActionEvent failed: " .. tostring(err))
        end
    else
        print("unmountBicycle: keine gültige InputAction gefunden, Registrierung übersprungen.")
    end
end

-- Press the button → release the bike (from the tractor)
function unmountBicycle.action_unmount(self, actionName, inputValue, callbackState, isAnalog)
    local vehicle = self.rootVehicle

    if vehicle == nil or vehicle.getIsEntered == nil or not vehicle:getIsEntered() then
        return
    end

    -- Check whether a bicycle is mounted
    if self.spec_dynamicMountAttacher ~= nil then
        for mounted,_ in pairs(self.spec_dynamicMountAttacher.dynamicMountedObjects) do
            self:forceUnmountDynamicMountedObjects()
            return
        end
    end

    g_currentMission.hud:showSideNotification("Kein montiertes Fahrrad gefunden.")
end

function unmountBicycle:onDraw(isActiveForInput, isActiveForInputIgnoreSelection)
    local vehicle = self.rootVehicle

    if vehicle == nil or vehicle.getIsEntered == nil or not vehicle:getIsEntered() then
        return
    end

    if self.spec_dynamicMountAttacher ~= nil then
        for mounted,_ in pairs(self.spec_dynamicMountAttacher.dynamicMountedObjects) do
			local i18n = rawget(_G, "g_i18n")
			local hintText = (i18n and i18n:getText("unmountBicycle_hint")) or "Press the assigned key to unmount the bicycle"
			g_currentMission:addExtraPrintText(hintText)

            return
        end
    end
end

-- Registers the InputAction with the InputSystem and sets the visible text
function unmountBicycle.registerInputAction()
    if unmountBicycle._inputRegistered then return end

    local g_inputBinding = g_inputBinding
    local InputAction = InputAction
    local i18n = g_i18n

    if g_inputBinding == nil or InputAction == nil then
        print("unmountBicycle: Input system not available yet.")
        return
    end

    if InputAction.UNMOUNT_BICYCLE == nil then
        print("unmountBicycle: InputAction.UNMOUNT_BICYCLE not defined.")
        return
    end

    local ok, actionId = pcall(function()
        return g_inputBinding:registerActionEvent(
            InputAction.UNMOUNT_BICYCLE,
            unmountBicycle,
            unmountBicycle.action_unmount,
            false, true, false, true
        )
    end)

    if ok and actionId ~= nil then
        local label = (i18n and i18n:getText("input_UNMOUNT_BICYCLE")) or "Fahrrad lösen"
        if g_inputBinding.setActionEventText ~= nil then
            g_inputBinding:setActionEventText(actionId, label)
        end
        unmountBicycle._inputRegistered = true
        print("unmountBicycle: Input action registered.")
    else
        print("unmountBicycle: Failed to register input action.")
    end
end

local Utils = rawget(_G, "Utils")
local Mission00 = rawget(_G, "Mission00")
if Utils ~= nil and Mission00 ~= nil then
    Mission00.load = Utils.appendedFunction(Mission00.load, function(self)
        -- small delay is not necessary, but make sure g_inputBinding exists
        unmountBicycle.registerInputAction()
    end)
end