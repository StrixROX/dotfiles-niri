local POLLING_RATE = noctalia.getConfig("poll_interval_ms") or 1000
local SYS_FILE_PATH = "/sys/firmware/acpi/platform_profile"

local STATUS_MSG = {
  quiet = {
    text = "Quiet",
    glyph = "powersaver",
  },
  balanced = {
    text = "Balanced",
    glyph = "balanced",
  },
  performance = {
    text = "Performance",
    glyph = "performance",
  },
  loading = {
    text = "Loading",
    glyph = "refresh",
  },
}
local DEFAULT_STATUS = "loading"
local FAILED_STATUS = "failed"
local LOADING_STATUS = "loading"

local status = DEFAULT_STATUS

local function render()
  barWidget.setGlyph(STATUS_MSG[status].glyph)
  -- if not barWidget.isVertical() then
  --   barWidget.setText(STATUS_MSG[status].text)
  -- end
  barWidget.setTooltip({
    { key = "Active Profile", value = STATUS_MSG[status].text },
  })
end

local function checkServiceStatus()
  local function callback(result)
    local new_status = result.stdout
    local msg = STATUS_MSG[new_status]

    if msg then
      if new_status ~= status then
        noctalia.osd.show(msg.glyph, msg.text)
      end

      status = new_status
    else
      status = DEFAULT_STATUS
    end
  end

  noctalia.runAsync({ "cat", SYS_FILE_PATH }, callback)
end

function update()
  checkServiceStatus()
  render()
end

function onClick()
  update()
end

noctalia.setUpdateInterval(POLLING_RATE)
checkServiceStatus()
render()

