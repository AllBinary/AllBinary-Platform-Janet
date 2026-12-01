# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- PositionStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/math/PositionStrings" "jm_getInstance" args))
(import ./Waypoint2LogHelper :as Waypoint2LogHelper)

# Java class Waypoint2SelectedLogHelper
(var jproto nil)
(var jcell_instanceC :jnone)
(var jstatic_instanceC nil)
(var jsetstatic_instanceC nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_initRange nil)
(var jm_processPossibleTarget nil)
(var jm_processSetTarget nil)
(var jm_processPossibleTargetCloser nil)
(var jm_setTarget nil)
(var jm_setTargetPath nil)
(var jm_setTargetPathIgnoreNewPath nil)
(var jm_processWaypoint nil)
(var jm_processWaypointTracked nil)
(var jm_processWaypointTrackedVisit nil)
(var jm_processWaypointTrackedWithoutProgress nil)
(var jm_wander nil)
(var jm_targetDestroyed nil)
(var jm_processTargeting nil)
(var jm_processTargetingNonWayPoint nil)
(var jm_removeWaypoint nil)
(var jm_removeWaypointList nil)
(var jm_removeWaypointClear nil)
(var jm_clearTarget nil)
(var jm_addWaypointFromUser nil)
(var jm_targetMovedSoRetarget nil)

(set jstatic_instanceC (fn jstatic_instanceC []
  (when (= jcell_instanceC :jnone) (set jcell_instanceC (jnew_0)))
  jcell_instanceC))
(set jsetstatic_instanceC (fn jsetstatic_instanceC [value] (set jcell_instanceC value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "Waypoint2SelectedLogHelper" :f_logUtil nil :f_commonSeps nil :f_positionStrings nil :f_stringUtil nil :f_ENEMY_POSSIBLE_TARGET nil :f_CLOSE_RANGE nil :f_SENSOR_RANGE nil :f_ONLY_TARGETS nil :f_SHORTER_THAN_CURRENT_TARGET_DISTANCE nil :f_CURRENT_TARGET_DESTROYED nil :f_CURRENT_TARGET_NOT_AVAILABLE nil :f_PROCESS_POSSIBLE_TARGET nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonSeps (CommonSeps/jm_getInstance))
    (put this :f_positionStrings (PositionStrings/jm_getInstance))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_ENEMY_POSSIBLE_TARGET " Enemy Possible Target: ")
    (put this :f_CLOSE_RANGE "closeRange: ")
    (put this :f_SENSOR_RANGE " sensorRange: ")
    (put this :f_ONLY_TARGETS " Only Targets: ")
    (put this :f_SHORTER_THAN_CURRENT_TARGET_DISTANCE " isShorterThanCurrentTargetDistance: ")
    (put this :f_CURRENT_TARGET_DESTROYED " isCurrentTargetDestroyed: ")
    (put this :f_CURRENT_TARGET_NOT_AVAILABLE " isCurrentTargetNotAvailable: ")
    (put this :f_PROCESS_POSSIBLE_TARGET "selected: processPossibleTarget1")
    (JR/superInit this (Waypoint2LogHelper/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instanceC)))))
    
(set jm_initRange (fn jm_initRange [this _associatedAdvancedRTSGameLayer _closeRange _sensorRange]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer (this :f_CLOSE_RANGE))
        (:jm_appendint _stringBuffer _closeRange)
        (:jm_append _stringBuffer (this :f_SENSOR_RANGE))
        (:jm_appendint _stringBuffer _sensorRange)
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: initRange")))
    
(set jm_processPossibleTarget (fn jm_processPossibleTarget [this _associatedAdvancedRTSGameLayer _waypointBehaviorBase _layerInterface _anotherTargetDistance _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed]
        (if (and (:jm_isWaypointListEmptyOrOnlyTargets _waypointBehaviorBase) (:jm_isInSensorRange _waypointBehaviorBase _layerInterface _anotherTargetDistance))
            (do
            (var _stringBuffer (StringMaker/jnew_0))
            (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
            (:jm_append _stringBuffer (this :f_ONLY_TARGETS))
            (:jm_appendboolean _stringBuffer (:jm_isWaypointListEmptyOrOnlyTargets _waypointBehaviorBase))
            (:jm_append _stringBuffer (this :f_SHORTER_THAN_CURRENT_TARGET_DISTANCE))
            (:jm_appendboolean _stringBuffer _isShorterThanCurrentTargetDistance)
            (:jm_append _stringBuffer (this :f_CURRENT_TARGET_DESTROYED))
            (:jm_appendboolean _stringBuffer _isCurrentTargetDestroyed)
            (:jm_append _stringBuffer (this :f_CURRENT_TARGET_NOT_AVAILABLE))
            (:jm_appendboolean _stringBuffer (nil? (:jm_getCurrentTargetLayerInterface _waypointBehaviorBase)))
            (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this (this :f_PROCESS_POSSIBLE_TARGET))))))
    
(set jm_processSetTarget (fn jm_processSetTarget [this _associatedAdvancedRTSGameLayer _waypointBehaviorBase _layerInterface _anotherTargetDistance]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
        (:jm_append _stringBuffer (:jm_getCurrentTargetingStateString _waypointBehaviorBase))
        (:jm_append _stringBuffer (this :f_ENEMY_POSSIBLE_TARGET))
        (:jm_append _stringBuffer (:jm_getName _layerInterface))
        (:jm_append _stringBuffer " anotherTargetDistance: ")
        (:jm_appendint _stringBuffer _anotherTargetDistance)
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: processPossibleTarget2")))
    
(set jm_processPossibleTargetCloser (fn jm_processPossibleTargetCloser [this _associatedAdvancedRTSGameLayer _waypointBehaviorBase _layerInterface _anotherTargetDistance]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
        (:jm_append _stringBuffer (:jm_getCurrentTargetingStateString _waypointBehaviorBase))
        (:jm_append _stringBuffer (this :f_ENEMY_POSSIBLE_TARGET))
        (:jm_append _stringBuffer (:jm_getName _layerInterface))
        (:jm_append _stringBuffer " anotherTargetDistance: ")
        (:jm_appendint _stringBuffer _anotherTargetDistance)
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: processPossibleTarget3")))
    
(set jm_setTarget (fn jm_setTarget [this _associatedAdvancedRTSGameLayer _waypointBehaviorBase _layerInterface _anotherTargetDistance]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
        (:jm_append _stringBuffer (:jm_getName _waypointBehaviorBase))
        (:jm_append _stringBuffer " targeting: ")
        (:jm_append _stringBuffer (:jm_getName _layerInterface))
        (:jm_append _stringBuffer " at: ")
        (:jm_appendint _stringBuffer _anotherTargetDistance)
        (:jm_append _stringBuffer " instead of: ")
        (:jm_append _stringBuffer (:jm_getCurrentTargetingStateString _waypointBehaviorBase))
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: setTarget")))
    
(set jm_setTargetPath (fn jm_setTargetPath [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) "Target Destroyed" this "selected: setTargetPath")))
    
(set jm_setTargetPathIgnoreNewPath (fn jm_setTargetPathIgnoreNewPath [this _associatedAdvancedRTSGameLayer _waypointBehaviorBase]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer " Set Path To Target: ")
        (:jm_append _stringBuffer (JR/className (:jm_getCurrentTargetLayerInterface _waypointBehaviorBase)))
        (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
        (:jm_append _stringBuffer (:jm_toString_1 (this :f_stringUtil) (:jm_getCurrentTargetLayerInterface _waypointBehaviorBase)))
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: setTargetPath")))
    
(set jm_processWaypoint (fn jm_processWaypoint [this _associatedAdvancedRTSGameLayer _waypointBehaviorBase _targetLayer _size]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer " Size: ")
        (:jm_appendint _stringBuffer _size)
        (:jm_append _stringBuffer " Waypoint: ")
        (:jm_append _stringBuffer (:jm_getName _targetLayer))
        (:jm_append _stringBuffer " Target: ")
        (:jm_append _stringBuffer (:jm_toString_1 (this :f_stringUtil) (:jm_getCurrentTargetLayerInterface _waypointBehaviorBase)))
        (:jm_append _stringBuffer " isTrackingWaypoint: ")
        (:jm_appendboolean _stringBuffer (:jm_isTrackingWaypoint _waypointBehaviorBase))
        (:jm_append _stringBuffer " WaypointOverridesAttacking: ")
        (:jm_appendboolean _stringBuffer (:jm_isWaypointOverridesAttacking _waypointBehaviorBase))
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: processWaypoint")))
    
(set jm_processWaypointTracked (fn jm_processWaypointTracked [this _associatedAdvancedRTSGameLayer _waypointBehaviorBase]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer " currentPathGeographicMapCellPosition: ")
        (:jm_append _stringBuffer (:jm_toString_1 (this :f_stringUtil) (:jm_getCurrentPathGeographicMapCellPosition _waypointBehaviorBase)))
        (:jm_append _stringBuffer " nextUnvisitedPathGeographicMapCellPosition: ")
        (:jm_append _stringBuffer (:jm_toString_1 (this :f_stringUtil) (:jm_getNextUnvisitedPathGeographicMapCellPosition _waypointBehaviorBase)))
        (:jm_append _stringBuffer " Tracked: ")
        (:jm_append _stringBuffer (:jm_toString_1 (this :f_stringUtil) (JR/className (:jm_getCurrentGeographicMapCellHistory _waypointBehaviorBase))))
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: processWaypoint")))
    
(set jm_processWaypointTrackedVisit (fn jm_processWaypointTrackedVisit [this _associatedAdvancedRTSGameLayer _geographicMapCellPosition]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer " Visited: ")
        (:jm_append _stringBuffer (:jm_toString_1 (this :f_stringUtil) _geographicMapCellPosition))
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: processWaypoint")))
    
(set jm_processWaypointTrackedWithoutProgress (fn jm_processWaypointTrackedWithoutProgress [this _associatedAdvancedRTSGameLayer _reason]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) _reason)) this "turnTo")))
    
(set jm_wander (fn jm_wander [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) (:jm_getName _associatedAdvancedRTSGameLayer) this "wander")))
    
(set jm_targetDestroyed (fn jm_targetDestroyed [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " Target Destroyed")) this "selected: processTargeting")))
    
(set jm_processTargeting (fn jm_processTargeting [this _associatedAdvancedRTSGameLayer _dx _dy]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
        (:jm_append _stringBuffer ((this :f_positionStrings) :f_DX_LABEL))
        (:jm_appendint _stringBuffer _dx)
        (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
        (:jm_append _stringBuffer ((this :f_positionStrings) :f_DY_LABEL))
        (:jm_appendint _stringBuffer _dy)
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: processTargeting")))
    
(set jm_processTargetingNonWayPoint (fn jm_processTargetingNonWayPoint [this _associatedAdvancedRTSGameLayer _dx _dy]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer " Targeting Non Waypoint ")
        (:jm_append _stringBuffer ((this :f_positionStrings) :f_DX_LABEL))
        (:jm_appendint _stringBuffer _dx)
        (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
        (:jm_append _stringBuffer ((this :f_positionStrings) :f_DY_LABEL))
        (:jm_appendint _stringBuffer _dy)
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: processTargeting")))
    
(set jm_removeWaypoint (fn jm_removeWaypoint [this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _waypointLayer _reason]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
        (:jm_append _stringBuffer (:jm_getName _unitWaypointBehavior2))
        (:jm_append _stringBuffer " remove: ")
        (:jm_append _stringBuffer (:jm_getName _waypointLayer))
        (:jm_append _stringBuffer " because: ")
        (:jm_append _stringBuffer _reason)
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: removeWaypoint")))
    
(set jm_removeWaypointList (fn jm_removeWaypointList [this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _list]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
        (:jm_append _stringBuffer (:jm_getName _unitWaypointBehavior2))
        (:jm_append _stringBuffer " Waypoints: ")
        (:jm_append _stringBuffer (:jm_toString_1 (this :f_stringUtil) _list))
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: removeWaypoint")))
    
(set jm_removeWaypointClear (fn jm_removeWaypointClear [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " Clearing removed waypoint")) this "selected: removeWaypoint")))
    
(set jm_clearTarget (fn jm_clearTarget [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " Cleared Target")) this "selected: clearTarget")))
    
(set jm_addWaypointFromUser (fn jm_addWaypointFromUser [this _associatedAdvancedRTSGameLayer _advancedRTSGameLayer]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer " Adding Waypoint to Selected: ")
        (:jm_append _stringBuffer (:jm_getName _advancedRTSGameLayer))
        (if (not (nil? (:jm_getParentLayer _advancedRTSGameLayer)))
            (do
            (:jm_append _stringBuffer " With Parent: ")
            (:jm_append _stringBuffer (JR/className (:jm_getParentLayer _advancedRTSGameLayer)))))
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: onWaypointEvent")))
    
(set jm_targetMovedSoRetarget (fn jm_targetMovedSoRetarget [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " - target moved so retargeting")) this "turnTo")))

(set jproto (table/setproto @{:jm_initRange jm_initRange :jm_processPossibleTarget jm_processPossibleTarget :jm_processSetTarget jm_processSetTarget :jm_processPossibleTargetCloser jm_processPossibleTargetCloser :jm_setTarget jm_setTarget :jm_setTargetPath jm_setTargetPath :jm_setTargetPathIgnoreNewPath jm_setTargetPathIgnoreNewPath :jm_processWaypoint jm_processWaypoint :jm_processWaypointTracked jm_processWaypointTracked :jm_processWaypointTrackedVisit jm_processWaypointTrackedVisit :jm_processWaypointTrackedWithoutProgress jm_processWaypointTrackedWithoutProgress :jm_wander jm_wander :jm_targetDestroyed jm_targetDestroyed :jm_processTargeting jm_processTargeting :jm_processTargetingNonWayPoint jm_processTargetingNonWayPoint :jm_removeWaypoint jm_removeWaypoint :jm_removeWaypointList jm_removeWaypointList :jm_removeWaypointClear jm_removeWaypointClear :jm_clearTarget jm_clearTarget :jm_addWaypointFromUser jm_addWaypointFromUser :jm_targetMovedSoRetarget jm_targetMovedSoRetarget} Waypoint2LogHelper/jproto))


