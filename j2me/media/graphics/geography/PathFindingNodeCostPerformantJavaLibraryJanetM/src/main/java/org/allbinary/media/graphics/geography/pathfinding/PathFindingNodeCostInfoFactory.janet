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
# package org.allbinary.media.graphics.geography.pathfinding

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./PathFindingNodeCostInfoFactoryBase :as PathFindingNodeCostInfoFactoryBase)

# Java class PathFindingNodeCostInfoFactory
(var jproto nil)
(var jnew_1 nil)
(var jm_create nil)
(var jm_getTotalCost nil)

    
(set jnew_1 (fn jnew_1 [_max]
    (var this (table/setproto @{:jclass "PathFindingNodeCostInfoFactory"} jproto))
    (JR/superInit this (PathFindingNodeCostInfoFactoryBase/jnew_0))
    this))
    
(set jm_create (fn jm_create [this _geographicMapInterface _goingToGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd]
    nil))
    
(set jm_getTotalCost (fn jm_getTotalCost [this _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition]
    (label jreturn
        (var _geographicMapCellType (:jm_getCellTypeAt _geographicMapInterface _comingFromGeographicMapCellPosition))
        (var _geographicMapCellType2 (:jm_getCellTypeAt _geographicMapInterface _geographicMapCellPosition))
        (var _raceTrackGeographicMapCellType _geographicMapCellType)
        (var _raceTrackGeographicMapCellType2 _geographicMapCellType2)
        (return jreturn (+ (:jm_getTravelCost _raceTrackGeographicMapCellType) (:jm_getTravelCost _raceTrackGeographicMapCellType2))))))

(set jproto (table/setproto @{:jm_create jm_create :jm_getTotalCost jm_getTotalCost} PathFindingNodeCostInfoFactoryBase/jproto))


