#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.combat.weapon

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class SimpleWeaponProperties
(var jproto nil)
(var jnew_0 nil)
(var jm_set nil)
(var jm_setDamage nil)
(var jm_getDamage nil)
(var jm_setDissipation nil)
(var jm_getDissipation nil)
(var jm_getRange nil)
(var jm_setRange nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "SimpleWeaponProperties" :jname "org.allbinary.game.combat.weapon.SimpleWeaponProperties" :f_damage 0 :f_dissipation 0 :f_range 0} jproto))
    
    
    
    this))

    
(set jm_set (fn jm_set [this _simpleWeaponProperties]
        (JR/invoke this :jm_setDamage (JR/invoke _simpleWeaponProperties :jm_getDamage))
        (JR/invoke this :jm_setDissipation (JR/invoke _simpleWeaponProperties :jm_getDissipation))
        (JR/invoke this :jm_setRange (JR/invoke _simpleWeaponProperties :jm_getRange))))
    
(set jm_setDamage (fn jm_setDamage [this _damage]
        (set (this :f_damage) _damage)))
    
(set jm_getDamage (fn jm_getDamage [this]
        (this :f_damage)))
    
(set jm_setDissipation (fn jm_setDissipation [this _dissipation]
        (set (this :f_dissipation) _dissipation)))
    
(set jm_getDissipation (fn jm_getDissipation [this]
        (this :f_dissipation)))
    
(set jm_getRange (fn jm_getRange [this]
        (this :f_range)))
    
(set jm_setRange (fn jm_setRange [this _range]
        (set (this :f_range) _range)))

(set jproto @{:java-type "SimpleWeaponProperties" :java-interfaces [] :jm_set jm_set :types_jm_set_1 ["Any" "SimpleWeaponProperties" ]  :jm_set_1 jm_set :jm_setDamage jm_setDamage :jm_setDamage_1 jm_setDamage :jm_getDamage jm_getDamage :jm_getDamage_0 jm_getDamage :jm_setDissipation jm_setDissipation :jm_setDissipation_1 jm_setDissipation :jm_getDissipation jm_getDissipation :jm_getDissipation_0 jm_getDissipation :jm_getRange jm_getRange :jm_getRange_0 jm_getRange :jm_setRange jm_setRange :jm_setRange_1 jm_setRange})


