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
# package org.allbinary.game.health

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/graphics/paint/Paintable :as Paintable)

# Java class HealthBar
(var jproto nil)
(var jnew_4 nil)
(var jm_onHealthChange nil)
(var jm_paint nil)
(var jm_paintThreed nil)

    
(set jnew_4 (fn jnew_4 [_layerInterface _healthInterface _animationInterface _direction]
    (var this (JR/constructorTable @{:jclass "HealthBar" :jname "org.allbinary.game.health.HealthBar" :f_animationInterface nil :f_healthInterface nil :f_allbinaryLayer nil} jproto))
    (JR/initReceiver this Paintable/jproto Paintable/jnew_0)
    
    
    
        (set (this :f_allbinaryLayer) _layerInterface)
        (set (this :f_animationInterface) _animationInterface)
        (set (this :f_healthInterface) _healthInterface)
        (JR/invoke (this :f_healthInterface) :jm_addListener this)
        (JR/invoke this :jm_onHealthChange)
    this))
    
(set jm_onHealthChange (fn jm_onHealthChange [this]
        (JR/invoke (this :f_animationInterface) :jm_onHealthChange (JR/idiv (JR/i32 (* (JR/invoke (this :f_healthInterface) :jm_getHealth) (JR/invoke (this :f_allbinaryLayer) :jm_getWidth))) (JR/invoke (this :f_healthInterface) :jm_getMaxHealth)))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_animationInterface) :jm_paintXY _graphics 0 0)))
    
(set jm_paintThreed (fn jm_paintThreed [this _graphics]
        (JR/invoke (this :f_animationInterface) :jm_paintThreedXYZ _graphics 0 0 0)))

(set jproto (table/setproto @{:java-type "HealthBar" :java-interfaces ["HealthListenerInterface" ] :jm_onHealthChange jm_onHealthChange :jm_onHealthChange_0 jm_onHealthChange :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_paintThreed jm_paintThreed :types_jm_paintThreed_1 ["Any" "Graphics" ]  :jm_paintThreed_1 jm_paintThreed} Paintable/jproto))


