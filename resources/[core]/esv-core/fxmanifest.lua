fx_version 'cerulean'
game 'gta5'

author 'ESV Development Team'
description 'ESV Core Framework - Modern ESX Variant'
version '1.0.0'

shared_scripts {
    '@ox_lib/init.lua',
    'shared/config.lua',
    'shared/utils.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/database.lua',
    'server/migrations/*.lua',
    'server/player.lua',
    'server/events.lua',
    'server/items.lua',
    'server/jobs.lua',
    'server/accounts.lua',
    'server/main.lua'
}

client_scripts {
    'client/player.lua',
    'client/events.lua',
    'client/main.lua'
}

dependencies {
    'ox_lib',
    'oxmysql'
}

lua54 'yes'


