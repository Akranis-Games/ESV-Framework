fx_version 'cerulean'
game 'gta5'

author 'ESV Development Team'
description 'ESV UI Framework - Modern React UI System'
version '1.0.0'

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/**/*'
}

client_scripts {
    'client/nui.lua',
    'client/main.lua'
}

server_scripts {
    'server/main.lua'
}

dependencies {
    'esv-core'
}

lua54 'yes'


