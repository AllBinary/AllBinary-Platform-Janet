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
# package org.allbinary.game.ag.layer.hud.basic.health

(import ../../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../../../org/allbinary/game/graphics/hud/BasicHud :as BasicHud)
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- NoTimeDelayHelper/jstatic_SINGLETON [& args] (JR/call jfile "../../../../../../../../org/allbinary/time/NoTimeDelayHelper" "jstatic_SINGLETON" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))

# Java class HealthHudWidget
(var jproto nil)
(var jnew_4 nil)
(var jm_update nil)
(var jm_setX nil)
(var jm_onHealthChange nil)
(var jm_paint nil)
(var jm_paintThreed nil)

    
(set jnew_4 (fn jnew_4 [_animationInterface _healthInterface _location _direction]
    (var this (JR/constructorTable @{:jclass "HealthHudWidget" :jname "org.allbinary.game.ag.layer.hud.basic.health.HealthHudWidget" :f_healthScale 0 :f_animationInterface nil :f_healthInterface nil :f_max 0 :f_xArray nil :f_gameTickTimeDelayHelper nil :f_timeDelayHelper nil :f_slowBeatTimeDelayHelper nil :f_mediumBeatTimeDelayHelper nil :f_fastBeatTimeDelayHelper nil} jproto))
        (JR/initReceiver this BasicHud/jproto BasicHud/jnew_4 _location _direction 2 ((BasicColorFactory/jm_getInstance) :f_WHITE))
    
    
    
    
    
    (put this :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance))
    (put this :f_timeDelayHelper (NoTimeDelayHelper/jstatic_SINGLETON))
    (put this :f_slowBeatTimeDelayHelper (TimeDelayHelper/jnew_1 1280))
    (put this :f_mediumBeatTimeDelayHelper (TimeDelayHelper/jnew_1 640))
    (put this :f_fastBeatTimeDelayHelper (TimeDelayHelper/jnew_1 320))
        (set (this :f_animationInterface) _animationInterface)
        (set (this :f_healthInterface) _healthInterface)
        (JR/invoke (this :f_healthInterface) :jm_addListener this)
        (set (this :f_healthScale) (JR/i32 (+ (JR/idiv (JR/invoke (this :f_healthInterface) :jm_getMaxHealth) 6) 1)))
        (JR/invoke this :jm_onHealthChange)
        (set (this :f_updateMaxWidth) (JR/i32 (* (JR/invoke _healthInterface :jm_getMaxHealth) 16)))
        (set (this :f_updateMaxHeight) 16)
        (set (this :f_xArray) (JR/tagArray "I" (array/new-filled 30 0)))
        (JR/invoke this :jm_update)
    this))
    
(set jm_update (fn jm_update [this]
        (if (not (nil? (this :f_xArray)))
            (do
            (do
                (var _index 0)
                (while (< _index (length (this :f_xArray)))
                    (do
                (set ((this :f_xArray) _index) (JR/i32 (+ (JR/invoke this :jm_getX) (JR/i32 (* _index 16))))))
                    (do (set _index (JR/i32 (+ _index 1))))))))))
    
(set jm_setX (fn jm_setX [this _x]
        (JR/invokeFrom BasicHud/jproto this :jm_setX _x)
        (JR/invoke this :jm_update)))
    
(set jm_onHealthChange (fn jm_onHealthChange [this]
        (set (this :f_max) (JR/idiv (JR/invoke (this :f_healthInterface) :jm_getHealth) (this :f_healthScale)))
        (set (this :f_timeDelayHelper) (NoTimeDelayHelper/jstatic_SINGLETON))
        (if (and (<= (this :f_max) 1) (JR/invoke (this :f_healthInterface) :jm_isAlive))
            (do
            (set (this :f_max) 1)
            (if (> (JR/i32 (- (this :f_healthScale) (JR/invoke (this :f_healthInterface) :jm_getHealth))) (JR/idiv (JR/i32 (* (this :f_healthScale) 2)) 3))
                (do
                (set (this :f_timeDelayHelper) (this :f_slowBeatTimeDelayHelper)))
                (if (> (JR/i32 (- (this :f_healthScale) (JR/invoke (this :f_healthInterface) :jm_getHealth))) (JR/idiv (this :f_healthScale) 3))
                (do
                (set (this :f_timeDelayHelper) (this :f_mediumBeatTimeDelayHelper)))
                (do
                (set (this :f_timeDelayHelper) (this :f_fastBeatTimeDelayHelper)))))))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_myFontProcessor) :jm_process _graphics)
        (do
            (var _index 0)
            (while (< _index (this :f_max))
                (do
            (if (JR/invoke (this :f_timeDelayHelper) :jm_isTime ((this :f_gameTickTimeDelayHelper) :f_startTime))
                (do
                (JR/invoke (this :f_animationInterface) :jm_paintXY _graphics ((this :f_xArray) _index) (JR/invoke this :jm_getY)))))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_paintThreed (fn jm_paintThreed [this _graphics]
    nil))

(set jproto (table/setproto @{:java-type "HealthHudWidget" :java-interfaces ["PaintableInterface" "HealthListenerInterface" ] :jm_update jm_update :jm_update_0 jm_update :jm_setX jm_setX :jm_setX_1 jm_setX :jm_onHealthChange jm_onHealthChange :jm_onHealthChange_0 jm_onHealthChange :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_paintThreed jm_paintThreed :types_jm_paintThreed_1 ["Any" "Graphics" ]  :jm_paintThreed_1 jm_paintThreed} BasicHud/jproto))


