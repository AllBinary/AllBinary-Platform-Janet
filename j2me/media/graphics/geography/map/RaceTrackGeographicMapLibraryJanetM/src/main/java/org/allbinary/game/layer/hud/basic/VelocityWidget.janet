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
# package org.allbinary.game.layer.hud.basic

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- OpenGLFeatureUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/graphics/opengles/OpenGLFeatureUtil" "jm_getInstance" args))
(import ../../../../../../org/allbinary/game/graphics/hud/BasicHud :as BasicHud)
(defn- MyFontProcessor/jm_defaultStringWidth [& args] (JR/call jfile "../../../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_defaultStringWidth" args))
(defn- MathUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/math/MathUtil" "jm_getInstance" args))
(defn- PrimitiveLongSingleton/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/math/PrimitiveLongSingleton" "jm_getInstance" args))
(defn- PrimitiveLongUtil/jm_createPowerOfTen [& args] (JR/call jfile "../../../../../../org/allbinary/logic/math/PrimitiveLongUtil" "jm_createPowerOfTen" args))

# Java class VelocityWidget
(var jproto nil)
(var jnew_4 nil)
(var jm_updateMeasurement nil)
(var jm_get nil)
(var jm_add nil)
(var jm_set nil)
(var jm_reduce nil)
(var jm_paint nil)

    
(set jnew_4 (fn jnew_4 [_powerOfTenVelocity _location _direction _basicColor]
    (var this (table/setproto @{:jclass "VelocityWidget" :f_KILOMETERS_PER_HOUR_STR nil :f_totalChars 0 :f_velocity 0 :f_maxVelocity 0 :f_string nil :f_totalDigits 0 :f_powerOfTenVelocity 0 :f_primitiveLongUtil nil :f_offset 0 :f_offset2 0} jproto))
    (put this :f_KILOMETERS_PER_HOUR_STR @[(get " " 0) (get "k" 0) (get "m" 0) (get "/" 0) (get "h" 0)])
    (put this :f_totalChars (length (this :f_KILOMETERS_PER_HOUR_STR)))
    
    
    (put this :f_string ((PrimitiveLongSingleton/jm_getInstance) :f_ZERO))
    (put this :f_totalDigits 1)
    
    
    (put this :f_offset 0)
    (put this :f_offset2 0)
        (JR/superInit this (BasicHud/jnew_4 _location _direction 2 _basicColor))
        (set (this :f_powerOfTenVelocity) _powerOfTenVelocity)
        (set (this :f_maxVelocity) _powerOfTenVelocity)
        (set (this :f_velocity) 0)
        (set (this :f_primitiveLongUtil) (PrimitiveLongUtil/jm_createPowerOfTen _powerOfTenVelocity))
        (set (this :f_updateMaxHeight) 14)
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (var _font (:jm_getFont _graphics))
        (set (this :f_updateMaxWidth) (JR/i32 (* (:jm_getSize _font) (JR/i32 (+ (JR/i32 (+ 5 (:jm_getTotalDigits (MathUtil/jm_getInstance) (this :f_powerOfTenVelocity)))) 1)))))
        ((get BasicHud/jproto :jm_updateMeasurement) this _graphics)
        (set (this :f_offset) (JR/i32 (+ (MyFontProcessor/jm_defaultStringWidth _font (:jm_getMaxDigits (this :f_primitiveLongUtil))) (MyFontProcessor/jm_defaultStringWidth _font 2))))
        (set (this :f_offset2) (JR/i32 (- (JR/i32 (- (this :f_offset) (MyFontProcessor/jm_defaultStringWidth _font (this :f_totalDigits)))) (MyFontProcessor/jm_defaultStringWidth _font 2))))))
    
(set jm_get (fn jm_get [this]
    (label jreturn
        (return jreturn (this :f_velocity)))))
    
(set jm_add (fn jm_add [this _value]
        (:jm_set this (JR/i32 (+ (this :f_velocity) _value)))))
    
(set jm_set (fn jm_set [this _value]
        (var _lastVelocity (this :f_velocity))
        (set (this :f_velocity) _value)
        (if (> (this :f_velocity) (this :f_maxVelocity))
            (do
            (set (this :f_velocity) 0)))
        (if (not= _lastVelocity (this :f_velocity))
            (do
            (set (this :f_string) (:jm_getCharArray (this :f_primitiveLongUtil) (JR/i32 (* (this :f_velocity) 18))))
            (if (:jm_isAnyThreed (OpenGLFeatureUtil/jm_getInstance))
                (do
                (set (this :f_totalDigits) (JR/i32 (+ (:jm_getCurrentTotalDigits (this :f_primitiveLongUtil)) 1))))
                (do
                (set (this :f_totalDigits) (:jm_getCurrentTotalDigits (this :f_primitiveLongUtil)))))
            (set (this :f_myFontProcessor) (this :f_updateMyFontProcessor))))))
    
(set jm_reduce (fn jm_reduce [this _value]
        (:jm_set this (JR/i32 (- (this :f_velocity) _value)))))
    
(set jm_paint (fn jm_paint [this _graphics]
        ((get BasicHud/jproto :jm_paintDXY) this _graphics (this :f_string) 0 (this :f_totalDigits) (this :f_KILOMETERS_PER_HOUR_STR) 0 (this :f_totalChars) (this :f_offset2) (this :f_offset))))

(set jproto (table/setproto @{:jm_updateMeasurement jm_updateMeasurement :jm_get jm_get :jm_add jm_add :jm_set jm_set :jm_reduce jm_reduce :jm_paint jm_paint} BasicHud/jproto))


