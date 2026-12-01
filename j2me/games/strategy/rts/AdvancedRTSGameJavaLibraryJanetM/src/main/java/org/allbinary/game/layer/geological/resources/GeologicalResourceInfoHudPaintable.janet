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
# package org.allbinary.game.layer.geological.resources

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../org/allbinary/game/layer/waypoint/WaypointInfoHudPaintable :as WaypointInfoHudPaintable)
(defn- KeyValueDrawCharArray/jnew_2 [& args] (JR/call jfile "../../../../../../org/allbinary/graphics/draw/KeyValueDrawCharArray" "jnew_2" args))

# Java class GeologicalResourceInfoHudPaintable
(var jproto nil)
(var jcell_RESOURCES :jnone)
(var jstatic_RESOURCES nil)
(var jsetstatic_RESOURCES nil)
(var jnew_0 nil)
(var jm_updateMeasurement nil)
(var jm_updateSelectionInfo nil)
(var jm_paint nil)

(set jstatic_RESOURCES (fn jstatic_RESOURCES []
  (when (= jcell_RESOURCES :jnone) (set jcell_RESOURCES "Resources: "))
  jcell_RESOURCES))
(set jsetstatic_RESOURCES (fn jsetstatic_RESOURCES [value] (set jcell_RESOURCES value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "GeologicalResourceInfoHudPaintable" :f_keyvalueDrawString nil :f_fontHeight 0} jproto))
    
    (put this :f_fontHeight 0)
    (JR/superInit this (WaypointInfoHudPaintable/jnew_0))
        (set (this :f_keyvalueDrawString) (KeyValueDrawCharArray/jnew_2 (jstatic_RESOURCES) (this :f_textX)))
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        ((get WaypointInfoHudPaintable/jproto :jm_updateMeasurement) this _graphics)
        (var _font (:jm_getFont _graphics))
        (set (this :f_fontHeight) (JR/i32 (* 2 (:jm_getHeight _font))))))
    
(set jm_updateSelectionInfo (fn jm_updateSelectionInfo [this]
        ((get WaypointInfoHudPaintable/jproto :jm_updateSelectionInfo) this)
        (var _rtsLayer (this :f_rtsLayerP))
        (var _list (JR/className (_rtsLayer :f_geographicMapCellPositionAreaBase)))
        (var _total 0)
        (do
            (var _index (:jm_size _list))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (var _geographicMapCellPosition (:jm_get _list _index))
            (set _total (JR/i32 (+ _total (JR/className (:jm_getGeologicalResource _geographicMapCellPosition))))))))
        (:jm_update (this :f_keyvalueDrawString) (JR/className (:jm_getPrimitiveLongUtil this)) (JR/className (:jm_getPrimitiveLongUtil this)))))
    
(set jm_paint (fn jm_paint [this _graphics]
        ((get WaypointInfoHudPaintable/jproto :jm_paint) this _graphics)
        (:jm_paint (this :f_keyvalueDrawString) _graphics (JR/i32 (+ (this :f_y) (this :f_fontHeight))))))

(set jproto (table/setproto @{:jm_updateMeasurement jm_updateMeasurement :jm_updateSelectionInfo jm_updateSelectionInfo :jm_paint jm_paint} WaypointInfoHudPaintable/jproto))


