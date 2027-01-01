fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'nd-pvp-bridge'
author 'openlewa'
description 'ND_Core bridge for the ND-PvP pack'
version '1.0.0'

shared_script '@ox_lib/init.lua'
server_script 'server.lua'
client_script 'client.lua'

dependencies {
    'ND_Core',
    'ox_lib',
}
