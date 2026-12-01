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
# package org.allbinary.game.view

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER [& args] (JR/call jfile "../../../../org/allbinary/layer/AllBinaryLayer" "jstatic_NULL_ALLBINARY_LAYER" args))
(defn- NullLayer/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/layer/NullLayer" "jm_getInstance" args))
(import ../../../../org/allbinary/view/ViewPosition :as ViewPosition)

# Java class StaticTileLayerIntoPositionViewPosition
(var jproto nil)
(var jcell_tiledLayer :jnone)
(var jstatic_tiledLayer nil)
(var jsetstatic_tiledLayer nil)
(var jcell_layer :jnone)
(var jstatic_layer nil)
(var jsetstatic_layer nil)
(var jnew_0 nil)
(var jm_getX nil)
(var jm_getY nil)
(var jm_getZ nil)
(var jm_setTiledLayer nil)

(set jstatic_tiledLayer (fn jstatic_tiledLayer []
  (when (= jcell_tiledLayer :jnone) (set jcell_tiledLayer (NullLayer/jm_getInstance)))
  jcell_tiledLayer))
(set jsetstatic_tiledLayer (fn jsetstatic_tiledLayer [value] (set jcell_tiledLayer value)))

(set jstatic_layer (fn jstatic_layer []
  (when (= jcell_layer :jnone) (set jcell_layer (AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER)))
  jcell_layer))
(set jsetstatic_layer (fn jsetstatic_layer [value] (set jcell_layer value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "StaticTileLayerIntoPositionViewPosition"} jproto))
        (JR/superInit this (ViewPosition/jnew_3 0 0 0))
    this))
    
(set jm_getX (fn jm_getX [this]
    (label jreturn
        (return jreturn (JR/i32 (- ((get ViewPosition/jproto :jm_getX) this) (JR/className (jstatic_tiledLayer))))))))
    
(set jm_getY (fn jm_getY [this]
    (label jreturn
        (return jreturn (JR/i32 (- ((get ViewPosition/jproto :jm_getY) this) (JR/className (jstatic_tiledLayer))))))))
    
(set jm_getZ (fn jm_getZ [this]
    (label jreturn
        (return jreturn (JR/i32 (- ((get ViewPosition/jproto :jm_getZ) this) (JR/className (jstatic_tiledLayer))))))))
    
(set jm_setTiledLayer (fn jm_setTiledLayer [_tiledLayer]
        (set jcell_tiledLayer _tiledLayer)))

(set jproto (table/setproto @{:jm_getX jm_getX :jm_getY jm_getY :jm_getZ jm_getZ} ViewPosition/jproto))


