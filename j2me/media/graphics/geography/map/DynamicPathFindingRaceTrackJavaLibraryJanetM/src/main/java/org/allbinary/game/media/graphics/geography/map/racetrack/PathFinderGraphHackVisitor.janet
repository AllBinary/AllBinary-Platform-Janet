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
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BasicGeographicMapUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil" "jm_getInstance" args))
(import ./BasePathFinderGraphVisitor :as BasePathFinderGraphVisitor)

# Java class PathFinderGraphHackVisitor
(var jproto nil)
(var jnew_4 nil)
(var jm_visit nil)
(var jm_fixStart nil)
(var jm_fixEnd nil)
(var jm_fixOverPassEdges nil)
(var jm_fixPath nil)
(var jm_removeOverPassEdges nil)
(var jm_isValid nil)

    
(set jnew_4 (fn jnew_4 [_geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight]
    (var this (table/setproto @{:jclass "PathFinderGraphHackVisitor" :f_logUtil nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
        (JR/superInit this (BasePathFinderGraphVisitor/jnew_4 _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight))
    this))
    
(set jm_visit (fn jm_visit [this _graph _startPathFindingNodeList _endPathFindingNodeList]
        (:jm_fixStart this _graph _startPathFindingNodeList)
        (:jm_fixEnd this _graph _endPathFindingNodeList)
        (:jm_fixOverPassEdges this _graph)))
    
(set jm_fixStart (fn jm_fixStart [this _graph _startPathFindingNodeList]
        (var _geographicMapCellPositionFactory (JR/className (this :f_geographicMapInterface)))
        (var _tiledLayer (JR/className (this :f_geographicMapInterface)))
        (do
            (var _index (JR/i32 (- (:jm_size _startPathFindingNodeList) 1)))
            (while (>= _index 0)
                (do
            (var _startPathFindingNode (:jm_get _startPathFindingNodeList _index))
            (var _geographicMapCellPosition (_startPathFindingNode :f_geographicMapCellPosition))
            (var _column (:jm_getColumn _geographicMapCellPosition))
            (var _row (:jm_getRow _geographicMapCellPosition))
            (var _nextRow (JR/i32 (+ _row 1)))
            (if (:jm_isOnTileLayer _tiledLayer _column _nextRow)
                (do
                (var _geographicMapCellPositionNeighbor (:jm_getAt _geographicMapCellPositionFactory _column _nextRow))
                (:jm_removeEdge _graph _geographicMapCellPosition _geographicMapCellPositionNeighbor))))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_fixEnd (fn jm_fixEnd [this _graph _endPathFindingNodeList]
        (var _geographicMapCellPositionFactory (JR/className (this :f_geographicMapInterface)))
        (var _tiledLayer (JR/className (this :f_geographicMapInterface)))
        (do
            (var _index (JR/i32 (- (:jm_size _endPathFindingNodeList) 1)))
            (while (>= _index 0)
                (do
            (var _endPathFindingNode (:jm_get _endPathFindingNodeList _index))
            (var _geographicMapCellPosition (_endPathFindingNode :f_geographicMapCellPosition))
            (:jm_addVertex _graph _geographicMapCellPosition)
            (var _column (:jm_getColumn _geographicMapCellPosition))
            (var _row (:jm_getRow _geographicMapCellPosition))
            (var _nextRow (JR/i32 (+ _row 1)))
            (if (:jm_isOnTileLayer _tiledLayer _column _nextRow)
                (do
                (var _geographicMapCellPositionNeighbor (:jm_getAt _geographicMapCellPositionFactory _column _nextRow))
                (:jm_addEdge _graph _geographicMapCellPosition _geographicMapCellPositionNeighbor))))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_fixOverPassEdges (fn jm_fixOverPassEdges [this _graph]
        (var _geographicMapCellPositionFactory (JR/className (this :f_geographicMapInterface)))
        (var _raceTrackGeographicMap (this :f_geographicMapInterface))
        (var _CellPositionArray (JR/className (:jm_getRaceTrackData _raceTrackGeographicMap)))
        (do
            (var _index (JR/i32 (- (length _CellPositionArray) 1)))
            (while (>= _index 0)
                (do
            (var _overPassGeographicMapCellPosition (_CellPositionArray _index))
            (:jm_putF (this :f_logUtil) (string (string (string "Fixing Over Pass: " (JR/str (:jm_getColumn _overPassGeographicMapCellPosition))) ", ") (JR/str (:jm_getRow _overPassGeographicMapCellPosition))) this "fixOverPassEdges")
            (var _underPassGeographicMapCellPosition (:jm_getAt _geographicMapCellPositionFactory (:jm_getColumn _overPassGeographicMapCellPosition) (:jm_getRow _overPassGeographicMapCellPosition)))
            (var _rightUnderPassGeographicMapCellPosition (:jm_getAt _geographicMapCellPositionFactory (JR/i32 (+ (:jm_getColumn _overPassGeographicMapCellPosition) 1)) (:jm_getRow _overPassGeographicMapCellPosition)))
            (var _leftUnderPassGeographicMapCellPosition (:jm_getAt _geographicMapCellPositionFactory (JR/i32 (- (:jm_getColumn _overPassGeographicMapCellPosition) 1)) (:jm_getRow _overPassGeographicMapCellPosition)))
            (:jm_removeEdge _graph _underPassGeographicMapCellPosition _rightUnderPassGeographicMapCellPosition)
            (:jm_removeEdge _graph _underPassGeographicMapCellPosition _leftUnderPassGeographicMapCellPosition)
            (:jm_addVertex _graph _overPassGeographicMapCellPosition)
            (:jm_addEdge _graph _overPassGeographicMapCellPosition _rightUnderPassGeographicMapCellPosition)
            (:jm_addEdge _graph _overPassGeographicMapCellPosition _leftUnderPassGeographicMapCellPosition))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_fixPath (fn jm_fixPath [this _startPathFindingNodeList _endPathFindingNodeList _pathList]
        (do
            (var _index (JR/i32 (- (:jm_size _startPathFindingNodeList) 1)))
            (while (>= _index 0)
                (do
            (var _endPathFindingNode (:jm_get _endPathFindingNodeList _index))
            (var _startPathFindingNode (:jm_get _startPathFindingNodeList _index))
            (if (:jm_isSameCellPosition (BasicGeographicMapUtil/jm_getInstance) (_startPathFindingNode :f_geographicMapCellPosition) (_endPathFindingNode :f_geographicMapCellPosition))
                (do
                (if (:jm_remove _pathList (_endPathFindingNode :f_geographicMapCellPosition))
                    (do
                    (:jm_remove _pathList (_startPathFindingNode :f_geographicMapCellPosition))
                    (:jm_addAt _pathList 0 (_startPathFindingNode :f_geographicMapCellPosition)))))))
                (do (set _index (JR/i32 (- _index 1))))))
        (:jm_removeOverPassEdges this _pathList)))
    
(set jm_removeOverPassEdges (fn jm_removeOverPassEdges [this _pathList]
        (var _geographicMapCellPositionFactory (JR/className (this :f_geographicMapInterface)))
        (var _raceTrackGeographicMap (this :f_geographicMapInterface))
        (var _CellPositionArray (JR/className (:jm_getRaceTrackData _raceTrackGeographicMap)))
        (do
            (var _index (JR/i32 (- (length _CellPositionArray) 1)))
            (while (>= _index 0)
                (do
            (var _overPassGeographicMapCellPosition (_CellPositionArray _index))
            (var _underPassGeographicMapCellPosition (:jm_getAt _geographicMapCellPositionFactory (:jm_getColumn _overPassGeographicMapCellPosition) (:jm_getRow _overPassGeographicMapCellPosition)))
            (var _indexOf (:jm_indexOf _pathList _overPassGeographicMapCellPosition))
            (if (not= _indexOf (JR/i32 (- 1)))
                (do
                (:jm_set _pathList _indexOf _underPassGeographicMapCellPosition))))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_isValid (fn jm_isValid [this _graphPath]
    (label jreturn
        (if (and (and (> (JR/className (:jm_getEdgeList _graphPath)) (this :f_edgeMinimum)) (< (:jm_getWeight _graphPath) (this :f_maxPathWeight))) (> (:jm_getWeight _graphPath) (this :f_minPathWeight)))
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))

(set jproto (table/setproto @{:jm_visit jm_visit :jm_fixStart jm_fixStart :jm_fixEnd jm_fixEnd :jm_fixOverPassEdges jm_fixOverPassEdges :jm_fixPath jm_fixPath :jm_removeOverPassEdges jm_removeOverPassEdges :jm_isValid jm_isValid} BasePathFinderGraphVisitor/jproto))


