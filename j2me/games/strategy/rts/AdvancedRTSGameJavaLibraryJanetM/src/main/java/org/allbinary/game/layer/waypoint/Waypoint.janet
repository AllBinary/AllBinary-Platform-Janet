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
# package org.allbinary.game.layer.waypoint

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- PathFindingInfoFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/media/graphics/geography/map/racetrack/PathFindingInfoFactory" "jm_getInstance" args))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- EventStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/util/event/EventStrings" "jm_getInstance" args))
(defn- BasicGeographicMapExtractedPathsCacheFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/pathfinding/BasicGeographicMapExtractedPathsCacheFactory" "jm_getInstance" args))
(defn- PathGenerator/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/pathfinding/PathGenerator" "jm_getInstance" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(import ./WaypointBase :as WaypointBase)

# Java class Waypoint
(var jproto nil)
(var jnew_2 nil)
(var jm_setAllBinaryGameLayerManager nil)
(var jm_releaseCachedPaths nil)
(var jm_getPathsListFromCacheOnly nil)
(var jm_getPathsListRunnable nil)
(var jm_getEndGeographicMapCellPosition nil)
(var jm_createPaths nil)
(var jm_onEvent nil)
(var jm_onBuildingEvent nil)
(var jm_clearPaths nil)
(var jm_reset nil)
(var jm_visit nil)

    
(set jnew_2 (fn jnew_2 [_ownerLayer _sound]
    (var this (table/setproto @{:jclass "Waypoint" :f_logUtil nil :f_basicArrayListUtil nil :f_ownerLayer nil :f_endList nil :f_paths nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_basicArrayListUtil (BasicArrayListUtil/jm_getInstance))
    
    (put this :f_endList (:jm_getImmutableInstance (this :f_basicArrayListUtil)))
    (put this :f_paths ((this :f_basicArrayListUtil) :f_NULL_ARRAY_OF_ARRAY))
        (JR/superInit this (WaypointBase/jnew_1 _sound))
        (set (this :f_ownerLayer) _ownerLayer)
    this))
    
(set jm_setAllBinaryGameLayerManager (fn jm_setAllBinaryGameLayerManager [this _allBinaryGameLayerManager]
        ((get WaypointBase/jproto :jm_setAllBinaryGameLayerManager) this _allBinaryGameLayerManager)
        (var _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (var _tiledLayer (:jm_getAllBinaryTiledLayer _geographicMapInterface))
        (if (not= (this :f_paths) ((this :f_basicArrayListUtil) :f_NULL_ARRAY_OF_ARRAY))
            (do
            (error (JR/newException "RuntimeException"))))
        (set (this :f_endList) (:jm_getEndGeographicMapCellPositionList (this :f_ownerLayer)))
        (set (this :f_paths) (seq [jindex1 :range [0 (:jm_getColumns _tiledLayer)]] (array/new-filled (:jm_getRows _tiledLayer) nil)))
        (:jm_clearPaths this)))
    
(set jm_releaseCachedPaths (fn jm_releaseCachedPaths [this]
        (do
            (var _columnIndex (length (this :f_paths)))
            (while (>= (set _columnIndex (JR/i32 (- _columnIndex 1))) 0)
                (do
            (do
                (var _rowIndex (length (this :f_paths)))
                (while (>= (set _rowIndex (JR/i32 (- _rowIndex 1))) 0)
                    (do
                (var _pathsList (((this :f_paths) _columnIndex) _rowIndex))
                (if (not= _pathsList (:jm_getImmutableInstance (this :f_basicArrayListUtil)))
                    (do
                    (:jm_release (BasicGeographicMapExtractedPathsCacheFactory/jm_getInstance) _pathsList)))))))))))
    
(set jm_getPathsListFromCacheOnly (fn jm_getPathsListFromCacheOnly [this _geographicMapCellPosition]
    (label jreturn
        (return jreturn (((this :f_paths) (:jm_getColumn _geographicMapCellPosition)) (:jm_getRow _geographicMapCellPosition))))))
    
(set jm_getPathsListRunnable (fn jm_getPathsListRunnable [this _geographicMapCellPosition]
    (label jreturn
        (var _pathsList (((this :f_paths) (:jm_getColumn _geographicMapCellPosition)) (:jm_getRow _geographicMapCellPosition)))
        (if (= _pathsList (:jm_getImmutableInstance (this :f_basicArrayListUtil)))
            (do
            (set _pathsList (:jm_createPaths this _geographicMapCellPosition))
            (set (((this :f_paths) (:jm_getColumn _geographicMapCellPosition)) (:jm_getRow _geographicMapCellPosition)) _pathsList)))
        (return jreturn _pathsList))))
    
(set jm_getEndGeographicMapCellPosition (fn jm_getEndGeographicMapCellPosition [this _startGeographicMapCellPosition]
    (label jreturn
        (var _endGeographicMapCellPosition (:jm_getRandom (this :f_basicArrayListUtil) (this :f_endList)))
        (if (= _startGeographicMapCellPosition _endGeographicMapCellPosition)
            (do
            (do
                (var _index (JR/i32 (- (:jm_size (this :f_endList)) 1)))
                (var jbreak false)
                (while (and (not jbreak) (>= _index 0))
                    (label jcontinue
                (set _endGeographicMapCellPosition (:jm_get (this :f_endList) _index))
                (if (not= _startGeographicMapCellPosition _endGeographicMapCellPosition)
                    (do
                    (do (set jbreak true) (return jcontinue)))))
                    (unless jbreak (set _index (JR/i32 (- _index 1))))))))
        (return jreturn _endGeographicMapCellPosition))))
    
(set jm_createPaths (fn jm_createPaths [this _startGeographicMapCellPosition]
    (label jreturn
        (if (= (:jm_size (this :f_endList)) 0)
            (do
            (return jreturn (:jm_getImmutableInstance (this :f_basicArrayListUtil)))))
        (var _endGeographicMapCellPosition (:jm_getEndGeographicMapCellPosition this _startGeographicMapCellPosition))
        (if (nil? _endGeographicMapCellPosition)
            (do
            (return jreturn (:jm_getImmutableInstance (this :f_basicArrayListUtil)))))
        (if (= _startGeographicMapCellPosition _endGeographicMapCellPosition)
            (do
            (if (:jm_shouldHandleStartSameAsEnd (this :f_ownerLayer))
                (do
                (return jreturn (:jm_getImmutableInstance (this :f_basicArrayListUtil))))
                (do
                (error (JR/newException "Exception" (string "Start should not be End: " (JR/str (:jm_size (this :f_endList))))))))))
        (var _geographicMapCompositeInterface (this :f_allBinaryGameLayerManagerP))
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (var _raceTrackGeographicMap _geographicMapInterface)
        (var _raceTrackGeographicMapCellTypeFactory (:jm_getGeographicMapCellTypeFactory _raceTrackGeographicMap))
        (var _customMapGenerator (:jm_getCustomMapGenerator _raceTrackGeographicMap))
        (:jm_copyMapIntoCustomMap _customMapGenerator)
        (var _customMapArray (:jm_getCustomMapArray _customMapGenerator))
        (set ((_customMapArray (:jm_getRow _startGeographicMapCellPosition)) (:jm_getColumn _startGeographicMapCellPosition)) (:jm_getStartType _raceTrackGeographicMapCellTypeFactory))
        (set ((_customMapArray (:jm_getRow _endGeographicMapCellPosition)) (:jm_getColumn _endGeographicMapCellPosition)) (:jm_getEndType _raceTrackGeographicMapCellTypeFactory))
        (var _pathFindingInfo (:jm_getInstancePathFindingInfo (PathFindingInfoFactory/jm_getInstance) _raceTrackGeographicMap _customMapArray))
        (var _list (:jm_getInstanceNoCache (PathGenerator/jm_getInstance) _geographicMapInterface _pathFindingInfo 2))
        (if (< (:jm_size _list) 1)
            (do
            (error (JR/newException "Exception" "Path may have been cleared by clearing caching"))))
        (return jreturn _list))))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
        (ForcedLogUtil/jm_log ((EventStrings/jm_getInstance) :f_PERFORMANCE_MESSAGE) this)))
    
(set jm_onBuildingEvent (fn jm_onBuildingEvent [this _event]
        (:jm_clearPaths this)))
    
(set jm_clearPaths (fn jm_clearPaths [this]
        (do
            (var _columnIndex (length (this :f_paths)))
            (while (>= (set _columnIndex (JR/i32 (- _columnIndex 1))) 0)
                (do
            (do
                (var _rowIndex (length (this :f_paths)))
                (while (>= (set _rowIndex (JR/i32 (- _rowIndex 1))) 0)
                    (do
                (set (((this :f_paths) _columnIndex) _rowIndex) (:jm_getImmutableInstance (this :f_basicArrayListUtil)))))))))))
    
(set jm_reset (fn jm_reset [this]
        (JR/className (:jm_getConnectedWaypointList this))
        (:jm_releaseCachedPaths this)))
    
(set jm_visit (fn jm_visit [this _unitLayer]
    (label jreturn
        (if (not= ((:jm_getGroupInterface _unitLayer) 0) ((:jm_getGroupInterface (this :f_ownerLayer)) 0))
            (do
            (return jreturn)))
        (var _size (JR/className (:jm_getConnectedWaypointList this)))
        (if (> _size 0)
            (do
            (var _unitWaypointBehavior (:jm_getWaypointBehavior _unitLayer))
            (do
                (var jbreak false)
                (while (and (not jbreak) (> (JR/className (:jm_getConnectedWaypointList this)) 0))
                    (label jcontinue
                (var _rtsLayer (JR/className (:jm_getConnectedWaypointList this)))
                (if (:jm_isDestroyed _rtsLayer)
                    (do
                    (JR/className (:jm_getConnectedWaypointList this)))
                    (do
                    (:jm_handleCost _unitLayer (this :f_ownerLayer))
                    (:jm_insertWaypoint _unitWaypointBehavior 0 _rtsLayer)
                    (do (set jbreak true) (return jcontinue))))))))))))

(set jproto (table/setproto @{:jm_setAllBinaryGameLayerManager jm_setAllBinaryGameLayerManager :jm_releaseCachedPaths jm_releaseCachedPaths :jm_getPathsListFromCacheOnly jm_getPathsListFromCacheOnly :jm_getPathsListRunnable jm_getPathsListRunnable :jm_getEndGeographicMapCellPosition jm_getEndGeographicMapCellPosition :jm_createPaths jm_createPaths :jm_onEvent jm_onEvent :jm_onBuildingEvent jm_onBuildingEvent :jm_clearPaths jm_clearPaths :jm_reset jm_reset :jm_visit jm_visit} WaypointBase/jproto))


