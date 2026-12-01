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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)

# Java class Aggression
(var jproto nil)
(var jnew_3 nil)
(var jm_getRam nil)
(var jm_setRam nil)
(var jm_getProjectile nil)
(var jm_setProjectile nil)
(var jm_getDrops nil)
(var jm_setDrops nil)

    
(set jnew_3 (fn jnew_3 [_ram _projectile _drops]
    (var this (table/setproto @{:jclass "Aggression" :f_ram nil :f_projectile nil :f_drops nil} jproto))
    (put this :f_ram (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) 0))
    (put this :f_projectile (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) 0))
    (put this :f_drops (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) 0))
        (:jm_setRam this _ram)
        (:jm_setProjectile this _projectile)
        (:jm_setDrops this _drops)
    this))
    
(set jm_getRam (fn jm_getRam [this]
    (label jreturn
        (return jreturn (this :f_ram)))))
    
(set jm_setRam (fn jm_setRam [this _ram]
        (set (this :f_ram) _ram)))
    
(set jm_getProjectile (fn jm_getProjectile [this]
    (label jreturn
        (return jreturn (this :f_projectile)))))
    
(set jm_setProjectile (fn jm_setProjectile [this _projectile]
        (set (this :f_projectile) _projectile)))
    
(set jm_getDrops (fn jm_getDrops [this]
    (label jreturn
        (return jreturn (this :f_drops)))))
    
(set jm_setDrops (fn jm_setDrops [this _drops]
        (set (this :f_drops) _drops)))

(set jproto @{:jm_getRam jm_getRam :jm_setRam jm_setRam :jm_getProjectile jm_getProjectile :jm_setProjectile jm_setProjectile :jm_getDrops jm_getDrops :jm_setDrops jm_setDrops})


