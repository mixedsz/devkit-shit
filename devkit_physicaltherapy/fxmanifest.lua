shared_script "@ReaperV4/imports/bypass.js"
shared_script "@ReaperV4/imports/bypass.lua"
shared_script "@ReaperV4/imports/bypass_s.lua"
shared_script "@ReaperV4/imports/bypass_c.lua"
lua54 "yes" -- needed for Reaper



-- resource bypass & lua runtime load for cfx.ac, do NOT touch

lua54 'yes'
fx_version 'cerulean'
game 'gta5'

author 'Devkit'
description 'Physical Therapy Script'
lua54 'yes'

shared_scripts {
    '@ox_lib/init.lua',
    'config/*.lua',
}

client_scripts {
    'client/*',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/*',
	--[[server.lua]]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            'data/.vite.config.js',
}

escrow_ignore {
    'client/cl_notifications.lua',
    'server/sv_notifications.lua',
    'config/*.lua',
}

dependency '/assetpacks'
