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
# package org.allbinary.game.ag.layer.hud.basic.life

(import ../../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../../../org/allbinary/game/graphics/hud/BasicHud :as BasicHud)
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))

# Java class LivesHudWidget
(var jproto nil)
(var jnew_4 nil)
(var jm_updateMeasurement nil)
(var jm_onDisplayChangeEvent nil)
(var jm_setX nil)
(var jm_paint nil)
(var jm_paintThreed nil)
(var jm_getLifeInterface nil)

    
(set jnew_4 (fn jnew_4 [_animationInterface _lifeInterface _location _direction]
    (var this (JR/constructorTable @{:jclass "LivesHudWidget" :jname "org.allbinary.game.ag.layer.hud.basic.life.LivesHudWidget" :f_lifeInterface nil :f_xArray nil :f_animationInterface nil} jproto))
        (JR/initReceiver this BasicHud/jproto BasicHud/jnew_4 _location _direction 2 ((BasicColorFactory/jm_getInstance) :f_WHITE))
    
    
    
        (set (this :f_lifeInterface) _lifeInterface)
        (var _size (JR/invoke (JR/invoke this :jm_getLifeInterface) :jm_getMaxlives))
        (set (this :f_xArray) (JR/tagArray "I" (array/new-filled _size 0)))
        (set (this :f_animationInterface) _animationInterface)
        (set (this :f_updateMaxWidth) (JR/i32 (* (JR/invoke (this :f_lifeInterface) :jm_getMaxlives) 16)))
        (set (this :f_updateMaxHeight) 16)
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (JR/invokeFrom BasicHud/jproto this :jm_updateMeasurement _graphics)
        (var _maxLives (JR/invoke (JR/invoke this :jm_getLifeInterface) :jm_getMaxlives))
        (do
            (var _index 0)
            (while (< _index _maxLives)
                (do
            (set ((this :f_xArray) _index) (JR/i32 (+ (JR/invoke this :jm_getX) (JR/i32 (* _index 16))))))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_onDisplayChangeEvent (fn jm_onDisplayChangeEvent [this _displayChangeEvent]
        (JR/invokeFrom BasicHud/jproto this :jm_onDisplayChangeEvent _displayChangeEvent)
        (set (this :f_myFontProcessor) (this :f_updateMyFontProcessor))))
    
(set jm_setX (fn jm_setX [this _x]
        (JR/invokeFrom BasicHud/jproto this :jm_setX _x)
        (set (this :f_myFontProcessor) (this :f_updateMyFontProcessor))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_myFontProcessor) :jm_process _graphics)
        (do
            (var _index (JR/invoke (JR/invoke this :jm_getLifeInterface) :jm_get))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (JR/invoke (this :f_animationInterface) :jm_paintXY _graphics ((this :f_xArray) _index) (JR/invoke this :jm_getY)))))))
    
(set jm_paintThreed (fn jm_paintThreed [this _graphics]
    nil))
    
(set jm_getLifeInterface (fn jm_getLifeInterface [this]
        (this :f_lifeInterface)))

(set jproto (table/setproto @{:java-type "LivesHudWidget" :java-interfaces ["PaintableInterface" ] :jm_updateMeasurement jm_updateMeasurement :types_jm_updateMeasurement_1 ["Any" "Graphics" ]  :jm_updateMeasurement_1 jm_updateMeasurement :jm_onDisplayChangeEvent jm_onDisplayChangeEvent :types_jm_onDisplayChangeEvent_1 ["Any" "DisplayChangeEvent" ]  :jm_onDisplayChangeEvent_1 jm_onDisplayChangeEvent :jm_setX jm_setX :jm_setX_1 jm_setX :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_paintThreed jm_paintThreed :types_jm_paintThreed_1 ["Any" "Graphics" ]  :jm_paintThreed_1 jm_paintThreed :jm_getLifeInterface jm_getLifeInterface :jm_getLifeInterface_0 jm_getLifeInterface} BasicHud/jproto))


