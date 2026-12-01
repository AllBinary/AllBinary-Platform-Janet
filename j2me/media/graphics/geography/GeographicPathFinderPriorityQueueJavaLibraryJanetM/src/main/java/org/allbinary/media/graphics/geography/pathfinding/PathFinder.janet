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
# package org.allbinary.media.graphics.geography.pathfinding

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- MathUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/math/MathUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- ABHashSet/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/ABHashSet" "jnew_0" args))
(defn- ABPriorityQueue/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/ABPriorityQueue" "jnew_0" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(import ./GeographicPathFinderBase :as GeographicPathFinderBase)
(defn- PathFindingNodeCost/jnew_3 [& args] (JR/call jfile "./PathFindingNodeCost" "jnew_3" args))
(defn- PathFindingNodeCost/jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY [& args] (JR/call jfile "./PathFindingNodeCost" "jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY" args))
(defn- PathFindingNodeCostInfo/jnew_2 [& args] (JR/call jfile "./PathFindingNodeCostInfo" "jnew_2" args))

# Java class PathFinder
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_searchTotalPath nil)
(var jm_searchTotalPathN nil)
(var jm_search nil)
(var jm_searchStart nil)
(var jm_searchN nil)
(var jm_findPath nil)
(var jm_findPathStart nil)
(var jm_findPathEnd nil)
(var jm_extractPath nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PathFinder" :f_logUtil nil :f_basicArrayListUtil nil :f_mathUtil nil :f_openPriorityQueue nil :f_closedSet nil :f_geographicMapInterface nil :f_costArray nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_basicArrayListUtil (BasicArrayListUtil/jm_getInstance))
    (put this :f_mathUtil (MathUtil/jm_getInstance))
    (put this :f_openPriorityQueue (ABPriorityQueue/jnew_0))
    (put this :f_closedSet (ABHashSet/jnew_0))
    (put this :f_geographicMapInterface ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
    (put this :f_costArray (PathFindingNodeCost/jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY))
    (JR/superInit this (GeographicPathFinderBase/jnew_0))
    this))

    
(set jm_init (fn jm_init [this _geographicMapInterface]
        (set (this :f_geographicMapInterface) _geographicMapInterface)
        (var _tiledLayer (:jm_getAllBinaryTiledLayer _geographicMapInterface))
        (set (this :f_costArray) (seq [jindex1 :range [0 (:jm_getColumns _tiledLayer)]] (array/new-filled (:jm_getRows _tiledLayer) nil)))
        (var _basicGeographicMapCellPositionFactory (:jm_getGeographicMapCellPositionFactory _geographicMapInterface))
        (var _node nil)
        (var _sizeX (length (this :f_costArray)))
        (var _sizeY (length ((this :f_costArray) 0)))
        (do
            (var _column 0)
            (while (< _column _sizeX)
                (do
            (do
                (var _row 0)
                (while (< _row _sizeY)
                    (do
                (var _geographicMapCellType (:jm_getCellTypeAt _geographicMapInterface (:jm_getAt _basicGeographicMapCellPositionFactory _column _row)))
                (var _raceTrackGeographicMapCellType _geographicMapCellType)
                (set _node (PathFindingNodeCost/jnew_3 ((NullUtil/jm_getInstance) :f_NULL_OBJECT) (:jm_getAt _basicGeographicMapCellPositionFactory _column _row) (PathFindingNodeCostInfo/jnew_2 (:jm_getTravelCost _raceTrackGeographicMapCellType) (JR/i32 (- 1)))))
                (set (((this :f_costArray) _column) _row) _node))
                    (do (set _row (JR/i32 (+ _row 1)))))))
                (do (set _column (JR/i32 (+ _column 1))))))))
    
(set jm_searchTotalPath (fn jm_searchTotalPath [this _startPathFindingNodeList _endPathFindingNodeList _totalPaths]
    (label jreturn
        (try
            (do
            (return jreturn (:jm_search this (:jm_get _startPathFindingNodeList 0) (:jm_get _endPathFindingNodeList 0))))
            ([_e] (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (:jm_put (this :f_logUtil) (_commonStrings :f_EXCEPTION) this "search" _e)
            (return jreturn (:jm_getImmutableInstance (this :f_basicArrayListUtil)))))))))
    
(set jm_searchTotalPathN (fn jm_searchTotalPathN [this _startPathFindingNodeList _endPathFindingNodeList _totalPaths _multipassState]
    (label jreturn
        (if (= (_multipassState :f_step) 0)
            (do
            (set (_multipassState :f_step) (JR/i32 (+ (_multipassState :f_step) 1))))
            (if (= (_multipassState :f_step) 1)
            (do
            (:jm_searchStart this (:jm_get _startPathFindingNodeList 0) (:jm_get _endPathFindingNodeList 0) _multipassState))
            (if (= (_multipassState :f_step) 2)
            (do
            (return jreturn (:jm_searchN this (:jm_get _startPathFindingNodeList 0) (:jm_get _endPathFindingNodeList 0) _multipassState))))))
        (return jreturn (:jm_getImmutableInstance (this :f_basicArrayListUtil))))))
    
(set jm_search (fn jm_search [this _startPathFindingNode _endPathFindingNode]
    (label jreturn
        (var _list (:jm_findPath this (_startPathFindingNode :f_geographicMapCellPosition) (_endPathFindingNode :f_geographicMapCellPosition)))
        (var _pathList (BasicArrayListD/jnew_0))
        (:jm_add _pathList _list)
        (return jreturn _pathList))))
    
(set jm_searchStart (fn jm_searchStart [this _startPathFindingNode _endPathFindingNode _multipassState]
        (:jm_findPathStart this (_startPathFindingNode :f_geographicMapCellPosition) (_endPathFindingNode :f_geographicMapCellPosition) _multipassState)))
    
(set jm_searchN (fn jm_searchN [this _startPathFindingNode _endPathFindingNode _multipassState]
    (label jreturn
        (var _list (:jm_findPathEnd this (_startPathFindingNode :f_geographicMapCellPosition) (_endPathFindingNode :f_geographicMapCellPosition) _multipassState))
        (if (nil? _list)
            (do
            (return jreturn (:jm_getImmutableInstance (this :f_basicArrayListUtil)))))
        (var _pathList (BasicArrayListD/jnew_0))
        (:jm_add _pathList _list)
        (set (_multipassState :f_iteration) 0)
        (set (_multipassState :f_step) 0)
        (return jreturn _pathList))))
    
(set jm_findPath (fn jm_findPath [this _start _target]
    (label jreturn
        (:jm_clear (this :f_openPriorityQueue))
        (:jm_clear (this :f_closedSet))
        (var _discoveryCalculation 0)
        (var _node nil)
        (var _targetColumn (:jm_getColumn _target))
        (var _targetRow (:jm_getRow _target))
        (var _sizeX (length (this :f_costArray)))
        (var _sizeY (length ((this :f_costArray) 0)))
        (do
            (var _column 0)
            (while (< _column _sizeX)
                (do
            (do
                (var _row 0)
                (while (< _row _sizeY)
                    (do
                (set _discoveryCalculation (+ (:jm_abs (this :f_mathUtil) (JR/i32 (- _column _targetColumn))) (:jm_abs (this :f_mathUtil) (JR/i32 (- _row _targetRow)))))
                (set _node (((this :f_costArray) _column) _row))
                (set ((_node :f_pathFindingNodeCostInfoP) :f_totalCostP) 0)
                (set ((_node :f_pathFindingNodeCostInfoP) :f_costToEndP) _discoveryCalculation))
                    (do (set _row (JR/i32 (+ _row 1)))))))
                (do (set _column (JR/i32 (+ _column 1))))))
        (var _startNode (((this :f_costArray) (:jm_getColumn _start)) (:jm_getRow _start)))
        (:jm_add (this :f_openPriorityQueue) _startNode)
        (var _geographicMapInterface (this :f_geographicMapInterface))
        (var _basicGeographicMapCellPositionFactory (:jm_getGeographicMapCellPositionFactory _geographicMapInterface))
        (var _allBinaryTiledLayer (:jm_getAllBinaryTiledLayer _geographicMapInterface))
        (var _targetNode (((this :f_costArray) (:jm_getColumn _target)) (:jm_getRow _target)))
        (var _current nil)
        (do
            (var jfirst true)
            (while (or jfirst (not (:jm_isEmpty (this :f_openPriorityQueue))))
                (set jfirst false)
                (do
            (set _current (:jm_poll (this :f_openPriorityQueue)))
            (:jm_add (this :f_closedSet) _current)
            (if (:jm_equals _current _targetNode)
                (do
                (return jreturn (:jm_extractPath this _start _current))))
            (var _neighbor nil)
            (var _neighborInfo nil)
            (var _calculatedCost 0)
            (do
                (var _column (JR/i32 (- (JR/className (_current :f_geographicMapCellPosition)) 1)))
                (while (< _column (JR/i32 (+ (JR/className (_current :f_geographicMapCellPosition)) 2)))
                    (do
                (do
                    (var _row (JR/i32 (- (JR/className (_current :f_geographicMapCellPosition)) 1)))
                    (while (< _row (JR/i32 (+ (JR/className (_current :f_geographicMapCellPosition)) 2)))
                        (label jcontinue
                    (if (and (and (and (and (> _column 0) (> _row 0)) (< _column (:jm_getColumns _allBinaryTiledLayer))) (< _row (:jm_getRows _allBinaryTiledLayer))) (:jm_isOnMap _geographicMapInterface (:jm_getAt _basicGeographicMapCellPositionFactory _column _row)))
                        (do
                        (set _neighbor (((this :f_costArray) _column) _row))
                        (if (:jm_contains (this :f_closedSet) _neighbor)
                            (do
                            (return jcontinue)))
                        (set _neighborInfo (_neighbor :f_pathFindingNodeCostInfoP))
                        (set _calculatedCost (JR/i32 (+ (JR/i32 (+ (_neighborInfo :f_costToEndP) (_neighborInfo :f_costFromStartP))) ((_current :f_pathFindingNodeCostInfoP) :f_totalCostP))))
                        (if (or (< _calculatedCost (_neighborInfo :f_totalCostP)) (not (:jm_contains (this :f_openPriorityQueue) _neighbor)))
                            (do
                            (set (_neighborInfo :f_totalCostP) _calculatedCost)
                            (set (_neighbor :f_parent) _current)
                            (if (not (:jm_contains (this :f_openPriorityQueue) _neighbor))
                                (do
                                (if (:jm_isOfFourDirections _geographicMapInterface (_current :f_geographicMapCellPosition) (_neighbor :f_geographicMapCellPosition))
                                    (do
                                    (:jm_add (this :f_openPriorityQueue) _neighbor))))))))))
                        (do (set _row (JR/i32 (+ _row 1)))))))
                    (do (set _column (JR/i32 (+ _column 1)))))))))
        (error (JR/newException "RuntimeException")))))
    
(set jm_findPathStart (fn jm_findPathStart [this _start _target _multipassState]
        (:jm_clear (this :f_openPriorityQueue))
        (:jm_clear (this :f_closedSet))
        (var _discoveryCalculation 0)
        (var _node nil)
        (var _targetColumn (:jm_getColumn _target))
        (var _targetRow (:jm_getRow _target))
        (var _sizeX (length (this :f_costArray)))
        (var _sizeY (length ((this :f_costArray) 0)))
        (do
            (var _column 0)
            (while (< _column _sizeX)
                (do
            (do
                (var _row 0)
                (while (< _row _sizeY)
                    (do
                (set _discoveryCalculation (+ (:jm_abs (this :f_mathUtil) (JR/i32 (- _column _targetColumn))) (:jm_abs (this :f_mathUtil) (JR/i32 (- _row _targetRow)))))
                (set _node (((this :f_costArray) _column) _row))
                (set ((_node :f_pathFindingNodeCostInfoP) :f_totalCostP) 0)
                (set ((_node :f_pathFindingNodeCostInfoP) :f_costToEndP) _discoveryCalculation))
                    (do (set _row (JR/i32 (+ _row 1)))))))
                (do (set _column (JR/i32 (+ _column 1))))))
        (var _startNode (((this :f_costArray) (:jm_getColumn _start)) (:jm_getRow _start)))
        (:jm_add (this :f_openPriorityQueue) _startNode)
        (set (_multipassState :f_step) (JR/i32 (+ (_multipassState :f_step) 1)))))
    
(set jm_findPathEnd (fn jm_findPathEnd [this _start _target _multipassState]
    (label jreturn
        (var _geographicMapInterface (this :f_geographicMapInterface))
        (var _basicGeographicMapCellPositionFactory (:jm_getGeographicMapCellPositionFactory _geographicMapInterface))
        (var _allBinaryTiledLayer (:jm_getAllBinaryTiledLayer _geographicMapInterface))
        (var _targetNode (((this :f_costArray) (:jm_getColumn _target)) (:jm_getRow _target)))
        (var _current nil)
        (var _total 0)
        (do
            (var jfirst true)
            (while (or jfirst (not (:jm_isEmpty (this :f_openPriorityQueue))))
                (set jfirst false)
                (do
            (set _current (:jm_poll (this :f_openPriorityQueue)))
            (:jm_add (this :f_closedSet) _current)
            (if (:jm_equals _current _targetNode)
                (do
                (return jreturn (:jm_extractPath this _start _current))))
            (var _neighbor nil)
            (var _neighborInfo nil)
            (var _calculatedCost 0)
            (do
                (var _column (JR/i32 (- (JR/className (_current :f_geographicMapCellPosition)) 1)))
                (while (< _column (JR/i32 (+ (JR/className (_current :f_geographicMapCellPosition)) 2)))
                    (do
                (do
                    (var _row (JR/i32 (- (JR/className (_current :f_geographicMapCellPosition)) 1)))
                    (while (< _row (JR/i32 (+ (JR/className (_current :f_geographicMapCellPosition)) 2)))
                        (label jcontinue
                    (if (and (and (and (and (> _column 0) (> _row 0)) (< _column (:jm_getColumns _allBinaryTiledLayer))) (< _row (:jm_getRows _allBinaryTiledLayer))) (:jm_isOnMap _geographicMapInterface (:jm_getAt _basicGeographicMapCellPositionFactory _column _row)))
                        (do
                        (set _neighbor (((this :f_costArray) _column) _row))
                        (if (:jm_contains (this :f_closedSet) _neighbor)
                            (do
                            (return jcontinue)))
                        (set _neighborInfo (_neighbor :f_pathFindingNodeCostInfoP))
                        (set _calculatedCost (JR/i32 (+ (JR/i32 (+ (_neighborInfo :f_costToEndP) (_neighborInfo :f_costFromStartP))) ((_current :f_pathFindingNodeCostInfoP) :f_totalCostP))))
                        (if (or (< _calculatedCost (_neighborInfo :f_totalCostP)) (not (:jm_contains (this :f_openPriorityQueue) _neighbor)))
                            (do
                            (set (_neighborInfo :f_totalCostP) _calculatedCost)
                            (set (_neighbor :f_parent) _current)
                            (if (not (:jm_contains (this :f_openPriorityQueue) _neighbor))
                                (do
                                (if (:jm_isOfFourDirections _geographicMapInterface (_current :f_geographicMapCellPosition) (_neighbor :f_geographicMapCellPosition))
                                    (do
                                    (:jm_add (this :f_openPriorityQueue) _neighbor))))))))))
                        (do (set _row (JR/i32 (+ _row 1)))))))
                    (do (set _column (JR/i32 (+ _column 1))))))
            (set _total (JR/i32 (+ _total 1)))
            (if (> _total 10)
                (do
                (return jreturn (:jm_getImmutableInstance (this :f_basicArrayListUtil))))))))
        (error (JR/newException "RuntimeException")))))
    
(set jm_extractPath (fn jm_extractPath [this _start _current]
    (var _current _current)
    (label jreturn
        (var _path (BasicArrayListD/jnew_0))
        (do
            (while (not= (_current :f_parent) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
                (do
            (:jm_add _path (_current :f_geographicMapCellPosition))
            (set _current (_current :f_parent)))))
        (:jm_add _path _start)
        (:jm_reverse (this :f_basicArrayListUtil) _path)
        (return jreturn _path))))

(set jproto (table/setproto @{:jm_init jm_init :jm_searchTotalPath jm_searchTotalPath :jm_searchTotalPathN jm_searchTotalPathN :jm_search jm_search :jm_searchStart jm_searchStart :jm_searchN jm_searchN :jm_findPath jm_findPath :jm_findPathStart jm_findPathStart :jm_findPathEnd jm_findPathEnd :jm_extractPath jm_extractPath} GeographicPathFinderBase/jproto))


