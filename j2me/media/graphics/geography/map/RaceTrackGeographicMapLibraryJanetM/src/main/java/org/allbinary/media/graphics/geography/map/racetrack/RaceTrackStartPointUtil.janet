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
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))

# Java class RaceTrackStartPointUtil
(var jproto nil)
(var jnew_0 nil)
(var jm_get nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RaceTrackStartPointUtil"} jproto))
    this))

    
(set jm_get (fn jm_get [_geographicMapInterface _pathFindingInfo _index]
    (label jreturn
        (var _list (:jm_getStartPathFindingNodeList _pathFindingInfo))
        (var _startPathFindingNode (:jm_get _list _index))
        (var _geographicMapCellPosition (_startPathFindingNode :f_geographicMapCellPosition))
        (var _point (:jm_getPoint _geographicMapCellPosition))
        (return jreturn (:jm_createXY (PointFactory/jm_getInstance) (:jm_getX _point) (JR/i32 (+ (:jm_getY _point) (JR/className (:jm_getAllBinaryTiledLayer _geographicMapInterface)))))))))

(set jproto @{})


