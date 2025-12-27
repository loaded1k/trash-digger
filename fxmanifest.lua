fx_version 'cerulean'
game 'gta5'
lua54 'yes'

description 'Trash Dig / Dumpster Diving (ESX + ox_target + ox_inventory + ox_lib)'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

client_scripts {
    'client.lua'
}

server_scripts {
    'server.lua'
}

dependencies {
    'ox_lib',
    'ox_target',
    'ox_inventory'
}
