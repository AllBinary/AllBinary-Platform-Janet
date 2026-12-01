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
(defn- J2MEUtil/jm_isHTML [& args] (JR/call jfile "../../../../../org/allbinary/J2MEUtil" "jm_isHTML" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(import ../../../../../org/allbinary/game/layer/SteeringVisitor :as SteeringVisitor)
(defn- MultipassWaypointPathRunnable/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/MultipassWaypointPathRunnable" "jnew_0" args))
(defn- WaypointPathRunnable/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/WaypointPathRunnable" "jnew_0" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CollidableDestroyableDamageableLayer/jm_getNullInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" "jm_getNullInstance" args))
(defn- TrackingEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/tracking/TrackingEventHandler" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- BooleanFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/java/bool/BooleanFactory" "jm_getInstance" args))
(defn- LayerDistanceUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/math/LayerDistanceUtil" "jm_getInstance" args))
(defn- SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION" args))
(defn- PathFindingThreadPool/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/thread/PathFindingThreadPool" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(import ../../../../../java/lang/Integer :as Integer)
(import ./UnitWaypointBehavior :as UnitWaypointBehavior)
(defn- UnitWaypointStrings/jm_getInstance [& args] (JR/call jfile "./UnitWaypointStrings" "jm_getInstance" args))

# Java class UnitWaypointBehavior2
(var jproto nil)
(var jcell_runningWaypointPathList :jnone)
(var jstatic_runningWaypointPathList nil)
(var jsetstatic_runningWaypointPathList nil)
(var jcell_TARGET_DISTANCE :jnone)
(var jstatic_TARGET_DISTANCE nil)
(var jsetstatic_TARGET_DISTANCE nil)
(var jcell_TARGET_LAYER :jnone)
(var jstatic_TARGET_LAYER nil)
(var jsetstatic_TARGET_LAYER nil)
(var jnew_2 nil)
(var jm_initRange nil)
(var jm_getNextUnvisitedPathGeographicMapCellPosition nil)
(var jm_isRunning nil)
(var jm_processTick nil)
(var jm_onEnemyMovement nil)
(var jm_processPossibleTarget nil)
(var jm_teleportIfNoProgress nil)
(var jm_setTarget nil)
(var jm_setTargetPath nil)
(var jm_setGeographicMapCellHistoryPath nil)
(var jm_processWaypoint nil)
(var jm_wander nil)
(var jm_visitIfAtMidPoint nil)
(var jm_processTargetList nil)
(var jm_processTargeting nil)
(var jm_updateCurrentPathGeographicMapCellPosition nil)
(var jm_setWaypointPath nil)
(var jm_runWaypointPathTask nil)
(var jm_removeWaypoint nil)
(var jm_clearTarget nil)
(var jm_isWaypointListEmptyOrOnlyTargets nil)
(var jm_isCloseRange nil)
(var jm_isInSensorRange nil)
(var jm_getCurrentTargetingStateString nil)
(var jm_addWaypointFromUser nil)
(var jm_addBuildingChase nil)
(var jm_buildingChase nil)
(JR/aliasClass (curenv) "UnitWaypointBehavior2/")
(var BuildingSteeringVisitor/jproto nil)
(var BuildingSteeringVisitor/jnew_0 nil)
(var BuildingSteeringVisitor/jm_visit nil)
(var BuildingSteeringVisitor/jm_getPositionList nil)

# Java member class BuildingSteeringVisitor
(def- jenv_BuildingSteeringVisitor (make-env (curenv)))
(each jform '[
# Java class BuildingSteeringVisitor
(var jproto nil)
(var jnew_0 nil)
(var jm_visit nil)
(var jm_getPositionList nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "BuildingSteeringVisitor" :f_positionList nil} jproto))
        (put this :f_positionList (BasicArrayListD/jnew_0))
    (JR/superInit this (SteeringVisitor/jnew_0))
    this))

        
(set jm_visit (fn jm_visit [this _anyType]
    (label jreturn
            (var _logUtil (LogUtil/jm_getInstance))
            (try
                (do
                (if (> (JR/className (:jm_getList this)) 0)
                    (do
                    (var _allbinaryLayer (JR/className (:jm_getList this)))
                    (var _cellPosition (:jm_get (:jm_getPositionList this) 0))
                    (var _clear (:jm_buildingChase this _allbinaryLayer _cellPosition))
                    (if _clear
                        (do
                        (JR/className (:jm_getList this))
                        (:jm_clear (this :f_positionList))
                        (return jreturn ((NullUtil/jm_getInstance) :f_NULL_OBJECT))))
                    (return jreturn ((BooleanFactory/jm_getInstance) :f_FALSE))))
                (return jreturn ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
                ([_e] (do
                (var _commonStrings (CommonStrings/jm_getInstance))
                (:jm_put _logUtil (_commonStrings :f_EXCEPTION) this "visit" _e)
                (return jreturn ((NullUtil/jm_getInstance) :f_NULL_OBJECT))))))))
        
(set jm_getPositionList (fn jm_getPositionList [this]
    (label jreturn
            (return jreturn (this :f_positionList)))))

(set jproto (table/setproto @{:jm_visit jm_visit :jm_getPositionList jm_getPositionList} SteeringVisitor/jproto))

] (eval jform jenv_BuildingSteeringVisitor))
(JR/mergeClass (curenv) jenv_BuildingSteeringVisitor "BuildingSteeringVisitor/")

(set jstatic_runningWaypointPathList (fn jstatic_runningWaypointPathList []
  (when (= jcell_runningWaypointPathList :jnone) (set jcell_runningWaypointPathList (BasicArrayListD/jnew_0)))
  jcell_runningWaypointPathList))
(set jsetstatic_runningWaypointPathList (fn jsetstatic_runningWaypointPathList [value] (set jcell_runningWaypointPathList value)))

(set jstatic_TARGET_DISTANCE (fn jstatic_TARGET_DISTANCE []
  (when (= jcell_TARGET_DISTANCE :jnone) (set jcell_TARGET_DISTANCE "Target Distance"))
  jcell_TARGET_DISTANCE))
(set jsetstatic_TARGET_DISTANCE (fn jsetstatic_TARGET_DISTANCE [value] (set jcell_TARGET_DISTANCE value)))

(set jstatic_TARGET_LAYER (fn jstatic_TARGET_LAYER []
  (when (= jcell_TARGET_LAYER :jnone) (set jcell_TARGET_LAYER "Target Layer"))
  jcell_TARGET_LAYER))
(set jsetstatic_TARGET_LAYER (fn jsetstatic_TARGET_LAYER [value] (set jcell_TARGET_LAYER value)))

    
(set jnew_2 (fn jnew_2 [_ownerAdvancedRTSGameLayer _fakeWaypoint]
    (var this (table/setproto @{:jclass "UnitWaypointBehavior2" :f_logUtil nil :f_unitWaypointStrings nil :f_basicColorFactory nil :f_layerDistanceUtil nil :f_pathFindingThreadPool nil :f_progressTimeDelayHelper nil :f_wanderPathsList nil :f_waypointPathRunnable nil :f_sensorRange 0 :f_closeRange 0 :f_nextUnvisitedPathGeographicMapCellPosition nil :f_afterNextUnvisitedPathGeographicMapCellPosition nil :f_waitingOnTargetPath false :f_waitingOnWaypointPath false :f_targetWithoutCachedPathLayerInterface nil :f_buildingSteeringVisitor nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_unitWaypointStrings (UnitWaypointStrings/jm_getInstance))
    (put this :f_basicColorFactory (BasicColorFactory/jm_getInstance))
    (put this :f_layerDistanceUtil (LayerDistanceUtil/jm_getInstance))
    (put this :f_pathFindingThreadPool (PathFindingThreadPool/jm_getInstance))
    
    
    
    (put this :f_sensorRange 0)
    (put this :f_closeRange 0)
    (put this :f_nextUnvisitedPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (put this :f_afterNextUnvisitedPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    (put this :f_targetWithoutCachedPathLayerInterface (CollidableDestroyableDamageableLayer/jm_getNullInstance))
    (put this :f_buildingSteeringVisitor (BuildingSteeringVisitor/jnew_0))
        (JR/superInit this (UnitWaypointBehavior/jnew_2 _ownerAdvancedRTSGameLayer _fakeWaypoint))
        (set (this :f_progressTimeDelayHelper) (TimeDelayHelper/jnew_1 5000))
        (set (this :f_wanderPathsList) (BasicArrayListD/jnew_0))
        (var _features (Features/jm_getInstance))
        (set (this :f_waypointPathRunnable) (if (J2MEUtil/jm_isHTML) (MultipassWaypointPathRunnable/jnew_0) (WaypointPathRunnable/jnew_0)))
    this))
    
(set jm_initRange (fn jm_initRange [this _weaponRange]
        ((get UnitWaypointBehavior/jproto :jm_initRange) this _weaponRange)
        (set (this :f_closeRange) _weaponRange)
        (set (this :f_sensorRange) (JR/i32 (* _weaponRange 4)))
        (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP))))
    
(set jm_getNextUnvisitedPathGeographicMapCellPosition (fn jm_getNextUnvisitedPathGeographicMapCellPosition [this]
    (label jreturn
        (return jreturn (this :f_nextUnvisitedPathGeographicMapCellPosition)))))
    
(set jm_isRunning (fn jm_isRunning [this]
    (label jreturn
        (if (:jm_isRunning (this :f_waypointPathRunnable))
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))
    
(set jm_processTick (fn jm_processTick [this _allBinaryLayerManager]
    (label jreturn
        (if (:jm_isRunning (this :f_waypointPathRunnable))
            (do
            (if (not= (this :f_waypointPathsListP) (jstatic_runningWaypointPathList))
                (do
                (:jm_setRunning (this :f_waypointPathRunnable) false)
                (if (this :f_waitingOnTargetPath)
                    (do
                    (:jm_setTargetPath this))
                    (if (this :f_waitingOnWaypointPath)
                    (do
                    (:jm_setWaypointPath this (:jm_getTargetLayer (this :f_waypointPathRunnable))))
                    (do
                    (error (JR/newException "Exception" "Should not happen"))))))
                (do
                (return jreturn)))))
        (:jm_processTargetList this)
        (if (not (:jm_isRunning (this :f_waypointPathRunnable)))
            (do
            (:jm_processWaypoint this))
            (do
            (return jreturn)))
        (if (not (:jm_isRunning (this :f_waypointPathRunnable)))
            (do
            (:jm_processTargeting this))
            (do
            (return jreturn)))
        (if (not (:jm_isRunning (this :f_waypointPathRunnable)))
            (do
            (:jm_teleportIfNoProgress this))
            (do
            (return jreturn))))))
    
(set jm_onEnemyMovement (fn jm_onEnemyMovement [this _layerInterface]
        (var _anotherTargetDistance (:jm_getDistance (this :f_layerDistanceUtil) (this :f_associatedAdvancedRTSGameLayer) _layerInterface))
        (if (= _layerInterface (this :f_currentTargetLayerInterfaceP))
            (do
            (:jm_setCurrentTargetDistance this _anotherTargetDistance))
            (do
            (:jm_processPossibleTarget this _layerInterface _anotherTargetDistance)))))
    
(set jm_processPossibleTarget (fn jm_processPossibleTarget [this _layerInterface _anotherTargetDistance]
        (var _isShorterThanCurrentTargetDistance (> (:jm_getCurrentTargetDistance this) _anotherTargetDistance))
        (var _isCurrentTargetDestroyed (and (not= (this :f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer/jm_getNullInstance)) (JR/className (this :f_currentTargetLayerInterfaceP))))
        (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP))
        (if (and (and (:jm_isWaypointListEmptyOrOnlyTargets this) (:jm_isInSensorRange this _layerInterface _anotherTargetDistance)) (or _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed))
            (do
            (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP))
            (:jm_setTarget this _layerInterface _anotherTargetDistance))
            (if (and (:jm_isCloseRange this _layerInterface _anotherTargetDistance) (or _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed))
            (do
            (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP))
            (:jm_setTarget this _layerInterface _anotherTargetDistance))))))
    
(set jm_teleportIfNoProgress (fn jm_teleportIfNoProgress [this]
        (if (or (:jm_isTrackingWaypoint this) (JR/className (JR/className (this :f_associatedAdvancedRTSGameLayer))))
            (do
            (if (and (:jm_isTimeTNT (this :f_progressTimeDelayHelper)) (not= (this :f_nextUnvisitedPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                (do
                (JR/className (this :f_associatedAdvancedRTSGameLayer))))
            (if (JR/className (:jm_getCompleteTimeDelayHelper this))
                (do
                (var _geographicMapCellPosition (JR/className (JR/className (this :f_currentGeographicMapCellHistoryP))))
                (JR/className (this :f_associatedAdvancedRTSGameLayer))))))))
    
(set jm_setTarget (fn jm_setTarget [this _layerInterface _anotherTargetDistance]
        (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP))
        (JR/className (JR/className (this :f_associatedAdvancedRTSGameLayer)))
        (JR/className (this :f_associatedAdvancedRTSGameLayer))
        (:jm_setCurrentTargetDistance this _anotherTargetDistance)
        (:jm_setCurrentTargetLayerInterface this _layerInterface)
        (:jm_setTrackingWaypoint this false)
        (JR/className (this :f_targetList))
        (if (and (not (:jm_isCloseRange this _layerInterface _anotherTargetDistance)) (:jm_canInsertWaypoint this 0 (this :f_currentTargetLayerInterfaceP)))
            (do
            (var _geographicMapCellPosition (JR/className (this :f_associatedAdvancedRTSGameLayer)))
            (var _pathFindingLayerInterface (this :f_currentTargetLayerInterfaceP))
            (var _waypoint (JR/className (:jm_getWaypointBehavior _pathFindingLayerInterface)))
            (var _list (:jm_getPathsListFromCacheOnly _waypoint _geographicMapCellPosition))
            (:jm_setWaypointPathsList this _list)
            (if (nil? (this :f_waypointPathsListP))
                (do
                (set (this :f_targetWithoutCachedPathLayerInterface) (this :f_currentTargetLayerInterfaceP)))
                (if (not= (JR/className (this :f_waypointPathsListP)) 0)
                (do
                (:jm_setTargetPath this))))))))
    
(set jm_setTargetPath (fn jm_setTargetPath [this]
    (label jreturn
        (if (not= (this :f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer/jm_getNullInstance))
            (do
            (if (JR/className (this :f_currentTargetLayerInterfaceP))
                (do
                (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP))
                (JR/className (JR/className (this :f_associatedAdvancedRTSGameLayer)))
                (:jm_clearTarget this)
                (return jreturn)))
            (if (= (this :f_currentTargetLayerInterfaceP) (:jm_getTargetLayer (this :f_waypointPathRunnable)))
                (do
                (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP))
                (:jm_insertWaypoint this 0 (this :f_currentTargetLayerInterfaceP))
                (:jm_setRandomGeographicMapCellHistory this (this :f_waypointPathsListP)))))))))
    
(set jm_setGeographicMapCellHistoryPath (fn jm_setGeographicMapCellHistoryPath [this _geographicMapCellPositionBasicArrayList]
        (:jm_setCurrentPathGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (set (this :f_nextUnvisitedPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        ((get UnitWaypointBehavior/jproto :jm_setGeographicMapCellHistoryPath) this _geographicMapCellPositionBasicArrayList)))
    
(set jm_processWaypoint (fn jm_processWaypoint [this]
    (label jreturn
        (var _size (JR/className (this :f_targetList)))
        (if (> _size 0)
            (do
            (var _targetLayer (JR/className (this :f_targetList)))
            (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP))
            (if (:jm_isDestroyed _targetLayer)
                (do
                (JR/className (JR/className (this :f_associatedAdvancedRTSGameLayer)))
                (:jm_removeWaypoint this _targetLayer ((this :f_unitWaypointStrings) :f_WAYPOINT_DESTROYED)))
                (do
                (var _geographicMapCellPosition (JR/className (this :f_associatedAdvancedRTSGameLayer)))
                (if (:jm_isTrackingWaypoint this)
                    (do
                    (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP))
                    (if (:jm_visitIfAtMidPoint this _geographicMapCellPosition)
                        (do
                        (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP))))
                    (if (and (JR/className (this :f_currentGeographicMapCellHistoryP)) (not= (this :f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer/jm_getNullInstance)))
                        (do
                        (var _oldWaypointLayer (this :f_currentTargetLayerInterfaceP))
                        (JR/className (JR/className (:jm_getWaypointBehavior _oldWaypointLayer)))
                        (JR/className (JR/className (this :f_associatedAdvancedRTSGameLayer)))
                        (:jm_removeWaypoint this (this :f_currentTargetLayerInterfaceP) ((this :f_unitWaypointStrings) :f_ALL_VISITED)))))
                    (if (or (nil? (this :f_currentTargetLayerInterfaceP)) (this :f_waypointOverridesAttacking))
                    (do
                    (var _list (JR/className (JR/className (:jm_getWaypointBehavior _targetLayer))))
                    (:jm_setWaypointPathsList this _list)
                    (if (nil? (this :f_waypointPathsListP))
                        (do
                        (set (this :f_waitingOnWaypointPath) true)
                        (JR/className (JR/className (this :f_associatedAdvancedRTSGameLayer)))
                        (:jm_runWaypointPathTask this _targetLayer)
                        (return jreturn)))
                    (:jm_setWaypointPath this _targetLayer)))))))))))
    
(set jm_wander (fn jm_wander [this]
        (if (JR/className (this :f_currentGeographicMapCellHistoryP))
            (do
            (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP))
            (JR/className (JR/className (this :f_associatedAdvancedRTSGameLayer)))
            (:jm_clear (this :f_wanderPathsList))
            (:jm_add (this :f_wanderPathsList) (JR/className (this :f_associatedAdvancedRTSGameLayer)))
            (:jm_setRandomGeographicMapCellHistory this (this :f_wanderPathsList))))
        (:jm_visitIfAtMidPoint this (:jm_getCurrentPathGeographicMapCellPosition this))
        (:jm_updateCurrentPathGeographicMapCellPosition this)
        (JR/className (this :f_associatedAdvancedRTSGameLayer))))
    
(set jm_visitIfAtMidPoint (fn jm_visitIfAtMidPoint [this _geographicMapCellPosition]
    (label jreturn
        (var _unitLayer (this :f_associatedAdvancedRTSGameLayer))
        (if (and (not= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) (= (this :f_nextUnvisitedPathGeographicMapCellPosition) _geographicMapCellPosition))
            (do
            (var _point (:jm_getMidPoint _geographicMapCellPosition))
            (var _afterNextPoint (:jm_getMidPoint (this :f_afterNextUnvisitedPathGeographicMapCellPosition)))
            (var _beyondMidPoint true)
            (if (= (:jm_getColumn _geographicMapCellPosition) (:jm_getColumn (this :f_afterNextUnvisitedPathGeographicMapCellPosition)))
                (do
                nil)
                (if (< (:jm_getX _point) (:jm_getX _afterNextPoint))
                (do
                (if (< (JR/i32 (+ (:jm_getXP _unitLayer) (:jm_getHalfWidth _unitLayer))) (:jm_getX _point))
                    (do
                    (set _beyondMidPoint false))))
                (do
                (if (> (JR/i32 (+ (:jm_getXP _unitLayer) (:jm_getHalfWidth _unitLayer))) (:jm_getX _point))
                    (do
                    (set _beyondMidPoint false))))))
            (if (= (:jm_getRow _geographicMapCellPosition) (:jm_getRow (this :f_afterNextUnvisitedPathGeographicMapCellPosition)))
                (do
                nil)
                (if (< (:jm_getY _point) (:jm_getY _afterNextPoint))
                (do
                (if (< (JR/i32 (+ (:jm_getYP _unitLayer) (:jm_getHalfHeight _unitLayer))) (:jm_getY _point))
                    (do
                    (set _beyondMidPoint false))))
                (do
                (if (> (JR/i32 (+ (:jm_getYP _unitLayer) (:jm_getHalfHeight _unitLayer))) (:jm_getY _point))
                    (do
                    (set _beyondMidPoint false))))))
            (if _beyondMidPoint
                (do
                (return jreturn (JR/className (this :f_currentGeographicMapCellHistoryP)))))))
        (return jreturn false))))
    
(set jm_processTargetList (fn jm_processTargetList [this]
        (set (this :f_targetWithoutCachedPathLayerInterface) (CollidableDestroyableDamageableLayer/jm_getNullInstance))
        (do
            (var _index (JR/i32 (- (JR/className (:jm_getPossibleTargetList this)) 1)))
            (while (>= _index 0)
                (do
            (var _layerInterface (JR/className (:jm_getPossibleTargetList this)))
            (if (:jm_isDestroyed _layerInterface)
                (do
                (JR/className (:jm_getPossibleTargetList this)))
                (do
                (:jm_onEnemyMovement this _layerInterface))))
                (do (set _index (JR/i32 (- _index 1))))))
        (if (not= (this :f_targetWithoutCachedPathLayerInterface) (CollidableDestroyableDamageableLayer/jm_getNullInstance))
            (do
            (set (this :f_waitingOnTargetPath) true)
            (JR/className (JR/className (this :f_associatedAdvancedRTSGameLayer)))
            (:jm_runWaypointPathTask this (this :f_currentTargetLayerInterfaceP))))
        (JR/className (:jm_getPossibleTargetList this))))
    
(set jm_processTargeting (fn jm_processTargeting [this]
    (label jreturn
        (if (and (not= (this :f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer/jm_getNullInstance)) (or (:jm_isInSensorRange this (this :f_currentTargetLayerInterfaceP) (:jm_getCurrentTargetDistance this)) (:jm_isTrackingWaypoint this)))
            (do
            (if (JR/className (this :f_currentTargetLayerInterfaceP))
                (do
                (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP))
                (JR/className (JR/className (this :f_associatedAdvancedRTSGameLayer)))
                (:jm_clearTarget this)
                (return jreturn)))
            (var _dx 0)
            (var _dy 0)
            (if (:jm_isTrackingWaypoint this)
                (do
                (:jm_updateCurrentPathGeographicMapCellPosition this)
                (var _point (:jm_getMidPoint (this :f_nextUnvisitedPathGeographicMapCellPosition)))
                (set _dx (JR/i32 (- (JR/i32 (+ (JR/className (this :f_associatedAdvancedRTSGameLayer)) (JR/className (this :f_associatedAdvancedRTSGameLayer)))) (:jm_getX _point))))
                (set _dy (JR/i32 (- (JR/i32 (+ (JR/className (this :f_associatedAdvancedRTSGameLayer)) (JR/className (this :f_associatedAdvancedRTSGameLayer)))) (:jm_getY _point))))
                (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP)))
                (do
                (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP))
                (set _dx (JR/i32 (- (JR/i32 (+ (JR/className (this :f_associatedAdvancedRTSGameLayer)) (JR/className (this :f_associatedAdvancedRTSGameLayer)))) (JR/i32 (+ (JR/className (this :f_currentTargetLayerInterfaceP)) (JR/className (this :f_currentTargetLayerInterfaceP)))))))
                (set _dy (JR/i32 (- (JR/i32 (+ (JR/className (this :f_associatedAdvancedRTSGameLayer)) (JR/className (this :f_associatedAdvancedRTSGameLayer)))) (JR/i32 (+ (JR/className (this :f_currentTargetLayerInterfaceP)) (JR/className (this :f_currentTargetLayerInterfaceP)))))))))
            (JR/className (this :f_associatedAdvancedRTSGameLayer)))
            (do
            (if (JR/className (JR/className (this :f_associatedAdvancedRTSGameLayer)))
                (do
                (:jm_wander this))
                (do
                (if ((this :f_associatedAdvancedRTSGameLayer) :f_showMoreCaptionStates)
                    (do
                    (JR/className (JR/className (this :f_associatedAdvancedRTSGameLayer)))))
                (JR/className (this :f_associatedAdvancedRTSGameLayer)))))))))
    
(set jm_updateCurrentPathGeographicMapCellPosition (fn jm_updateCurrentPathGeographicMapCellPosition [this]
        (:jm_setLastPathGeographicMapCellPosition this (:jm_getCurrentPathGeographicMapCellPosition this))
        (:jm_setCurrentPathGeographicMapCellPosition this (this :f_nextUnvisitedPathGeographicMapCellPosition))
        (set (this :f_nextUnvisitedPathGeographicMapCellPosition) (JR/className (this :f_currentGeographicMapCellHistoryP)))
        (set (this :f_afterNextUnvisitedPathGeographicMapCellPosition) (JR/className (this :f_currentGeographicMapCellHistoryP)))
        (if (not= (:jm_getCurrentPathGeographicMapCellPosition this) (this :f_nextUnvisitedPathGeographicMapCellPosition))
            (do
            (:jm_setStartTimeTNT (this :f_progressTimeDelayHelper))))))
    
(set jm_setWaypointPath (fn jm_setWaypointPath [this _waypointLayer]
        (if (not= (JR/className (this :f_waypointPathsListP)) 0)
            (do
            (:jm_setCurrentTargetLayerInterface this _waypointLayer)
            (var _MAX (Integer/jstatic_MAX_VALUE))
            (:jm_setCurrentTargetDistance this _MAX)
            (:jm_setRandomGeographicMapCellHistory this (this :f_waypointPathsListP)))
            (do
            (JR/className (JR/className (:jm_getWaypointBehavior _waypointLayer)))
            (JR/className (JR/className (this :f_associatedAdvancedRTSGameLayer)))
            (:jm_removeWaypoint this _waypointLayer ((this :f_unitWaypointStrings) :f_ALREADY_THERE))))))
    
(set jm_runWaypointPathTask (fn jm_runWaypointPathTask [this _waypointLayer]
        (:jm_setWaypointPathsList this (jstatic_runningWaypointPathList))
        (if (:jm_isRunning (this :f_waypointPathRunnable))
            (do
            (error (JR/newException "Exception" "Should never be running here"))))
        (:jm_setRunning (this :f_waypointPathRunnable) true)
        (:jm_setUnitLayer (this :f_waypointPathRunnable) (this :f_associatedAdvancedRTSGameLayer))
        (:jm_setTargetLayer (this :f_waypointPathRunnable) _waypointLayer)
        (:jm_runTask (this :f_pathFindingThreadPool) (this :f_waypointPathRunnable))))
    
(set jm_removeWaypoint (fn jm_removeWaypoint [this _waypointLayer _reason]
        (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP))
        (JR/className (this :f_targetList))
        (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP))
        (if (= (this :f_currentTargetLayerInterfaceP) _waypointLayer)
            (do
            (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP))
            (:jm_clearTarget this)))))
    
(set jm_clearTarget (fn jm_clearTarget [this]
        (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP))
        (:jm_setCurrentTargetLayerInterface this (CollidableDestroyableDamageableLayer/jm_getNullInstance))
        (:jm_setTrackingWaypoint this false)
        (var _MAX (Integer/jstatic_MAX_VALUE))
        (:jm_setCurrentTargetDistance this _MAX)
        (:jm_fireEvent (TrackingEventHandler/jm_getInstance) (JR/className (this :f_associatedAdvancedRTSGameLayer)))))
    
(set jm_isWaypointListEmptyOrOnlyTargets (fn jm_isWaypointListEmptyOrOnlyTargets [this]
    (label jreturn
        (var _list (this :f_targetList))
        (if (= (:jm_size _list) 0)
            (do
            (return jreturn true)))
        (do
            (var _index (JR/i32 (- (:jm_size _list) 1)))
            (while (>= _index 0)
                (do
            (var _layerInterface (:jm_get _list _index))
            (if (:jm_isWaypointListEmptyOrOnlyTargets _layerInterface)
                (do
                (return jreturn false))))
                (do (set _index (JR/i32 (- _index 1))))))
        (return jreturn true))))
    
(set jm_isCloseRange (fn jm_isCloseRange [this _layerInterface _targetDistance]
    (label jreturn
        (return jreturn (< _targetDistance (JR/i32 (+ (this :f_closeRange) (:jm_getHalfHeight _layerInterface))))))))
    
(set jm_isInSensorRange (fn jm_isInSensorRange [this _layerInterface _targetDistance]
    (label jreturn
        (return jreturn (< _targetDistance (JR/i32 (+ (this :f_sensorRange) (:jm_getHalfHeight _layerInterface))))))))
    
(set jm_getCurrentTargetingStateString (fn jm_getCurrentTargetingStateString [this]
    (label jreturn
        (var _stringBuffer (StringMaker/jnew_0))
        (if (not= (this :f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer/jm_getNullInstance))
            (do
            (:jm_append _stringBuffer (jstatic_TARGET_LAYER))
            (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
            (:jm_append _stringBuffer (JR/className (this :f_currentTargetLayerInterfaceP)))
            (:jm_append _stringBuffer " with ")
            (:jm_append _stringBuffer (jstatic_TARGET_DISTANCE))
            (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
            (:jm_appendint _stringBuffer (:jm_getCurrentTargetDistance this))))
        (return jreturn (:jm_toString _stringBuffer)))))
    
(set jm_addWaypointFromUser (fn jm_addWaypointFromUser [this _advancedRTSGameLayer]
        (if (:jm_isDestroyed _advancedRTSGameLayer)
            (do
            (error (JR/newException "Exception" (string "Trying to add a dead: " (JR/str _advancedRTSGameLayer))))))
        (JR/className ((this :f_associatedAdvancedRTSGameLayer) :f_waypoint2LogHelperP))
        (JR/className (this :f_targetList))
        (JR/className (this :f_targetList))
        (:jm_clearTarget this)))
    
(set jm_addBuildingChase (fn jm_addBuildingChase [this _allbinaryLayer _cellPosition]
        (if (not (JR/className (:jm_getList (this :f_buildingSteeringVisitor))))
            (do
            (JR/className (:jm_getList (this :f_buildingSteeringVisitor)))
            (JR/className (:jm_getPositionList (this :f_buildingSteeringVisitor)))))
        (if (not (JR/className (:jm_getSteeringVisitorList this)))
            (do
            (JR/className (:jm_getSteeringVisitorList this))))))
    
(set jm_buildingChase (fn jm_buildingChase [this _allbinaryLayer _cellPosition]
    (label jreturn
        (return jreturn (JR/className (this :f_associatedAdvancedRTSGameLayer))))))

(set jproto (table/setproto @{:jm_initRange jm_initRange :jm_getNextUnvisitedPathGeographicMapCellPosition jm_getNextUnvisitedPathGeographicMapCellPosition :jm_isRunning jm_isRunning :jm_processTick jm_processTick :jm_onEnemyMovement jm_onEnemyMovement :jm_processPossibleTarget jm_processPossibleTarget :jm_teleportIfNoProgress jm_teleportIfNoProgress :jm_setTarget jm_setTarget :jm_setTargetPath jm_setTargetPath :jm_setGeographicMapCellHistoryPath jm_setGeographicMapCellHistoryPath :jm_processWaypoint jm_processWaypoint :jm_wander jm_wander :jm_visitIfAtMidPoint jm_visitIfAtMidPoint :jm_processTargetList jm_processTargetList :jm_processTargeting jm_processTargeting :jm_updateCurrentPathGeographicMapCellPosition jm_updateCurrentPathGeographicMapCellPosition :jm_setWaypointPath jm_setWaypointPath :jm_runWaypointPathTask jm_runWaypointPathTask :jm_removeWaypoint jm_removeWaypoint :jm_clearTarget jm_clearTarget :jm_isWaypointListEmptyOrOnlyTargets jm_isWaypointListEmptyOrOnlyTargets :jm_isCloseRange jm_isCloseRange :jm_isInSensorRange jm_isInSensorRange :jm_getCurrentTargetingStateString jm_getCurrentTargetingStateString :jm_addWaypointFromUser jm_addWaypointFromUser :jm_addBuildingChase jm_addBuildingChase :jm_buildingChase jm_buildingChase} UnitWaypointBehavior/jproto))


