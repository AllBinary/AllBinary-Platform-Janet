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
# package org.allbinary.game.ag.life

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- HealthBarTwodAnimation/jnew_2 [& args] (JR/call jfile "../../../../../org/allbinary/game/health/HealthBarTwodAnimation" "jnew_2" args))
(import ../../../../../org/allbinary/graphics/paint/Paintable :as Paintable)

# Java class HealthIncludingLifeBar
(var jproto nil)
(var jnew_5 nil)
(var jm_createHealthIncludingLifeBar nil)
(var jm_onHealthChange nil)
(var jm_paint nil)
(var jm_paintThreed nil)

    
(set jm_createHealthIncludingLifeBar (fn jm_createHealthIncludingLifeBar [_layerInterface _life _healthInterface _location _direction]
        (jnew_5 _layerInterface _life _healthInterface (HealthBarTwodAnimation/jnew_2 _layerInterface _location) _direction)))
    
(set jnew_5 (fn jnew_5 [_layerInterface _life _healthInterface _animationInterface _direction]
    (var this (JR/constructorTable @{:jclass "HealthIncludingLifeBar" :jname "org.allbinary.game.ag.life.HealthIncludingLifeBar" :f_animationInterface nil :f_life nil :f_healthInterface nil :f_allbinaryLayer nil} jproto))
    (JR/initReceiver this Paintable/jproto Paintable/jnew_0)
    
    
    
    
        (set (this :f_allbinaryLayer) _layerInterface)
        (set (this :f_animationInterface) _animationInterface)
        (set (this :f_life) _life)
        (set (this :f_healthInterface) _healthInterface)
        (JR/invoke (this :f_healthInterface) :jm_addListener this)
        (JR/invoke this :jm_onHealthChange)
    this))
    
(set jm_onHealthChange (fn jm_onHealthChange [this]
        (JR/invoke (this :f_animationInterface) :jm_onHealthChange (JR/idiv (JR/i32 (* (JR/i32 (+ (JR/invoke (this :f_healthInterface) :jm_getHealth) (JR/i32 (* (JR/invoke (this :f_healthInterface) :jm_getMaxHealth) (JR/invoke (this :f_life) :jm_get))))) (JR/invoke (this :f_allbinaryLayer) :jm_getWidth))) (JR/i32 (+ (JR/invoke (this :f_healthInterface) :jm_getMaxHealth) (JR/i32 (* (JR/invoke (this :f_healthInterface) :jm_getMaxHealth) (JR/invoke (this :f_life) :jm_getStartLives)))))))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_animationInterface) :jm_paintXY _graphics 0 0)))
    
(set jm_paintThreed (fn jm_paintThreed [this _graphics]
        (JR/invoke (this :f_animationInterface) :jm_paintThreedXYZ _graphics 0 0 0)))

(set jproto (table/setproto @{:java-type "HealthIncludingLifeBar" :java-interfaces ["HealthListenerInterface" ] :jm_onHealthChange jm_onHealthChange :jm_onHealthChange_0 jm_onHealthChange :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_paintThreed jm_paintThreed :types_jm_paintThreed_1 ["Any" "Graphics" ]  :jm_paintThreed_1 jm_paintThreed} Paintable/jproto))


