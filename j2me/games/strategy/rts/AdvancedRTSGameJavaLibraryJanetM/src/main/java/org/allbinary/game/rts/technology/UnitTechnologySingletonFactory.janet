# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.rts.technology

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class UnitTechnologySingletonFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)
(var jm_getDamage nil)
(var jm_setDamage nil)
(var jm_getHealth nil)
(var jm_setHealth nil)
(var jm_getReload nil)
(var jm_setReload nil)
(var jm_getRepair nil)
(var jm_setRepair nil)
(var jm_getSpeed nil)
(var jm_setSpeed nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "UnitTechnologySingletonFactory" :f_damage 0 :f_health 0 :f_reload 0 :f_repair 0 :f_speed 0} jproto))
    
    
    
    
    
    this))
    
(set jm_init (fn jm_init [this]
        (:jm_setDamage this 0)
        (:jm_setHealth this 0)
        (:jm_setReload this 0)
        (:jm_setRepair this 0)
        (:jm_setSpeed this 0)))
    
(set jm_getDamage (fn jm_getDamage [this]
    (label jreturn
        (return jreturn (this :f_damage)))))
    
(set jm_setDamage (fn jm_setDamage [this _damage]
        (set (this :f_damage) _damage)))
    
(set jm_getHealth (fn jm_getHealth [this]
    (label jreturn
        (return jreturn (this :f_health)))))
    
(set jm_setHealth (fn jm_setHealth [this _health]
        (set (this :f_health) _health)))
    
(set jm_getReload (fn jm_getReload [this]
    (label jreturn
        (return jreturn (this :f_reload)))))
    
(set jm_setReload (fn jm_setReload [this _reload]
        (set (this :f_reload) _reload)))
    
(set jm_getRepair (fn jm_getRepair [this]
    (label jreturn
        (return jreturn (this :f_repair)))))
    
(set jm_setRepair (fn jm_setRepair [this _repair]
        (set (this :f_repair) _repair)))
    
(set jm_getSpeed (fn jm_getSpeed [this]
    (label jreturn
        (return jreturn (this :f_speed)))))
    
(set jm_setSpeed (fn jm_setSpeed [this _speed]
        (set (this :f_speed) _speed)))

(set jproto @{:jm_init jm_init :jm_getDamage jm_getDamage :jm_setDamage jm_setDamage :jm_getHealth jm_getHealth :jm_setHealth jm_setHealth :jm_getReload jm_getReload :jm_setReload jm_setReload :jm_getRepair jm_getRepair :jm_setRepair jm_setRepair :jm_getSpeed jm_getSpeed :jm_setSpeed jm_setSpeed})


