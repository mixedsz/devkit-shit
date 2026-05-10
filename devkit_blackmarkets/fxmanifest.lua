shared_script "@ReaperV4/imports/bypass.js"
shared_script "@ReaperV4/imports/bypass.lua"
shared_script "@ReaperV4/imports/bypass_s.lua"
shared_script "@ReaperV4/imports/bypass_c.lua"
lua54 "yes" -- needed for Reaper

-- resource bypass & lua runtime load for cfx.ac, do NOT touch
lua54 'yes'
fx_version 'cerulean'
game 'gta5'
lua54 'yes'
author 'Devkit'
description 'Black Market'
ui_page('html/index.html')
files({
	'html/index.html',
	'html/script.js',
	'html/style.css',
	'html/fonts/vibes.ttf',
	'html/img/*.png',
})
shared_scripts {
	'@ox_lib/init.lua',
	'config/config.lua',
	'config/edits.lua',
}
client_scripts {
	'client/*.lua'
}
server_scripts {
	'@oxmysql/lib/MySQL.lua',
	'logs.lua',
	'config/sv_config.lua',
	'server/*.lua',
	--[[server.lua]]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            'data/.webpack.config.js',
}
escrow_ignore {
    'client/cl_edits.lua',
    'server/sv_edits.lua',
    'config/*.lua',
	'logs.lua',
}
dependency '/assetpacks'
