--- === CtrlAsCmd ===
---
--- Makes Ctrl act as Cmd, so Ctrl+C, Ctrl+V and so on work as they do on
--- Windows and Linux.

local obj = {}
obj.__index = obj

obj.name = "CtrlAsCmd"
obj.version = "1.0"
obj.author = "Eric Nelson"
obj.license = "MIT - https://opensource.org/licenses/MIT"

--- CtrlAsCmd.excludeApps
--- Variable
--- Names of apps where Ctrl stays Ctrl. Default: {"Terminal"}.
obj.excludeApps = {"Terminal"}

--- CtrlAsCmd:start()
--- Method
--- Starts turning Ctrl into Cmd.
function obj:start()
  self:stop()

  local excluded = {}
  for _, name in ipairs(self.excludeApps) do excluded[name] = true end

  local types = hs.eventtap.event.types
  self.tap = hs.eventtap.new({types.keyDown, types.keyUp}, function(event)
    local app = hs.application.frontmostApplication()
    if app and excluded[app:name()] then return false end

    local flags = event:getFlags()
    if not flags.ctrl then return false end

    flags.ctrl = nil
    flags.cmd = true
    event:setFlags(flags)
    return true, {event}
  end):start()

  return self
end

--- CtrlAsCmd:stop()
--- Method
--- Makes Ctrl behave normally again.
function obj:stop()
  if self.tap then self.tap:stop(); self.tap = nil end
  return self
end

return obj
