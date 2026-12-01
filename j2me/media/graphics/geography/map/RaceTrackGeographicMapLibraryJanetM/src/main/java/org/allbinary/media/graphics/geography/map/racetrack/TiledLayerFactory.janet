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
# package org.allbinary.media.graphics.geography.map.racetrack

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- TiledLayer/jnew_5 [& args] (JR/call jfile "../../../../../../../javax/microedition/lcdui/game/TiledLayer" "jnew_5" args))

# Java class TiledLayerFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getMiniInstance nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "TiledLayerFactory"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance [this _raceTrackData]
    (label jreturn
        (var _mapArray (:jm_getMapArray _raceTrackData))
        (return jreturn (TiledLayer/jnew_5 (length (_mapArray 0)) (length _mapArray) (:jm_getTileSetImage _raceTrackData) (:jm_getCellWidth _raceTrackData) (:jm_getCellHeight _raceTrackData))))))
    
(set jm_getMiniInstance (fn jm_getMiniInstance [this _raceTrackData]
    (label jreturn
        (var _mapArray (:jm_getMapArray _raceTrackData))
        (return jreturn (TiledLayer/jnew_5 (length (_mapArray 0)) (length _mapArray) (:jm_getMiniTileSetImage _raceTrackData) (:jm_getMiniCellWidth _raceTrackData) (:jm_getMiniCellHeight _raceTrackData))))))

(set jproto @{:jm_getInstance jm_getInstance :jm_getMiniInstance jm_getMiniInstance})


