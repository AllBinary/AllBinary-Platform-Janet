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
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- EventStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/util/event/EventStrings" "jm_getInstance" args))
(defn- PathFindingInfo/jstatic_NULL_PATH_FINDING_INFO [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo" "jstatic_NULL_PATH_FINDING_INFO" args))
(defn- PathGenerator/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/pathfinding/PathGenerator" "jm_getInstance" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(import ./WaypointBase :as WaypointBase)

# Java class MultipassNoCacheWaypoint
(var jproto nil)
(var jnew_2 nil)
(var jm_setAllBinaryGameLayerManager nil)
(var jm_releaseCachedPaths nil)
(var jm_getPathFindingInfo nil)
(var jm_getPathsList nil)
(var jm_getEndGeographicMapCellPosition nil)
(var jm_onEvent nil)
(var jm_onBuildingEvent nil)
(var jm_reset nil)
(var jm_visit nil)

    
(set jnew_2 (fn jnew_2 [_ownerLayer _sound]
    (var this (table/setproto @{:jclass "MultipassNoCacheWaypoint" :f_logUtil nil :f_ownerLayer nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
        (JR/superInit this (WaypointBase/jnew_1 _sound))
        (set (this :f_ownerLayer) _ownerLayer)
    this))
    
(set jm_setAllBinaryGameLayerManager (fn jm_setAllBinaryGameLayerManager [this _allBinaryGameLayerManager]
        ((get WaypointBase/jproto :jm_setAllBinaryGameLayerManager) this _allBinaryGameLayerManager)))
    
(set jm_releaseCachedPaths (fn jm_releaseCachedPaths [this]
    nil))
    
(set jm_getPathFindingInfo (fn jm_getPathFindingInfo [this _geographicMapCellPosition]
    (label jreturn
        (var _startGeographicMapCellPosition _geographicMapCellPosition)
        (var _endGeographicMapCellPosition (:jm_getEndGeographicMapCellPosition this _startGeographicMapCellPosition))
        (if (nil? _endGeographicMapCellPosition)
            (do
            (return jreturn (PathFindingInfo/jstatic_NULL_PATH_FINDING_INFO))))
        (if (= _startGeographicMapCellPosition _endGeographicMapCellPosition)
            (do
            (if (:jm_shouldHandleStartSameAsEnd (this :f_ownerLayer))
                (do
                (return jreturn (PathFindingInfo/jstatic_NULL_PATH_FINDING_INFO)))
                (do
                (error (JR/newException "Exception" (string "Start should not be End: " (JR/str _endGeographicMapCellPosition))))))))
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
        (return jreturn _pathFindingInfo))))
    
(set jm_getPathsList (fn jm_getPathsList [this _geographicMapCellPosition _pathFindingInfo _multipassState]
    (label jreturn
        (try
            (do
            (if (nil? _pathFindingInfo)
                (do
                (:jm_putF (this :f_logUtil) (string "pathFindingInfo: " (JR/str _pathFindingInfo)) this "getPathsList")
                (return jreturn (:jm_getImmutableInstance (BasicArrayListUtil/jm_getInstance)))))
            (var _geographicMapCompositeInterface (this :f_allBinaryGameLayerManagerP))
            (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
            (var _list (:jm_createN (PathGenerator/jm_getInstance) _geographicMapInterface _pathFindingInfo 2 _multipassState))
            (if (and (not (nil? _list)) (not= _list (:jm_getImmutableInstance (BasicArrayListUtil/jm_getInstance))))
                (do
                (if (< (:jm_size _list) 1)
                    (do
                    (error (JR/newException "Exception" "Path may have been cleared by clearing caching"))))
                (return jreturn _list)))
            (return jreturn (:jm_getImmutableInstance (BasicArrayListUtil/jm_getInstance))))
            ([_e] (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (:jm_put (this :f_logUtil) (_commonStrings :f_EXCEPTION) this "getPathsList" _e)
            (return jreturn (:jm_getImmutableInstance (BasicArrayListUtil/jm_getInstance)))))))))
    
(set jm_getEndGeographicMapCellPosition (fn jm_getEndGeographicMapCellPosition [this _startGeographicMapCellPosition]
    (label jreturn
        (var _endList (:jm_getEndGeographicMapCellPositionList (this :f_ownerLayer)))
        (var _endGeographicMapCellPosition (:jm_getRandom (BasicArrayListUtil/jm_getInstance) _endList))
        (if (= _startGeographicMapCellPosition _endGeographicMapCellPosition)
            (do
            (do
                (var _index (JR/i32 (- (:jm_size _endList) 1)))
                (var jbreak false)
                (while (and (not jbreak) (>= _index 0))
                    (label jcontinue
                (set _endGeographicMapCellPosition (:jm_get _endList _index))
                (if (not= _startGeographicMapCellPosition _endGeographicMapCellPosition)
                    (do
                    (do (set jbreak true) (return jcontinue)))))
                    (unless jbreak (set _index (JR/i32 (- _index 1))))))))
        (return jreturn _endGeographicMapCellPosition))))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
        (ForcedLogUtil/jm_log ((EventStrings/jm_getInstance) :f_PERFORMANCE_MESSAGE) this)))
    
(set jm_onBuildingEvent (fn jm_onBuildingEvent [this _event]
    nil))
    
(set jm_reset (fn jm_reset [this]
        (JR/className (:jm_getConnectedWaypointList this))))
    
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

(set jproto (table/setproto @{:jm_setAllBinaryGameLayerManager jm_setAllBinaryGameLayerManager :jm_releaseCachedPaths jm_releaseCachedPaths :jm_getPathFindingInfo jm_getPathFindingInfo :jm_getPathsList jm_getPathsList :jm_getEndGeographicMapCellPosition jm_getEndGeographicMapCellPosition :jm_onEvent jm_onEvent :jm_onBuildingEvent jm_onBuildingEvent :jm_reset jm_reset :jm_visit jm_visit} WaypointBase/jproto))


