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
# package org.allbinary.game.layer.unit

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- PrimaryWaypointHelper/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/form/PrimaryWaypointHelper" "jm_getInstance" args))
(defn- SensorActionFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/SensorActionFactory" "jm_getInstance" args))
(import ../../../../../org/allbinary/game/layer/WaypointBehaviorBase :as WaypointBehaviorBase)
(defn- CollidableDestroyableDamageableLayer/jm_getNullInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" "jm_getNullInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- EventStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/util/event/EventStrings" "jm_getInstance" args))
(defn- GeographicMapCellHistory/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory" "jnew_0" args))
(defn- SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(import ../../../../../java/lang/Integer :as Integer)
(defn- UnitWaypointStrings/jm_getInstance [& args] (JR/call jfile "./UnitWaypointStrings" "jm_getInstance" args))

# Java class UnitWaypointBehavior
(var jproto nil)
(var jnew_2 nil)
(var jm_initRange nil)
(var jm_onEvent nil)
(var jm_onWaypointEvent nil)
(var jm_addWaypointFromUser nil)
(var jm_addWaypointFromBuilding nil)
(var jm_isWaypointListEmptyOrOnlyTargets nil)
(var jm_insertWaypoint nil)
(var jm_move nil)
(var jm_setRandomGeographicMapCellHistory nil)
(var jm_setGeographicMapCellHistoryPath nil)
(var jm_canInsertWaypoint nil)
(var jm_addBuildingChase nil)
(var jm_moveAwayFromBuilding nil)
(var jm_needToMove nil)
(var jm_getMovementLogicAsString nil)
(var jm_isMovingFromStopped nil)
(var jm_setMovingFromStopped nil)
(var jm_setWaypointPathsList nil)
(var jm_getWaypointPathsList nil)
(var jm_isMoving nil)
(var jm_setMoving nil)
(var jm_isTrackingWaypoint nil)
(var jm_getPossibleTargetList nil)
(var jm_setLastPathGeographicMapCellPosition nil)
(var jm_getLastPathGeographicMapCellPosition nil)
(var jm_setCurrentPathGeographicMapCellPosition nil)
(var jm_getCurrentPathGeographicMapCellPosition nil)
(var jm_setSensorAction nil)
(var jm_getSensorAction nil)
(var jm_setCurrentTargetLayerInterface nil)
(var jm_getCurrentTargetLayerInterface nil)
(var jm_setCurrentTargetDistance nil)
(var jm_getCurrentTargetDistance nil)
(var jm_getCompleteTimeDelayHelper nil)
(var jm_getCurrentGeographicMapCellHistory nil)
(var jm_setTrackingWaypoint nil)

    
(set jnew_2 (fn jnew_2 [_associatedAdvancedRTSGameLayer _fakeWaypoint]
    (var this (table/setproto @{:jclass "UnitWaypointBehavior" :f_commonSeps nil :f_unitWaypointStrings nil :f_longWeaponRange 0 :f_sensorAction nil :f_completeTimeDelayHelper nil :f_currentGeographicMapCellHistoryP nil :f_lastPathGeographicMapCellPosition nil :f_currentPathGeographicMapCellPosition nil :f_FAKE_WAYPOINT_LAYER nil :f_targetList nil :f_possibleTargetList nil :f_associatedAdvancedRTSGameLayer nil :f_moving false :f_movingFromStopped false :f_waypointPathsListP nil :f_currentTargetDistance 0 :f_currentTargetLayerInterfaceP nil :f_trackingWaypoint false :f_repeatedToLong nil} jproto))
    (put this :f_commonSeps (CommonSeps/jm_getInstance))
    (put this :f_unitWaypointStrings (UnitWaypointStrings/jm_getInstance))
    (put this :f_longWeaponRange 0)
    (put this :f_sensorAction ((SensorActionFactory/jm_getInstance) :f_ATTACK))
    
    
    (put this :f_lastPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (put this :f_currentPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    
    
    (put this :f_moving false)
    (put this :f_movingFromStopped false)
    (put this :f_waypointPathsListP (:jm_getImmutableInstance (BasicArrayListUtil/jm_getInstance)))
    (put this :f_currentTargetDistance (Integer/jstatic_MAX_VALUE))
    (put this :f_currentTargetLayerInterfaceP (CollidableDestroyableDamageableLayer/jm_getNullInstance))
    
    (put this :f_repeatedToLong (TimeDelayHelper/jnew_1 22000))
    (JR/superInit this (WaypointBehaviorBase/jnew_0))
        (set (this :f_associatedAdvancedRTSGameLayer) _associatedAdvancedRTSGameLayer)
        (set (this :f_completeTimeDelayHelper) (TimeDelayHelper/jnew_1 30000))
        (set (this :f_targetList) (BasicArrayListD/jnew_0))
        (set (this :f_possibleTargetList) (BasicArrayListD/jnew_0))
        (:jm_setWaypointPathsList this (:jm_getImmutableInstance (BasicArrayListUtil/jm_getInstance)))
        (set (this :f_currentGeographicMapCellHistoryP) (GeographicMapCellHistory/jnew_0))
        (set (this :f_FAKE_WAYPOINT_LAYER) _fakeWaypoint)
    this))
    
(set jm_initRange (fn jm_initRange [this _weaponRange]
        (set (this :f_longWeaponRange) (JR/idiv _weaponRange 2))))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
        (ForcedLogUtil/jm_log ((EventStrings/jm_getInstance) :f_PERFORMANCE_MESSAGE) this)))
    
(set jm_onWaypointEvent (fn jm_onWaypointEvent [this _event]
        (var _advancedRTSGameLayer (:jm_getRtsLayer _event))
        (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypointLogHelperP))
        (if (:jm_isSelected (this :f_associatedAdvancedRTSGameLayer))
            (do
            (:jm_addWaypointFromUser this _advancedRTSGameLayer))
            (if (:jm_shouldAddWaypointFromBuilding _advancedRTSGameLayer)
            (do
            (:jm_addWaypointFromBuilding this _advancedRTSGameLayer))))))
    
(set jm_addWaypointFromUser (fn jm_addWaypointFromUser [this _advancedRTSGameLayer]
    nil))
    
(set jm_addWaypointFromBuilding (fn jm_addWaypointFromBuilding [this _advancedRTSGameLayer]
        (if (or (= _advancedRTSGameLayer (:jm_getWaypointLayer (PrimaryWaypointHelper/jm_getInstance))) (= (:jm_getParentLayer _advancedRTSGameLayer) (:jm_getParentLayer (this :f_associatedAdvancedRTSGameLayer))))
            (do
            (if (not (:jm_contains (this :f_targetList) _advancedRTSGameLayer))
                (do
                (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypointLogHelperP))
                (if (:jm_isDestroyed _advancedRTSGameLayer)
                    (do
                    (error (JR/newException "Exception" (string "Trying to add a dead: " (JR/str _advancedRTSGameLayer))))))
                (:jm_add (this :f_targetList) _advancedRTSGameLayer)
                (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypointLogHelperP))))))))
    
(set jm_isWaypointListEmptyOrOnlyTargets (fn jm_isWaypointListEmptyOrOnlyTargets [this]
    (label jreturn
        (return jreturn false))))
    
(set jm_insertWaypoint (fn jm_insertWaypoint [this _index _rtsLayer]
    (label jreturn
        (if (:jm_canInsertWaypoint this _index _rtsLayer)
            (do
            (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypointLogHelperP))
            (if (:jm_isDestroyed _rtsLayer)
                (do
                (error (JR/newException "Exception" (string "Trying to add a dead: " (JR/str _rtsLayer))))))
            (:jm_addAt (this :f_targetList) _index _rtsLayer)
            (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypointLogHelperP))
            (return jreturn true)))
        (return jreturn false))))
    
(set jm_move (fn jm_move [this]
        (if (:jm_isMoving this)
            (do
            (:jm_setMovingFromStopped this false))
            (do
            (:jm_setMovingFromStopped this true)))
        (:jm_setMoving this false)))
    
(set jm_setRandomGeographicMapCellHistory (fn jm_setRandomGeographicMapCellHistory [this _pathsList]
        (var _size (:jm_size _pathsList))
        (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypointLogHelperP))
        (if (> _size 0)
            (do
            (var _geographicMapCellPositionBasicArrayList (:jm_getRandom (BasicArrayListUtil/jm_getInstance) _pathsList))
            (:jm_setGeographicMapCellHistoryPath this _geographicMapCellPositionBasicArrayList)))))
    
(set jm_setGeographicMapCellHistoryPath (fn jm_setGeographicMapCellHistoryPath [this _geographicMapCellPositionBasicArrayList]
        (set (this :f_lastPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (if ((this :f_associatedAdvancedRTSGameLayer) :f_showMoreCaptionStates)
            (do
            (JR/className (:jm_getCaptionAnimationHelper (this :f_associatedAdvancedRTSGameLayer)))))
        (:jm_init (this :f_currentGeographicMapCellHistoryP))
        (:jm_init (this :f_associatedAdvancedRTSGameLayer) (this :f_currentGeographicMapCellHistoryP) _geographicMapCellPositionBasicArrayList)
        (:jm_setTrackingWaypoint this true)
        (:jm_setStartTimeTNT (:jm_getCompleteTimeDelayHelper this))))
    
(set jm_canInsertWaypoint (fn jm_canInsertWaypoint [this _index _rtsLayer]
    (label jreturn
        (if (> (:jm_size (this :f_targetList)) 4)
            (do
            nil)
            (if (:jm_contains (this :f_targetList) _rtsLayer)
            (do
            nil)
            (do
            (return jreturn true))))
        (return jreturn false))))
    
(set jm_addBuildingChase (fn jm_addBuildingChase [this _allbinaryLayer _cellPosition]
    nil))
    
(set jm_moveAwayFromBuilding (fn jm_moveAwayFromBuilding [this _buildingLayer]
        (var _geographicMapCellPosition (:jm_getCurrentGeographicMapCellPosition (this :f_associatedAdvancedRTSGameLayer)))
        (var _list (JR/className (_buildingLayer :f_geographicMapCellPositionAreaBase)))
        (if (:jm_contains _list _geographicMapCellPosition)
            (do
            (if (:jm_insertWaypoint this 0 (this :f_FAKE_WAYPOINT_LAYER))
                (do
                (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypointLogHelperP))
                (:jm_setCurrentTargetLayerInterface this (this :f_FAKE_WAYPOINT_LAYER))
                (var _pathsList (:jm_getMoveOutOfBuildAreaPath _buildingLayer _geographicMapCellPosition))
                (:jm_setClosestGeographicMapCellHistory (this :f_associatedAdvancedRTSGameLayer) _pathsList)))))))
    
(set jm_needToMove (fn jm_needToMove [this]
    (label jreturn
        (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypointLogHelperP))
        (if (or (or (:jm_isTrackingWaypoint this) (= (this :f_sensorAction) ((SensorActionFactory/jm_getInstance) :f_EVADE))) (and (not= (this :f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer/jm_getNullInstance)) (>= (:jm_getCurrentTargetDistance this) (JR/i32 (+ (this :f_longWeaponRange) (:jm_getHalfHeight (this :f_currentTargetLayerInterfaceP)))))))
            (do
            (:jm_setStartTimeTNT (this :f_repeatedToLong))
            (return jreturn true)))
        (if (:jm_isTimeTNT (this :f_repeatedToLong))
            (do
            (var _message (string "Repeating too long: " (JR/str (:jm_getMovementLogicAsString this))))
            (ForcedLogUtil/jm_log _message (this :f_associatedAdvancedRTSGameLayer))))
        (return jreturn false))))
    
(set jm_getMovementLogicAsString (fn jm_getMovementLogicAsString [this]
    (label jreturn
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer "isTrackingWaypoint: ")
        (:jm_appendboolean _stringBuffer (:jm_isTrackingWaypoint this))
        (:jm_append _stringBuffer " sensorAction: ")
        (:jm_append _stringBuffer ((this :f_sensorAction) :f_name))
        (:jm_append _stringBuffer " getCurrentTargetLayerInterface: ")
        (:jm_append _stringBuffer (:jm_toString_1 (StringUtil/jm_getInstance) (this :f_currentTargetLayerInterfaceP)))
        (if (not= (this :f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer/jm_getNullInstance))
            (do
            (:jm_append _stringBuffer " Target Range: ")
            (:jm_appendint _stringBuffer (:jm_getCurrentTargetDistance this))
            (:jm_append _stringBuffer " >= ")
            (:jm_appendint _stringBuffer (JR/i32 (+ (this :f_longWeaponRange) (:jm_getHalfHeight (this :f_currentTargetLayerInterfaceP)))))))
        (return jreturn (:jm_toString _stringBuffer)))))
    
(set jm_isMovingFromStopped (fn jm_isMovingFromStopped [this]
    (label jreturn
        (return jreturn (this :f_movingFromStopped)))))
    
(set jm_setMovingFromStopped (fn jm_setMovingFromStopped [this _movingFromStopped]
        (set (this :f_movingFromStopped) _movingFromStopped)))
    
(set jm_setWaypointPathsList (fn jm_setWaypointPathsList [this _waypointPathsList]
        (set (this :f_waypointPathsListP) _waypointPathsList)))
    
(set jm_getWaypointPathsList (fn jm_getWaypointPathsList [this]
    (label jreturn
        (return jreturn (this :f_waypointPathsListP)))))
    
(set jm_isMoving (fn jm_isMoving [this]
    (label jreturn
        (return jreturn (this :f_moving)))))
    
(set jm_setMoving (fn jm_setMoving [this _moving]
        (set (this :f_moving) _moving)))
    
(set jm_isTrackingWaypoint (fn jm_isTrackingWaypoint [this]
    (label jreturn
        (return jreturn (this :f_trackingWaypoint)))))
    
(set jm_getPossibleTargetList (fn jm_getPossibleTargetList [this]
    (label jreturn
        (return jreturn (this :f_possibleTargetList)))))
    
(set jm_setLastPathGeographicMapCellPosition (fn jm_setLastPathGeographicMapCellPosition [this _lastPathGeographicMapCellPosition]
        (set (this :f_lastPathGeographicMapCellPosition) _lastPathGeographicMapCellPosition)))
    
(set jm_getLastPathGeographicMapCellPosition (fn jm_getLastPathGeographicMapCellPosition [this]
    (label jreturn
        (return jreturn (this :f_lastPathGeographicMapCellPosition)))))
    
(set jm_setCurrentPathGeographicMapCellPosition (fn jm_setCurrentPathGeographicMapCellPosition [this _currentPathGeographicMapCellPosition]
        (set (this :f_currentPathGeographicMapCellPosition) _currentPathGeographicMapCellPosition)))
    
(set jm_getCurrentPathGeographicMapCellPosition (fn jm_getCurrentPathGeographicMapCellPosition [this]
    (label jreturn
        (return jreturn (this :f_currentPathGeographicMapCellPosition)))))
    
(set jm_setSensorAction (fn jm_setSensorAction [this _sensorAction]
        (set (this :f_sensorAction) _sensorAction)))
    
(set jm_getSensorAction (fn jm_getSensorAction [this]
    (label jreturn
        (return jreturn (this :f_sensorAction)))))
    
(set jm_setCurrentTargetLayerInterface (fn jm_setCurrentTargetLayerInterface [this _currentTargetLayerInterface]
        (set (this :f_currentTargetLayerInterfaceP) _currentTargetLayerInterface)))
    
(set jm_getCurrentTargetLayerInterface (fn jm_getCurrentTargetLayerInterface [this]
    (label jreturn
        (return jreturn (this :f_currentTargetLayerInterfaceP)))))
    
(set jm_setCurrentTargetDistance (fn jm_setCurrentTargetDistance [this _currentTargetDistance]
        (set (this :f_currentTargetDistance) _currentTargetDistance)))
    
(set jm_getCurrentTargetDistance (fn jm_getCurrentTargetDistance [this]
    (label jreturn
        (return jreturn (this :f_currentTargetDistance)))))
    
(set jm_getCompleteTimeDelayHelper (fn jm_getCompleteTimeDelayHelper [this]
    (label jreturn
        (return jreturn (this :f_completeTimeDelayHelper)))))
    
(set jm_getCurrentGeographicMapCellHistory (fn jm_getCurrentGeographicMapCellHistory [this]
    (label jreturn
        (return jreturn (this :f_currentGeographicMapCellHistoryP)))))
    
(set jm_setTrackingWaypoint (fn jm_setTrackingWaypoint [this _trackingWaypoint]
        (set (this :f_trackingWaypoint) _trackingWaypoint)))

(set jproto (table/setproto @{:jm_initRange jm_initRange :jm_onEvent jm_onEvent :jm_onWaypointEvent jm_onWaypointEvent :jm_addWaypointFromUser jm_addWaypointFromUser :jm_addWaypointFromBuilding jm_addWaypointFromBuilding :jm_isWaypointListEmptyOrOnlyTargets jm_isWaypointListEmptyOrOnlyTargets :jm_insertWaypoint jm_insertWaypoint :jm_move jm_move :jm_setRandomGeographicMapCellHistory jm_setRandomGeographicMapCellHistory :jm_setGeographicMapCellHistoryPath jm_setGeographicMapCellHistoryPath :jm_canInsertWaypoint jm_canInsertWaypoint :jm_addBuildingChase jm_addBuildingChase :jm_moveAwayFromBuilding jm_moveAwayFromBuilding :jm_needToMove jm_needToMove :jm_getMovementLogicAsString jm_getMovementLogicAsString :jm_isMovingFromStopped jm_isMovingFromStopped :jm_setMovingFromStopped jm_setMovingFromStopped :jm_setWaypointPathsList jm_setWaypointPathsList :jm_getWaypointPathsList jm_getWaypointPathsList :jm_isMoving jm_isMoving :jm_setMoving jm_setMoving :jm_isTrackingWaypoint jm_isTrackingWaypoint :jm_getPossibleTargetList jm_getPossibleTargetList :jm_setLastPathGeographicMapCellPosition jm_setLastPathGeographicMapCellPosition :jm_getLastPathGeographicMapCellPosition jm_getLastPathGeographicMapCellPosition :jm_setCurrentPathGeographicMapCellPosition jm_setCurrentPathGeographicMapCellPosition :jm_getCurrentPathGeographicMapCellPosition jm_getCurrentPathGeographicMapCellPosition :jm_setSensorAction jm_setSensorAction :jm_getSensorAction jm_getSensorAction :jm_setCurrentTargetLayerInterface jm_setCurrentTargetLayerInterface :jm_getCurrentTargetLayerInterface jm_getCurrentTargetLayerInterface :jm_setCurrentTargetDistance jm_setCurrentTargetDistance :jm_getCurrentTargetDistance jm_getCurrentTargetDistance :jm_getCompleteTimeDelayHelper jm_getCompleteTimeDelayHelper :jm_getCurrentGeographicMapCellHistory jm_getCurrentGeographicMapCellHistory :jm_setTrackingWaypoint jm_setTrackingWaypoint} WaypointBehaviorBase/jproto))


