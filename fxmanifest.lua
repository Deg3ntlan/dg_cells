fx_version 'cerulean'
game 'gta5'

author 'Degentlan'
description 'Dg Cells - možnost požádat o jídlo a pití v CPZ'
version '1.0.0'

client_script 'client.lua'

dependencies {
    'ox_target',
    'ox_lib',
    'es_extended',
}

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'

}
