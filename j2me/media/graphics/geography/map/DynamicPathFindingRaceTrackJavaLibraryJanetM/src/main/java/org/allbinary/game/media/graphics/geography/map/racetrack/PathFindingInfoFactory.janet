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
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(defn- BasicGeographicMapUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil" "jm_getInstance" args))
(defn- GeographicMapCellTypeFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory" "jm_getInstance" args))
(import ../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/BasePathFindingInfoFactory :as BasePathFindingInfoFactory)
(defn- RaceTrackRoadsGeographicMapCellHistoryFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory" "jm_getInstance" args))
(defn- BasicGeographicMapGraph/jnew_1 [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/BasicGeographicMapGraph" "jnew_1" args))
(defn- BasicGeographicMapPathFinder/jnew_1 [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/BasicGeographicMapPathFinder" "jnew_1" args))
(defn- PathFindingInfo/jnew_3 [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo" "jnew_3" args))
(defn- PathFindingNodeCostInfoFactory/jnew_1 [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactory" "jnew_1" args))
(defn- BasicArrayListS/jnew_1 [& args] (JR/call jfile "../../../../../../../../org/allbinary/util/BasicArrayListS" "jnew_1" args))
(import ../../../../../../../../java/lang/Integer :as Integer)
(defn- SimplePathFinderGraphVisitorFactory/jnew_3 [& args] (JR/call jfile "./SimplePathFinderGraphVisitorFactory" "jnew_3" args))

# Java class PathFindingInfoFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_2 nil)
(var jm_getInstance nil)
(var jm_initMax nil)
(var jm_getInstancePathFindingInfo nil)
(var jm_init nil)
(var jm_buildPathFindingNodesForCellPosition nil)
(var jm_buildPathFindingNodes nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance nil))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_initMax (fn jm_initMax [_max]
        (set jcell_instance (jnew_2 (SimplePathFinderGraphVisitorFactory/jnew_3 1 1 (Integer/jstatic_MAX_VALUE)) _max))))
    
(set jnew_2 (fn jnew_2 [_pathFinderGraphVisitorFactoryInterface _max]
    (var this (table/setproto @{:jclass "PathFindingInfoFactory" :f_MAX_DIRECTIONS 0 :f_pathFindingInfo nil :f_basicGeographicMapGraph nil :f_basicGeographicMapPathFinder nil :f_pathFinderGraphVisitorFactoryInterface nil} jproto))
    (put this :f_MAX_DIRECTIONS 4)
    
    
    
    
    (JR/superInit this (BasePathFindingInfoFactory/jnew_0))
        (var _commonStrings (CommonStrings/jm_getInstance))
        (PreLogUtil/jm_put "Using Dynamic Path Finding" this (_commonStrings :f_GET_INSTANCE))
        (set (this :f_basicGeographicMapPathFinder) (BasicGeographicMapPathFinder/jnew_1 _max))
        (set (this :f_pathFindingInfo) (PathFindingInfo/jnew_3 (PathFindingNodeCostInfoFactory/jnew_1 _max) (BasicArrayListS/jnew_1 1) (BasicArrayListS/jnew_1 1)))
        (set (this :f_basicGeographicMapGraph) (BasicGeographicMapGraph/jnew_1 (:jm_getPathFindingNodeCostInfoFactoryInterface (this :f_pathFindingInfo))))
        (set (this :f_pathFinderGraphVisitorFactoryInterface) _pathFinderGraphVisitorFactoryInterface)
    this))
    
(set jm_getInstancePathFindingInfo (fn jm_getInstancePathFindingInfo [this _geographicMapInterface _mapArray]
    (label jreturn
        (var _pathFindingInfo (PathFindingInfo/jnew_3 (:jm_getPathFindingNodeCostInfoFactoryInterface (this :f_pathFindingInfo)) (BasicArrayListS/jnew_1 1) (BasicArrayListS/jnew_1 1)))
        (:jm_init (RaceTrackRoadsGeographicMapCellHistoryFactory/jm_getInstance))
        (:jm_init this _geographicMapInterface _pathFindingInfo _mapArray)
        (:jm_init (this :f_basicGeographicMapPathFinder) _geographicMapInterface (this :f_basicGeographicMapGraph) (:jm_getInstance (this :f_pathFinderGraphVisitorFactoryInterface) _geographicMapInterface))
        (:jm_setPathFinder _pathFindingInfo (this :f_basicGeographicMapPathFinder))
        (return jreturn _pathFindingInfo))))
    
(set jm_init (fn jm_init [this _geographicMapInterface _pathFindingInfo _mapArray]
        ((get BasePathFindingInfoFactory/jproto :jm_init) this _geographicMapInterface _pathFindingInfo _mapArray)
        (:jm_buildPathFindingNodes this _geographicMapInterface _pathFindingInfo _mapArray)))
    
(set jm_buildPathFindingNodesForCellPosition (fn jm_buildPathFindingNodesForCellPosition [this _geographicMapInterface _pathFindingInfo _mapArray _cellPosition]
        (var _geographicMapCellPositionFactory (:jm_getGeographicMapCellPositionFactory _geographicMapInterface))
        (var _cellTypeId ((_mapArray (:jm_getRow _cellPosition)) (:jm_getColumn _cellPosition)))
        (var _geographicMapCellType (:jm_get (GeographicMapCellTypeFactory/jm_getInstance) (:jm_getCellTypeFromMapCellTypeInt _geographicMapInterface _cellTypeId)))
        (var _raceTrackGeographicMapCellType _geographicMapCellType)
        (var _allBinaryTiledLayer (:jm_getAllBinaryTiledLayer _geographicMapInterface))
        (var _pathFindingNodeCostInfoFactoryInterface (:jm_getPathFindingNodeCostInfoFactoryInterface _pathFindingInfo))
        (var _basicGeographicMapUtil (BasicGeographicMapUtil/jm_getInstance))
        (var _row 0)
        (var _column 0)
        (var _goingToGeographicMapCellPosition nil)
        (var _costFromStart 0)
        (var _costToEnd 0)
        (do
            (var _index 0)
            (while (< _index (this :f_MAX_DIRECTIONS))
                (do
            (set _row (:jm_getBorderingRow _basicGeographicMapUtil _index _cellPosition))
            (set _column (:jm_getBorderingColumn _basicGeographicMapUtil _index _cellPosition))
            (if (and (and (and (< _row (:jm_getRows _allBinaryTiledLayer)) (< _column (:jm_getColumns _allBinaryTiledLayer))) (>= _row 0)) (>= _column 0))
                (do
                (set _goingToGeographicMapCellPosition (:jm_getAt _geographicMapCellPositionFactory _column _row))
                (set _costFromStart (:jm_getTravelCost _raceTrackGeographicMapCellType))
                (set _costToEnd _costFromStart)
                (:jm_create _pathFindingNodeCostInfoFactoryInterface _geographicMapInterface _goingToGeographicMapCellPosition _cellPosition _costFromStart _costToEnd))))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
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


