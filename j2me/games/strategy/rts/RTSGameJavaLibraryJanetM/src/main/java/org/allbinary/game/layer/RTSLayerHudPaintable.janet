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
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- AndroidUtil/jm_isAndroid [& args] (JR/call jfile "../../../../org/allbinary/AndroidUtil" "jm_isAndroid" args))
(defn- CollidableDestroyableDamageableLayer/jm_getNullInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" "jm_getNullInstance" args))
(import ./SelectionHudPaintable :as SelectionHudPaintable)

# Java class RTSLayerHudPaintable
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_updateMeasurement nil)
(var jm_updateSelectionInfo nil)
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
    (var this (table/setproto @{:jclass "RTSLayerHudPaintable" :f_weaponProperties nil :f_rtsLayer nil :f_costY 0 :f_costY1 0 :f_fontHeight 0} jproto))
    (put this :f_weaponProperties (:jm_getArrayInstance (StringUtil/jm_getInstance)))
    (put this :f_rtsLayer (CollidableDestroyableDamageableLayer/jm_getNullInstance))
    
    
    
    (JR/superInit this (SelectionHudPaintable/jnew_0))
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        ((get SelectionHudPaintable/jproto :jm_updateMeasurement) this _graphics)
        (var _font (:jm_getFont _graphics))
        (set (this :f_fontHeight) (:jm_getHeight _font))
        (set (this :f_costY1) (JR/i32 (+ (this :f_y) (JR/i32 (* (JR/i32 (+ (length (this :f_weaponProperties)) 1)) (this :f_fontHeight))))))
        (if (not (AndroidUtil/jm_isAndroid))
            (do
            (set (this :f_costY) (this :f_costY1)))
            (do
            (set (this :f_costY) (JR/i32 (+ (this :f_y) (JR/i32 (* (JR/i32 (+ (length (this :f_weaponProperties)) 2)) (this :f_fontHeight))))))))))
    
(set jm_updateSelectionInfo (fn jm_updateSelectionInfo [this]
        (:jm_setName this (:jm_getName (:jm_getRtsLayer this)))
        (var _partInterface ((:jm_getPartInterfaceArray (:jm_getRtsLayer this)) 0))
        (set (this :f_weaponProperties) (JR/className (:jm_getWeaponProperties _partInterface)))
        (set (this :f_myFontProcessor) (this :f_updateMyFontProcessor))))
    
(set jm_paint (fn jm_paint [this _graphics]
        ((get SelectionHudPaintable/jproto :jm_paint) this _graphics)
        (var _size (length (this :f_weaponProperties)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (:jm_drawString _graphics ((this :f_weaponProperties) _index) (this :f_textX) (JR/i32 (+ (this :f_y) (JR/i32 (* (JR/i32 (+ _index 1)) (this :f_fontHeight))))) 0))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_setRtsLayer (fn jm_setRtsLayer [this _rtsLayer]
        (set (this :f_rtsLayer) _rtsLayer)))
    
(set jm_getRtsLayer (fn jm_getRtsLayer [this]
    (label jreturn
        (return jreturn (this :f_rtsLayer)))))

(set jproto (table/setproto @{:jm_updateMeasurement jm_updateMeasurement :jm_updateSelectionInfo jm_updateSelectionInfo :jm_paint jm_paint :jm_setRtsLayer jm_setRtsLayer :jm_getRtsLayer jm_getRtsLayer} SelectionHudPaintable/jproto))


