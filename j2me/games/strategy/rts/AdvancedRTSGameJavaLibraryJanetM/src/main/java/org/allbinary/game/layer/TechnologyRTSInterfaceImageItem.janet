# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
(defn- NullImage/jstatic_NULL_IMAGE [& args] (JR/call jfile "../../../../javax/microedition/lcdui/NullImage" "jstatic_NULL_IMAGE" args))
(import ../../../../org/allbinary/graphics/form/item/ABCustomImageItem :as ABCustomImageItem)
(defn- CharArrayFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/java/character/CharArrayFactory" "jm_getInstance" args))
(defn- MyFontProcessor/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_getInstance" args))
(defn- UpdateMyFontProcessor/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" "jnew_1" args))
(defn- PrimitiveLongUtil/jm_createPowerOfTen [& args] (JR/call jfile "../../../../org/allbinary/logic/math/PrimitiveLongUtil" "jm_createPowerOfTen" args))

# Java class TechnologyRTSInterfaceImageItem
(var jproto nil)
(var jnew_6 nil)
(var jm_updateMeasurement nil)
(var jm_getRtsInterface nil)
(var jm_update nil)
(var jm_paintXY nil)

    
(set jnew_6 (fn jnew_6 [_label _img _layout _altText _basicColor _rtsInterface]
    (var this (table/setproto @{:jclass "TechnologyRTSInterfaceImageItem" :f_rtsInterface nil :f_primitiveLongUtil nil :f_LEVEL nil :f_COST nil :f_DOLLAR nil :f_myFontProcessor nil :f_costString nil :f_costLength 0 :f_levelString nil :f_levelLength 0 :f_adjustedCostLabelY 0 :f_adjustedCostX 0 :f_adjustedCostY 0 :f_adjustedLevelX 0 :f_adjustedLevelY 0} jproto))
    
    (put this :f_primitiveLongUtil (PrimitiveLongUtil/jm_createPowerOfTen 10000))
    (put this :f_LEVEL "Level")
    (put this :f_COST "Cost")
    (put this :f_DOLLAR "$")
    (put this :f_myFontProcessor (UpdateMyFontProcessor/jnew_1 this))
    (put this :f_costString (:jm_getZeroCharArray (CharArrayFactory/jm_getInstance)))
    
    (put this :f_levelString (:jm_getZeroCharArray (CharArrayFactory/jm_getInstance)))
    
    
    
    
    
    
        (JR/superInit this (ABCustomImageItem/jnew_6 _label _img _layout _altText _basicColor 0))
        (set (this :f_rtsInterface) _rtsInterface)
        (:jm_update this)
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (var _font (:jm_getFont _graphics))
        (var _fontHeight (:jm_getHeight _font))
        (var _imageHeight 0)
        (var _image (:jm_getImage this))
        (if (not= _image (NullImage/jstatic_NULL_IMAGE))
            (do
            (set _imageHeight (:jm_getHeight _image))))
        (set (this :f_adjustedCostLabelY) (JR/i32 (- (JR/i32 (+ (JR/i32 (- (this :f_yOffset))) _imageHeight)) (JR/i32 (* 3 _fontHeight)))))
        (set (this :f_adjustedCostY) (JR/i32 (- (JR/i32 (+ (JR/i32 (- (this :f_yOffset))) _imageHeight)) (JR/i32 (* 2 _fontHeight)))))
        (set (this :f_adjustedCostX) (JR/i32 (+ 2 (JR/i32 (* (length (this :f_DOLLAR)) (JR/i32 (- _fontHeight 1)))))))
        (set (this :f_adjustedLevelY) (JR/i32 (- (JR/i32 (+ (JR/i32 (- (this :f_yOffset))) _imageHeight)) _fontHeight)))
        (set (this :f_adjustedLevelX) (JR/i32 (+ 2 (JR/i32 (* (length (this :f_LEVEL)) (JR/i32 (- _fontHeight 1)))))))
        (set (this :f_myFontProcessor) (MyFontProcessor/jm_getInstance))))
    
(set jm_getRtsInterface (fn jm_getRtsInterface [this]
    (label jreturn
        (return jreturn (this :f_rtsInterface)))))
    
(set jm_update (fn jm_update [this]
        (set (this :f_costString) (:jm_getCharArray (this :f_primitiveLongUtil) (:jm_getUpgradeCost (:jm_getRtsInterface this))))
        (set (this :f_levelString) (:jm_getCharArray (this :f_primitiveLongUtil) (:jm_getLevel (:jm_getRtsInterface this))))))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (:jm_process (this :f_myFontProcessor) _graphics)
        ((get ABCustomImageItem/jproto :jm_paintXY) this _graphics _x _y)
        (var _xa (JR/i32 (+ _x 2)))
        (:jm_drawString _graphics (this :f_COST) _xa (JR/i32 (+ _y (this :f_adjustedCostLabelY))) 0)
        (:jm_drawString _graphics (this :f_DOLLAR) _xa (JR/i32 (+ _y (this :f_adjustedCostY))) 0)
        (:jm_drawChars _graphics (this :f_costString) 0 (this :f_costLength) (JR/i32 (+ _x (this :f_adjustedCostX))) (JR/i32 (+ _y (this :f_adjustedCostY))) 0)
        (:jm_drawString _graphics (this :f_LEVEL) _xa (JR/i32 (+ _y (this :f_adjustedLevelY))) 0)
        (:jm_drawChars _graphics (this :f_levelString) 0 (this :f_levelLength) (JR/i32 (+ _x (this :f_adjustedLevelX))) (JR/i32 (+ _y (this :f_adjustedLevelY))) 0)))

(set jproto (table/setproto @{:jm_updateMeasurement jm_updateMeasurement :jm_getRtsInterface jm_getRtsInterface :jm_update jm_update :jm_paintXY jm_paintXY} ABCustomImageItem/jproto))


