fx_version 'cerulean'
game 'gta5'

author 'ESV Development Team'
description 'ESV Police Job'
version '1.0.0'

shared_scripts {
    'shared/config.lua'
}

server_scripts {
    'server/main.lua'
}

client_scripts {
    'client/main.lua'
}

dependencies {
    'esv-core',
    'esv-jobs'
}

lua54 'yes'


