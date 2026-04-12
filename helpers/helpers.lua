-- ═══════════════════════════════════════════════════════════════
--   helpers.lua — VOID Conky Theme
--   Auto-detects default network interface, GPU type,
--   and resolves the image directory at load time.
-- ═══════════════════════════════════════════════════════════════

local function shell(cmd)
    local h = io.popen(cmd .. " 2>/dev/null")
    if not h then return "" end
    local s = h:read("*a") or ""
    h:close()
    return s:gsub("\n+$", "")
end

local home = os.getenv("HOME") or "/home/user"
local img = os.getenv("VOID_IMG") or (home .. "/.config/conky/void/images")
local iface = os.getenv("IFACE") or ""

function conky_gpu_section()
    if os.execute("nvidia-smi > /dev/null 2>&1") then
        return conky_parse(string.format([[
${color7}${font Recursive Mono Casual Static:size=6}${exec nvidia-smi --query-gpu=gpu_name --format=csv,noheader}${font}${color}
${color2}temp     ${color1}${alignr}${execi 60 nvidia-smi --query-gpu=temperature.gpu --format=csv,noheader,nounits} °C${color}
${color2}util     ${color1}${alignr}${exec nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits} %${color}
${color2}vram     ${color1}${alignr}${exec nvidia-smi --query-gpu=memory.used --format=csv,noheader,nounits} MB${color}
${color2}power    ${color1}${alignr}${exec nvidia-smi --query-gpu=power.draw --format=csv,noheader,nounits} W${color}
]], img))
    else
        local temp_file = shell("ls /sys/class/drm/card*/device/hwmon/*/temp1_input 2>/dev/null | head -1")
        if temp_file ~= "" then
            return conky_parse(string.format([[
${color7}${font Recursive Mono Casual Static:size=6}AMD/Intel GPU${font}${color}
${color2}temp     ${color1}${alignr}${execi 60 awk '{printf "%%.0f",$1/1000}' %s} °C${color}
]], temp_file))
        else
            return conky_parse("${color7}${font Recursive Mono Casual Static:size=6}N/A${font}${color}\n")
        end
    end
end

function conky_net_section()
    if iface == "" then
        iface = shell("ip -o -4 route show default | awk '{print $5}' | head -1")
        if iface == "" then iface = "eth0" end
    end
    return conky_parse(string.format([[
${color2}lan      ${color1}${alignr}${addr %s}${color}
\
${image %s/graph_bg.png -p 158,814 -s 180x22}
${color2}↓ ${downspeed %s}  ${color7}${totaldown %s}${color3}${alignr}${downspeedgraph %s 20,182 071318 00F0FF}${color}
\
${image %s/graph_bg.png -p 158,840 -s 180x22}
${color2}↑ ${upspeed %s}  ${color7}${totalup %s}${color3}${alignr}${upspeedgraph %s 20,182 071318 00F0FF}${color}
]], iface, img, iface, iface, iface, img, iface, iface, iface))
end