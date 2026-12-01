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
# package org.allbinary.game.media.graphics.geography.map.racetrack

(import ../../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/BasePathFindingInfoFactory :as BasePathFindingInfoFactory)
(defn- RaceTrackRoadsGeographicMapCellHistoryFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory" "jm_getInstance" args))
(defn- PathFinder/jnew_0 [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFinder" "jnew_0" args))
(defn- PathFindingInfo/jnew_3 [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo" "jnew_3" args))
(defn- PathFindingNodeCostInfoFactory/jnew_1 [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactory" "jnew_1" args))
(defn- BasicArrayListS/jnew_1 [& args] (JR/call jfile "../../../../../../../../org/allbinary/util/BasicArrayListS" "jnew_1" args))

#1.4.2
# Java class PathFindingInfoFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jcell_MAX :jnone)
(var jstatic_MAX nil)
(var jsetstatic_MAX nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_initMax nil)
(var jm_getInstancePathFindingInfo nil)
(var jm_init nil)
(var jm_buildPathFindingNodesForCellPosition nil)
(var jm_buildPathFindingNodes nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jstatic_MAX (fn jstatic_MAX []
  (when (= jcell_MAX :jnone) (set jcell_MAX 32768))
  jcell_MAX))
(set jsetstatic_MAX (fn jsetstatic_MAX [value] (set jcell_MAX value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_initMax (fn jm_initMax [_max]
        (set jcell_MAX _max)))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PathFindingInfoFactory" :f_pathFindingInfo nil :f_pathFinder nil} jproto))
    
    
    (JR/superInit this (BasePathFindingInfoFactory/jnew_0))
        (set (this :f_pathFindingInfo) (PathFindingInfo/jnew_3 (PathFindingNodeCostInfoFactory/jnew_1 (jstatic_MAX)) (BasicArrayListS/jnew_1 1) (BasicArrayListS/jnew_1 1)))
        (set (this :f_pathFinder) (PathFinder/jnew_0))
    this))
    
(set jm_getInstancePathFindingInfo (fn jm_getInstancePathFindingInfo [this _geographicMapInterface _mapArray]
    (label jreturn
        (var _pathFindingInfo (PathFindingInfo/jnew_3 (:jm_getPathFindingNodeCostInfoFactoryInterface (this :f_pathFindingInfo)) (BasicArrayListS/jnew_1 1) (BasicArrayListS/jnew_1 1)))
        (:jm_init (RaceTrackRoadsGeographicMapCellHistoryFactory/jm_getInstance))
        (:jm_init this _geographicMapInterface _pathFindingInfo _mapArray)
        (:jm_init (this :f_pathFinder) _geographicMapInterface)
        (:jm_setPathFinder _pathFindingInfo (this :f_pathFinder))
        (return jreturn _pathFindingInfo))))
    
(set jm_init (fn jm_init [this _geographicMapInterface _pathFindingInfo _mapArray]
        ((get BasePathFindingInfoFactory/jproto :jm_init) this _geographicMapInterface _pathFindingInfo _mapArray)
        (:jm_buildPathFindingNodes this _geographicMapInterface _pathFindingInfo _mapArray)))
    
(set jm_buildPathFindingNodesForCellPosition (fn jm_buildPathFindingNodesForCellPosition [this _geographicMapInterface _pathFindingInfo _mapArray _cellPosition]
    nil))
    
(set jm_buildPathFindingNodes (fn jm_buildPathFindingNodes [this _geographicMapInterface _pathFindingInfo _mapArray]
        (var _geographicMapCellPositionFactory (:jm_getGeographicMapCellPositionFactory _geographicMapInterface))
        (var _allBinaryTiledLayer (:jm_getAllBinaryTiledLayer _geographicMapInterface))
        (var _totalColumns (:jm_getColumns _allBinaryTiledLayer))
        (var _totalRows (:jm_getRows _allBinaryTiledLayer))
        (do
            (var _column 0)
            (while (< _column _totalColumns)
                (do
            (do
                (var _row 0)
                (while (< _row _totalRows)
                    (do
                (:jm_buildPathFindingNodesForCellPosition this _geographicMapInterface _pathFindingInfo _mapArray (:jm_getAt _geographicMapCellPositionFactory _column _row)))
                    (do (set _row (JR/i32 (+ _row 1)))))))
                (do (set _column (JR/i32 (+ _column 1))))))))

(set jproto (table/setproto @{:jm_getInstancePathFindingInfo jm_getInstancePathFindingInfo :jm_init jm_init :jm_buildPathFindingNodesForCellPosition jm_buildPathFindingNodesForCellPosition :jm_buildPathFindingNodes jm_buildPathFindingNodes} BasePathFindingInfoFactory/jproto))


