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
# package org.allbinary.game.ag.layer.hud.basic.level

(import ../../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../../../org/allbinary/game/graphics/hud/BasicHud :as BasicHud)
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- PrimitiveLongUtil/jm_createPowerOfTen [& args] (JR/call jfile "../../../../../../../../org/allbinary/logic/math/PrimitiveLongUtil" "jm_createPowerOfTen" args))

# Java class LevelHudWidget
(var jproto nil)
(var jnew_3 nil)
(var jm_createHud nil)
(var jm_updateMeasurement nil)
(var jm_update nil)
(var jm_setLevel nil)
(var jm_nextLevel nil)
(var jm_previousLevel nil)
(var jm_isComplete nil)
(var jm_paint nil)
(var jm_paintThreed nil)

    
(set jm_createHud (fn jm_createHud [_maxlevel _location _direction]
        (jnew_3 _maxlevel _location _direction)))
    
(set jnew_3 (fn jnew_3 [_maxlevel _location _direction]
    (var this (JR/constructorTable @{:jclass "LevelHudWidget" :jname "org.allbinary.game.ag.layer.hud.basic.level.LevelHudWidget" :f_level 0 :f_maxlevel 0 :f_levelString nil :f_levelNumberCharArray nil :f_levelNumberTotalDigits 0 :f_offset 0 :f_primitiveLongUtil nil} jproto))
        (JR/initReceiver this BasicHud/jproto BasicHud/jnew_4 _location _direction 2 ((BasicColorFactory/jm_getInstance) :f_GREY))
    
    
    
    (put this :f_levelNumberCharArray ((NullUtil/jm_getInstance) :f_NULL_CHAR_ARRAY))
    
    
    
        (set (this :f_primitiveLongUtil) (PrimitiveLongUtil/jm_createPowerOfTen 1000))
        (var _LEVEL "Lv ")
        (set (this :f_levelString) (JR/toCharArray _LEVEL))
        (set (this :f_maxlevel) _maxlevel)
        (set (this :f_level) _maxlevel)
        (JR/invoke this :jm_update)
        (set (this :f_updateMaxHeight) 14)
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (var _font (JR/invoke _graphics :jm_getFont))
        (set (this :f_updateMaxWidth) (JR/i32 (* (JR/invoke _font :jm_getSize) 4)))
        (set (this :f_offset) (JR/i32 (+ (JR/invoke _font :jm_charsWidth (this :f_levelString) 0 (length (this :f_levelString))) (JR/invoke _font :jm_getSize))))
        (JR/invokeFrom BasicHud/jproto this :jm_updateMeasurement _graphics)))
    
(set jm_update (fn jm_update [this]
        (set (this :f_levelNumberCharArray) (JR/invoke (this :f_primitiveLongUtil) :jm_getCharArray (this :f_level)))
        (set (this :f_levelNumberTotalDigits) (JR/invoke (this :f_primitiveLongUtil) :jm_getCurrentTotalDigits))))
    
(set jm_setLevel (fn jm_setLevel [this _level]
        (set (this :f_level) _level)
        (JR/invoke this :jm_update)))
    
(set jm_nextLevel (fn jm_nextLevel [this]
        (set (this :f_level) (JR/i32 (+ (this :f_level) 1)))
        (JR/invoke this :jm_update)))
    
(set jm_previousLevel (fn jm_previousLevel [this]
        (set (this :f_level) (JR/i32 (- (this :f_level) 1)))
        (if (< (this :f_level) 0)
            (do
            (set (this :f_level) 0)))
        (JR/invoke this :jm_update)))
    
(set jm_isComplete (fn jm_isComplete [this]
        (if (<= (this :f_level) (this :f_maxlevel))
            (do
            (break false))
            (do
            (break true)))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invokeFrom BasicHud/jproto this :jm_paintDX _graphics (this :f_levelString) 0 (length (this :f_levelString)) (this :f_levelNumberCharArray) 0 (this :f_levelNumberTotalDigits) (this :f_offset))))
    
(set jm_paintThreed (fn jm_paintThreed [this _graphics]
    nil))

(set jproto (table/setproto @{:java-type "LevelHudWidget" :java-interfaces ["PaintableInterface" ] :jm_updateMeasurement jm_updateMeasurement :types_jm_updateMeasurement_1 ["Any" "Graphics" ]  :jm_updateMeasurement_1 jm_updateMeasurement :jm_update jm_update :jm_update_0 jm_update :jm_setLevel jm_setLevel :jm_setLevel_1 jm_setLevel :jm_nextLevel jm_nextLevel :jm_nextLevel_0 jm_nextLevel :jm_previousLevel jm_previousLevel :jm_previousLevel_0 jm_previousLevel :jm_isComplete jm_isComplete :jm_isComplete_0 jm_isComplete :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_paintThreed jm_paintThreed :types_jm_paintThreed_1 ["Any" "Graphics" ]  :jm_paintThreed_1 jm_paintThreed} BasicHud/jproto))


