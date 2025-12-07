fx_version 'cerulean'
game 'gta5'

author 'ESV Development Team'
description 'ESV Inventory System'
version '1.0.0'

shared_scripts {
    'shared/config.lua'
}

server_scripts {
    'server/main.lua',
    'server/items.lua'
}

client_scripts {
    'client/main.lua',
    'client/nui.lua'
}

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/**/*'
}

dependencies {
    'esv-core',
    'esv-ui'
}

lua54 'yes'


