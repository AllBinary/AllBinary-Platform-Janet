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
(import ../../../../../org/allbinary/animation/Animation :as Animation)
(defn- MyFontProcessor/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_getInstance" args))
(defn- UpdateMyFontProcessor/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" "jnew_1" args))

# Java class RTSLayerTextAnimation
(var jproto nil)
(var jnew_2 nil)
(var jm_updateMeasurement nil)
(var jm_paintXY nil)

    
(set jnew_2 (fn jnew_2 [_text _image]
    (var this (table/setproto @{:jclass "RTSLayerTextAnimation" :f_image nil :f_text nil :f_myFontProcessor nil :f_fontHeight 0} jproto))
    
    
    (put this :f_myFontProcessor (UpdateMyFontProcessor/jnew_1 this))
    (put this :f_fontHeight 0)
    (JR/superInit this (Animation/jnew_0))
        (set (this :f_text) _text)
        (set (this :f_image) _image)
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (var _font (:jm_getFont _graphics))
        (set (this :f_fontHeight) (:jm_getHeight _font))
        (set (this :f_myFontProcessor) (MyFontProcessor/jm_getInstance))))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (:jm_process (this :f_myFontProcessor) _graphics)
        ((get Animation/jproto :jm_paintXY) this _graphics _x _y)
        (var _adjustedCostY (JR/i32 (- (:jm_getHeight (this :f_image)) (this :f_fontHeight))))
        (:jm_drawString _graphics (this :f_text) _x (JR/i32 (+ _y _adjustedCostY)) 0)))

(set jproto (table/setproto @{:jm_updateMeasurement jm_updateMeasurement :jm_paintXY jm_paintXY} Animation/jproto))


