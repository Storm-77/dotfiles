-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/Start/

require('keymap')
require('workspace_keymap')
require('vm_event_keymap')
require('clipboard_typer_keymap')
BindMainKeymapWorkspaceShortcuts()
BindClipboardTyperKeys()

require('laptop')
require('environment')
require('styling')
require("screenshot")
require("autostart")


-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")

hl.config({
    misc = {
        force_default_wallpaper = 0,     -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = false, -- If true disables the random hyprland logo / anime girl background. :(
    },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout    = "pl",
        kb_variant   = "",
        kb_model     = "",
        kb_options   = "",
        kb_rules     = "",

        follow_mouse = 1,

        sensitivity  = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad     = {
            natural_scroll = true,

        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

local ok, mod = pcall(require, "~/.hypr.local.lua")
if not ok then
    hl.notification.create({
        text = "Warning: machine specific hyprland settings not found under ~/.hypr.local.lua",
        timeout = 5000, -- milliseconds
        icon = "warning",
    })
end
