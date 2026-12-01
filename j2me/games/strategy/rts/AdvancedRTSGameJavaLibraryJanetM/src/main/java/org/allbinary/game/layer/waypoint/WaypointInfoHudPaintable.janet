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
# package org.allbinary.game.layer.waypoint

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/NullPathFindingLayer" "jstatic_NULL_PATH_FINDING_LAYER" args))
(import ../../../../../org/allbinary/game/layer/SelectionHudPaintable :as SelectionHudPaintable)
(defn- KeyValueDrawString/jnew_2 [& args] (JR/call jfile "../../../../../org/allbinary/graphics/draw/KeyValueDrawString" "jnew_2" args))

# Java class WaypointInfoHudPaintable
(var jproto nil)
(var jnew_0 nil)
(var jm_updateMeasurement nil)
(var jm_updateSelectionInfo nil)
(var jm_setRtsLayer nil)
(var jm_getRtsLayer nil)
(var jm_paint nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "WaypointInfoHudPaintable" :f_keyvalueDrawString nil :f_rtsLayerP nil :f_textLine2Y 0} jproto))
    
    (put this :f_rtsLayerP (NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER))
    
    (JR/superInit this (SelectionHudPaintable/jnew_0))
        (set (this :f_keyvalueDrawString) (KeyValueDrawString/jnew_2 "Owner: " (this :f_textX)))
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        ((get SelectionHudPaintable/jproto :jm_updateMeasurement) this _graphics)
        (var _font (:jm_getFont _graphics))
        (set (this :f_textLine2Y) (JR/i32 (+ (this :f_y) (:jm_getHeight _font))))))
    
(set jm_updateSelectionInfo (fn jm_updateSelectionInfo [this]
        (var _rtsLayer (this :f_rtsLayerP))
        (:jm_setName this (:jm_getName _rtsLayer))
        (:jm_setAnimationInterface this (:jm_getVerticleBuildAnimationInterface _rtsLayer))
        (:jm_update (this :f_keyvalueDrawString) (JR/className (:jm_getParentLayer _rtsLayer)))))
    
(set jm_setRtsLayer (fn jm_setRtsLayer [this _rtsLayer]
        (set (this :f_rtsLayerP) _rtsLayer)))
    
(set jm_getRtsLayer (fn jm_getRtsLayer [this]
    (label jreturn
        (return jreturn (this :f_rtsLayerP)))))
    
(set jm_paint (fn jm_paint [this _graphics]
        ((get SelectionHudPaintable/jproto :jm_paint) this _graphics)
        (:jm_paint (this :f_keyvalueDrawString) _graphics (this :f_textLine2Y))
        (JR/className (:jm_getAnimationInterface this))))

(set jproto (table/setproto @{:jm_updateMeasurement jm_updateMeasurement :jm_updateSelectionInfo jm_updateSelectionInfo :jm_setRtsLayer jm_setRtsLayer :jm_getRtsLayer jm_getRtsLayer :jm_paint jm_paint} SelectionHudPaintable/jproto))


