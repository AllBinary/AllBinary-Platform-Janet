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
# package org.allbinary.game.ag.layer.hud.basic

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../../org/allbinary/game/graphics/hud/BasicHud :as BasicHud)
(defn- BasicHudFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/game/graphics/hud/BasicHudFactory" "jm_getInstance" args))
(defn- MyFontProcessor/jm_defaultCharWidth [& args] (JR/call jfile "../../../../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_defaultCharWidth" args))
(defn- PrimitiveLongSingleton/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/math/PrimitiveLongSingleton" "jm_getInstance" args))
(defn- PrimitiveLongUtil/jm_createPowerOfTen [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/math/PrimitiveLongUtil" "jm_createPowerOfTen" args))

# Java class NumberStringHud
(var jproto nil)
(var jnew_6 nil)
(var jm_updateMeasurement nil)
(var jm_get nil)
(var jm_add nil)
(var jm_set nil)
(var jm_reduce nil)
(var jm_paint nil)
(var jm_paintXY nil)
(var jm_paintThreed nil)

    
(set jnew_6 (fn jnew_6 [_prependString _max _location _direction _bufferZone _basicColor]
    (var this (JR/constructorTable @{:jclass "NumberStringHud" :jname "org.allbinary.game.ag.layer.hud.basic.NumberStringHud" :f_primitiveLongUtil nil :f_prependString nil :f_PREPEND_STRING nil :f_value 0 :f_max 0 :f_offset 0 :f_valueString nil :f_valueTotalDigits 0} jproto))
        (JR/initReceiver this BasicHud/jproto BasicHud/jnew_4 _location _direction _bufferZone _basicColor)
    
    
    
    
    
    
    
    
        (set (this :f_prependString) _prependString)
        (set (this :f_PREPEND_STRING) (JR/toCharArray _prependString))
        (set (this :f_valueString) (((PrimitiveLongSingleton/jm_getInstance) :f_NUMBER_CHAR_ARRAYS) 0))
        (set (this :f_primitiveLongUtil) (PrimitiveLongUtil/jm_createPowerOfTen (JR/i32 (+ _max 1))))
        (set (this :f_max) _max)
        (set (this :f_value) 0)
        (if (= _direction 0)
            (do
            (error (JR/newException "RuntimeException" ((BasicHudFactory/jm_getInstance) :f_DIRECTION_EXCEPTION)))))
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (var _font (JR/invoke _graphics :jm_getFont))
        (set (this :f_offset) (JR/i32 (+ (JR/invoke _font :jm_stringWidth (this :f_prependString)) (MyFontProcessor/jm_defaultCharWidth _font))))
        (JR/invokeFrom BasicHud/jproto this :jm_updateMeasurement _graphics)))
    
(set jm_get (fn jm_get [this]
        (this :f_value)))
    
(set jm_add (fn jm_add [this _value]
        (JR/invoke this :jm_set (JR/i32 (+ (this :f_value) _value)))))
    
(set jm_set (fn jm_set [this _value]
        (set (this :f_value) _value)
        (if (> (this :f_value) (this :f_max))
            (do
            (set (this :f_value) 0)))
        (set (this :f_valueString) (JR/invoke (this :f_primitiveLongUtil) :jm_getCharArray (this :f_value)))
        (set (this :f_valueTotalDigits) (JR/invoke (this :f_primitiveLongUtil) :jm_getCurrentTotalDigits))))
    
(set jm_reduce (fn jm_reduce [this _value]
        (JR/invoke this :jm_set (JR/i32 (- (this :f_value) _value)))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invokeFrom BasicHud/jproto this :jm_paintDX _graphics (this :f_PREPEND_STRING) 0 (length (this :f_PREPEND_STRING)) (this :f_valueString) 0 (this :f_valueTotalDigits) (this :f_offset))))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (JR/invoke (this :f_myFontProcessor) :jm_process _graphics)
        (var _charArray (this :f_PREPEND_STRING))
        (var _len (length (this :f_PREPEND_STRING)))
        (var _charArray2 (this :f_valueString))
        (var _len2 (this :f_valueTotalDigits))
        (JR/invoke (this :f_basicSetColorUtil) :jm_setBasicColorP _graphics (JR/invoke this :jm_getBasicColorP))
        (JR/invoke _graphics :jm_drawChars _charArray 0 _len _x _y 0)
        (JR/invoke _graphics :jm_drawChars _charArray2 0 _len2 (JR/i32 (- _x (this :f_offset))) _y 0)))
    
(set jm_paintThreed (fn jm_paintThreed [this _graphics]
    nil))

(set jproto (table/setproto @{:java-type "NumberStringHud" :java-interfaces ["PaintableInterface" ] :jm_updateMeasurement jm_updateMeasurement :types_jm_updateMeasurement_1 ["Any" "Graphics" ]  :jm_updateMeasurement_1 jm_updateMeasurement :jm_get jm_get :jm_get_0 jm_get :jm_add jm_add :jm_add_1 jm_add :jm_set jm_set :jm_set_1 jm_set :jm_reduce jm_reduce :jm_reduce_1 jm_reduce :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY :jm_paintThreed jm_paintThreed :types_jm_paintThreed_1 ["Any" "Graphics" ]  :jm_paintThreed_1 jm_paintThreed} BasicHud/jproto))


