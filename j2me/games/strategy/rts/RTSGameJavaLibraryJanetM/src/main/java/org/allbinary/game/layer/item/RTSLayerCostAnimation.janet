# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer.item

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(import ../../../../../org/allbinary/animation/Animation :as Animation)
(defn- MyFontProcessor/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_getInstance" args))
(defn- UpdateMyFontProcessor/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" "jnew_1" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- PrimitiveLongUtil/jm_createPowerOfTen [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/PrimitiveLongUtil" "jm_createPowerOfTen" args))
(defn- EventStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/util/event/EventStrings" "jm_getInstance" args))

# Java class RTSLayerCostAnimation
(var jproto nil)
(var jnew_2 nil)
(var jm_updateMeasurement nil)
(var jm_onEvent nil)
(var jm_onTechEvent nil)
(var jm_update nil)
(var jm_paintXY nil)

    
(set jnew_2 (fn jnew_2 [_image _layerInterfaceFactoryInterface]
    (var this (table/setproto @{:jclass "RTSLayerCostAnimation" :f_logUtil nil :f_primitiveLongUtil nil :f_DOLLAR nil :f_image nil :f_layerInterfaceFactoryInterface nil :f_myFontProcessor nil :f_costString nil :f_len 0 :f_adjustedCostX 0 :f_fontHeight 0} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_primitiveLongUtil (PrimitiveLongUtil/jm_createPowerOfTen 10000))
    (put this :f_DOLLAR "$")
    
    
    (put this :f_myFontProcessor (UpdateMyFontProcessor/jnew_1 this))
    (put this :f_costString ((NullUtil/jm_getInstance) :f_NULL_CHAR_ARRAY))
    
    
    (put this :f_fontHeight 0)
    (JR/superInit this (Animation/jnew_0))
        (set (this :f_image) _image)
        (set (this :f_layerInterfaceFactoryInterface) _layerInterfaceFactoryInterface)
        (:jm_update this)
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (var _font (:jm_getFont _graphics))
        (set (this :f_fontHeight) (:jm_getHeight _font))
        (set (this :f_adjustedCostX) (:jm_stringWidth _font (this :f_DOLLAR)))
        (set (this :f_myFontProcessor) (MyFontProcessor/jm_getInstance))))
    
(set jm_onEvent (fn jm_onEvent [this _event]
        (ForcedLogUtil/jm_log ((EventStrings/jm_getInstance) :f_PERFORMANCE_MESSAGE) this)))
    
(set jm_onTechEvent (fn jm_onTechEvent [this _event]
        (try
            (do
            (:jm_update this))
            ([_e] (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (:jm_put (this :f_logUtil) (_commonStrings :f_EXCEPTION) this "onTechEvent" _e))))))
    
(set jm_update (fn jm_update [this]
        (set (this :f_len) 0)
        (set (this :f_costString) (:jm_getCharArray (this :f_primitiveLongUtil) (:jm_getCost (this :f_layerInterfaceFactoryInterface))))
        (set (this :f_len) (:jm_getCurrentTotalDigits (this :f_primitiveLongUtil)))))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (:jm_process (this :f_myFontProcessor) _graphics)
        ((get Animation/jproto :jm_paintXY) this _graphics _x _y)
        (var _adjustedCostY (JR/i32 (- (:jm_getHeight (this :f_image)) (this :f_fontHeight))))
        (var _xa (JR/i32 (+ _x 2)))
        (:jm_drawString _graphics (this :f_DOLLAR) _xa (JR/i32 (+ _y _adjustedCostY)) 0)
        (:jm_drawChars _graphics (this :f_costString) 0 (this :f_len) (JR/i32 (+ _x (this :f_adjustedCostX))) (JR/i32 (+ _y _adjustedCostY)) 0)))

(set jproto (table/setproto @{:jm_updateMeasurement jm_updateMeasurement :jm_onEvent jm_onEvent :jm_onTechEvent jm_onTechEvent :jm_update jm_update :jm_paintXY jm_paintXY} Animation/jproto))


