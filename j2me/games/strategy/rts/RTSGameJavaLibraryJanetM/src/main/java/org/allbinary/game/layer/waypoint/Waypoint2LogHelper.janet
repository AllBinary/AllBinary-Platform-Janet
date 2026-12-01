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

# Java class Waypoint2LogHelper
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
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

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "Waypoint2LogHelper"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_initRange (fn jm_initRange [this _associatedAdvancedRTSGameLayer _closeRange _sensorRange]
    nil))
    
(set jm_processPossibleTarget (fn jm_processPossibleTarget [this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _layerInterface _anotherTargetDistance _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed]
    nil))
    
(set jm_processSetTarget (fn jm_processSetTarget [this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _layerInterface _anotherTargetDistance]
    nil))
    
(set jm_processPossibleTargetCloser (fn jm_processPossibleTargetCloser [this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _layerInterface _anotherTargetDistance]
    nil))
    
(set jm_setTarget (fn jm_setTarget [this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _layerInterface _anotherTargetDistance]
    nil))
    
(set jm_setTargetPath (fn jm_setTargetPath [this _associatedAdvancedRTSGameLayer]
    nil))
    
(set jm_setTargetPathIgnoreNewPath (fn jm_setTargetPathIgnoreNewPath [this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2]
    nil))
    
(set jm_processWaypoint (fn jm_processWaypoint [this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _targetLayer _size]
    nil))
    
(set jm_processWaypointTracked (fn jm_processWaypointTracked [this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2]
    nil))
    
(set jm_processWaypointTrackedVisit (fn jm_processWaypointTrackedVisit [this _associatedAdvancedRTSGameLayer _geographicMapCellPosition]
    nil))
    
(set jm_processWaypointTrackedWithoutProgress (fn jm_processWaypointTrackedWithoutProgress [this _associatedAdvancedRTSGameLayer _reason]
    nil))
    
(set jm_wander (fn jm_wander [this _associatedAdvancedRTSGameLayer]
    nil))
    
(set jm_targetDestroyed (fn jm_targetDestroyed [this _associatedAdvancedRTSGameLayer]
    nil))
    
(set jm_processTargeting (fn jm_processTargeting [this _associatedAdvancedRTSGameLayer _dx _dy]
    nil))
    
(set jm_processTargetingNonWayPoint (fn jm_processTargetingNonWayPoint [this _associatedAdvancedRTSGameLayer _dx _dy]
    nil))
    
(set jm_removeWaypoint (fn jm_removeWaypoint [this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _waypointLayer _reason]
    nil))
    
(set jm_removeWaypointList (fn jm_removeWaypointList [this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _list]
    nil))
    
(set jm_removeWaypointClear (fn jm_removeWaypointClear [this _associatedAdvancedRTSGameLayer]
    nil))
    
(set jm_clearTarget (fn jm_clearTarget [this _associatedAdvancedRTSGameLayer]
    nil))
    
(set jm_addWaypointFromUser (fn jm_addWaypointFromUser [this _associatedAdvancedRTSGameLayer _advancedRTSGameLayer]
    nil))
    
(set jm_targetMovedSoRetarget (fn jm_targetMovedSoRetarget [this _associatedAdvancedRTSGameLayer]
    nil))

(set jproto @{:jm_initRange jm_initRange :jm_processPossibleTarget jm_processPossibleTarget :jm_processSetTarget jm_processSetTarget :jm_processPossibleTargetCloser jm_processPossibleTargetCloser :jm_setTarget jm_setTarget :jm_setTargetPath jm_setTargetPath :jm_setTargetPathIgnoreNewPath jm_setTargetPathIgnoreNewPath :jm_processWaypoint jm_processWaypoint :jm_processWaypointTracked jm_processWaypointTracked :jm_processWaypointTrackedVisit jm_processWaypointTrackedVisit :jm_processWaypointTrackedWithoutProgress jm_processWaypointTrackedWithoutProgress :jm_wander jm_wander :jm_targetDestroyed jm_targetDestroyed :jm_processTargeting jm_processTargeting :jm_processTargetingNonWayPoint jm_processTargetingNonWayPoint :jm_removeWaypoint jm_removeWaypoint :jm_removeWaypointList jm_removeWaypointList :jm_removeWaypointClear jm_removeWaypointClear :jm_clearTarget jm_clearTarget :jm_addWaypointFromUser jm_addWaypointFromUser :jm_targetMovedSoRetarget jm_targetMovedSoRetarget})


