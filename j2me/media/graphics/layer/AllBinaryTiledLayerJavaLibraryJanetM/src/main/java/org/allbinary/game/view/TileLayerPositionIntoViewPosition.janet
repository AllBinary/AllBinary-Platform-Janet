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
(defn- NullLayer/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/layer/NullLayer" "jm_getInstance" args))
(import ../../../../org/allbinary/view/ViewPosition :as ViewPosition)

# Java class TileLayerPositionIntoViewPosition
(var jproto nil)
(var jnew_0 nil)
(var jm_getX nil)
(var jm_getY nil)
(var jm_getZ nil)
(var jm_setTiledLayer nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "TileLayerPositionIntoViewPosition" :f_tiledLayer nil} jproto))
    (put this :f_tiledLayer (NullLayer/jm_getInstance))
        (JR/superInit this (ViewPosition/jnew_3 0 0 0))
    this))
    
(set jm_getX (fn jm_getX [this]
    (label jreturn
        (return jreturn (JR/i32 (- ((get ViewPosition/jproto :jm_getX) this) (:jm_getXP (this :f_tiledLayer))))))))
    
(set jm_getY (fn jm_getY [this]
    (label jreturn
        (return jreturn (JR/i32 (- ((get ViewPosition/jproto :jm_getY) this) (:jm_getYP (this :f_tiledLayer))))))))
    
(set jm_getZ (fn jm_getZ [this]
    (label jreturn
        (return jreturn (JR/i32 (- ((get ViewPosition/jproto :jm_getZ) this) (:jm_getZP (this :f_tiledLayer))))))))
    
(set jm_setTiledLayer (fn jm_setTiledLayer [this _tiledLayer]
        (set (this :f_tiledLayer) _tiledLayer)))

(set jproto (table/setproto @{:jm_getX jm_getX :jm_getY jm_getY :jm_getZ jm_getZ :jm_setTiledLayer jm_setTiledLayer} ViewPosition/jproto))


