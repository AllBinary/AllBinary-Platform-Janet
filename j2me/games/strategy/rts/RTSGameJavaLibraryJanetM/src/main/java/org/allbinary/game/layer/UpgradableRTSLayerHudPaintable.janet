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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CollidableDestroyableDamageableLayer/jm_getNullInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" "jm_getNullInstance" args))
(defn- CharArrayFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/java/character/CharArrayFactory" "jm_getInstance" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- MyFontProcessor/jm_defaultCharWidth [& args] (JR/call jfile "../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_defaultCharWidth" args))
(defn- CommonButtons/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/input/motion/button/CommonButtons" "jm_getInstance" args))
(import ./SelectionHudPaintable :as SelectionHudPaintable)
(defn- RTSLayerCompositePaintable/jnew_1 [& args] (JR/call jfile "./RTSLayerCompositePaintable" "jnew_1" args))
(defn- UpgradableWideRTSLayerPaintable/jnew_1 [& args] (JR/call jfile "./UpgradableWideRTSLayerPaintable" "jnew_1" args))

# Java class UpgradableRTSLayerHudPaintable
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_updateMeasurement nil)
(var jm_update nil)
(var jm_updateSelectionInfo nil)
(var jm_updateInfo nil)
(var jm_paint nil)
(var jm_setRtsLayer nil)
(var jm_getRtsLayer nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "UpgradableRTSLayerHudPaintable" :f_PERCENT nil :f_rtsLayer nil :f_costY 0 :f_costY1 0 :f_percentCompleteX2 0 :f_rtsLayerCompositePaintableLateInit nil :f_charHeight 0 :f_charWidth 0 :f_percentComplete 0 :f_percentCompleteX 0 :f_percentCompleteArray nil :f_currentTotalDigits 0} jproto))
    (put this :f_PERCENT "%")
    (put this :f_rtsLayer (CollidableDestroyableDamageableLayer/jm_getNullInstance))
    
    
    
    
    
    
    
    
    (put this :f_percentCompleteArray (:jm_getZeroCharArray (CharArrayFactory/jm_getInstance)))
    
    (JR/superInit this (SelectionHudPaintable/jnew_0))
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        ((get SelectionHudPaintable/jproto :jm_updateMeasurement) this _graphics)
        (var _font (:jm_getFont _graphics))
        (set (this :f_charHeight) (:jm_getHeight _font))
        (set (this :f_charWidth) (MyFontProcessor/jm_defaultCharWidth _font))))
    
(set jm_update (fn jm_update [this]
        ((get SelectionHudPaintable/jproto :jm_update) this)
        (var _commonButtons (CommonButtons/jm_getInstance))
        (set (this :f_costY) (JR/i32 (+ (this :f_y) (_commonButtons :f_STANDARD_BUTTON_SIZE))))
        (set (this :f_costY1) (JR/i32 (- (JR/i32 (+ (this :f_y) (_commonButtons :f_STANDARD_BUTTON_SIZE))) (this :f_charHeight))))
        (set (this :f_percentCompleteX2) (JR/i32 (- (JR/i32 (+ (this :f_imageX) (_commonButtons :f_STANDARD_BUTTON_SIZE))) (this :f_charWidth))))
        (var _displayInfoSingleton (DisplayInfoSingleton/jm_getInstance))
        (if (> (:jm_getLastWidth _displayInfoSingleton) 320)
            (do
            (set (this :f_rtsLayerCompositePaintableLateInit) (UpgradableWideRTSLayerPaintable/jnew_1 this)))
            (do
            (set (this :f_rtsLayerCompositePaintableLateInit) (RTSLayerCompositePaintable/jnew_1 this))))))
    
(set jm_updateSelectionInfo (fn jm_updateSelectionInfo [this]
        (var _rtsLayer (:jm_getRtsLayer this))
        (:jm_update (this :f_rtsLayerCompositePaintableLateInit) _rtsLayer)
        (:jm_setAnimationInterface this (:jm_getVerticleBuildAnimationInterface _rtsLayer))
        (:jm_setName this (:jm_getName _rtsLayer))))
    
(set jm_updateInfo (fn jm_updateInfo [this]
        (var _rtsLayer (:jm_getRtsLayer this))
        (set (this :f_percentComplete) (:jm_getPercentComplete _rtsLayer))
        (if (< (this :f_percentComplete) 10)
            (do
            (set (this :f_percentCompleteX) 32))
            (if (< (this :f_percentComplete) 100)
            (do
            (set (this :f_percentCompleteX) 24))
            (do
            (set (this :f_percentCompleteX) 16))))
        (set (this :f_percentCompleteArray) (JR/className (:jm_getPrimitiveLongUtil this)))
        (set (this :f_currentTotalDigits) (JR/className (:jm_getPrimitiveLongUtil this)))))
    
(set jm_paint (fn jm_paint [this _graphics]
        ((get SelectionHudPaintable/jproto :jm_paint) this _graphics)
        (:jm_paint (this :f_rtsLayerCompositePaintableLateInit) _graphics)
        (:jm_drawChars _graphics (this :f_percentCompleteArray) 0 (this :f_currentTotalDigits) (JR/i32 (+ (this :f_imageX) (this :f_percentCompleteX))) (this :f_costY) 0)
        (:jm_drawString _graphics (this :f_PERCENT) (this :f_percentCompleteX2) (this :f_costY) 0)
        (JR/className (:jm_getAnimationInterface this))))
    
(set jm_setRtsLayer (fn jm_setRtsLayer [this _rtsLayer]
        (set (this :f_rtsLayer) _rtsLayer)))
    
(set jm_getRtsLayer (fn jm_getRtsLayer [this]
    (label jreturn
        (return jreturn (this :f_rtsLayer)))))

(set jproto (table/setproto @{:jm_updateMeasurement jm_updateMeasurement :jm_update jm_update :jm_updateSelectionInfo jm_updateSelectionInfo :jm_updateInfo jm_updateInfo :jm_paint jm_paint :jm_setRtsLayer jm_setRtsLayer :jm_getRtsLayer jm_getRtsLayer} SelectionHudPaintable/jproto))


