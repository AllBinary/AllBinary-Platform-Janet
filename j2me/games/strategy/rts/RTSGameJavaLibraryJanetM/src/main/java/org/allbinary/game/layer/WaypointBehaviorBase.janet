# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- WaypointBase/jstatic_NULL_WAYPOINT_BASE [& args] (JR/call jfile "../../../../org/allbinary/game/layer/waypoint/WaypointBase" "jstatic_NULL_WAYPOINT_BASE" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- BasicArrayListS/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListS" "jnew_1" args))

# Java class WaypointBehaviorBase
(var jproto nil)
(var jnew_0 nil)
(var jm_getName nil)
(var jm_isRunning nil)
(var jm_processTick nil)
(var jm_getOwnedWaypointList nil)
(var jm_getWaypoint nil)
(var jm_setWaypoint nil)
(var jm_getSteeringVisitorList nil)
(var jm_getMovementLogicAsString nil)
(var jm_isWaypointListEmptyOrOnlyTargets nil)
(var jm_isInSensorRange nil)
(var jm_getCurrentTargetLayerInterface nil)
(var jm_getCurrentTargetingStateString nil)
(var jm_isTrackingWaypoint nil)
(var jm_getCurrentPathGeographicMapCellPosition nil)
(var jm_getCurrentGeographicMapCellHistory nil)
(var jm_isWaypointOverridesAttacking nil)
(var jm_getNextUnvisitedPathGeographicMapCellPosition nil)
(var jm_needToMove nil)
(var jm_setWaypointPathsList nil)
(var jm_getWaypointPathsList nil)
(var jm_setTarget nil)
(var jm_setTargetWithDistance nil)
(var jm_clearTarget nil)
(var jm_updatePathOnTargetMove nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "WaypointBehaviorBase" :f_ownedWaypointList nil :f_waypointOverridesAttacking false :f_waypoint nil :f_steeringVisitorList nil} jproto))
    
    (put this :f_waypointOverridesAttacking true)
    (put this :f_waypoint (WaypointBase/jstatic_NULL_WAYPOINT_BASE))
    (put this :f_steeringVisitorList (BasicArrayListD/jnew_0))
        (set (this :f_ownedWaypointList) (BasicArrayListS/jnew_1 1))
    this))
    
(set jm_getName (fn jm_getName [this]
    (label jreturn
        (return jreturn (JR/className this)))))
    
(set jm_isRunning (fn jm_isRunning [this]
    (label jreturn
        (return jreturn false))))
    
(set jm_processTick (fn jm_processTick [this _allBinaryLayerManager]
    nil))
    
(set jm_getOwnedWaypointList (fn jm_getOwnedWaypointList [this]
    (label jreturn
        (return jreturn (this :f_ownedWaypointList)))))
    
(set jm_getWaypoint (fn jm_getWaypoint [this]
    (label jreturn
        (return jreturn (this :f_waypoint)))))
    
(set jm_setWaypoint (fn jm_setWaypoint [this _waypoint]
        (set (this :f_waypoint) _waypoint)))
    
(set jm_getSteeringVisitorList (fn jm_getSteeringVisitorList [this]
    (label jreturn
        (return jreturn (this :f_steeringVisitorList)))))
    
(set jm_getMovementLogicAsString (fn jm_getMovementLogicAsString [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_isWaypointListEmptyOrOnlyTargets (fn jm_isWaypointListEmptyOrOnlyTargets [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_isInSensorRange (fn jm_isInSensorRange [this _layerInterface _targetDistance]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getCurrentTargetLayerInterface (fn jm_getCurrentTargetLayerInterface [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getCurrentTargetingStateString (fn jm_getCurrentTargetingStateString [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_isTrackingWaypoint (fn jm_isTrackingWaypoint [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getCurrentPathGeographicMapCellPosition (fn jm_getCurrentPathGeographicMapCellPosition [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getCurrentGeographicMapCellHistory (fn jm_getCurrentGeographicMapCellHistory [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_isWaypointOverridesAttacking (fn jm_isWaypointOverridesAttacking [this]
    (label jreturn
        (return jreturn (this :f_waypointOverridesAttacking)))))
    
(set jm_getNextUnvisitedPathGeographicMapCellPosition (fn jm_getNextUnvisitedPathGeographicMapCellPosition [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_needToMove (fn jm_needToMove [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_setWaypointPathsList (fn jm_setWaypointPathsList [this _waypointPathsList]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getWaypointPathsList (fn jm_getWaypointPathsList [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_setTarget (fn jm_setTarget [this _layerInterface]
        (error (JR/newException "RuntimeException"))))
    
(set jm_setTargetWithDistance (fn jm_setTargetWithDistance [this _layerInterface _anotherTargetDistance]
        (error (JR/newException "RuntimeException"))))
    
(set jm_clearTarget (fn jm_clearTarget [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_updatePathOnTargetMove (fn jm_updatePathOnTargetMove [this _reason]
    nil))

(set jproto @{:jm_getName jm_getName :jm_isRunning jm_isRunning :jm_processTick jm_processTick :jm_getOwnedWaypointList jm_getOwnedWaypointList :jm_getWaypoint jm_getWaypoint :jm_setWaypoint jm_setWaypoint :jm_getSteeringVisitorList jm_getSteeringVisitorList :jm_getMovementLogicAsString jm_getMovementLogicAsString :jm_isWaypointListEmptyOrOnlyTargets jm_isWaypointListEmptyOrOnlyTargets :jm_isInSensorRange jm_isInSensorRange :jm_getCurrentTargetLayerInterface jm_getCurrentTargetLayerInterface :jm_getCurrentTargetingStateString jm_getCurrentTargetingStateString :jm_isTrackingWaypoint jm_isTrackingWaypoint :jm_getCurrentPathGeographicMapCellPosition jm_getCurrentPathGeographicMapCellPosition :jm_getCurrentGeographicMapCellHistory jm_getCurrentGeographicMapCellHistory :jm_isWaypointOverridesAttacking jm_isWaypointOverridesAttacking :jm_getNextUnvisitedPathGeographicMapCellPosition jm_getNextUnvisitedPathGeographicMapCellPosition :jm_needToMove jm_needToMove :jm_setWaypointPathsList jm_setWaypointPathsList :jm_getWaypointPathsList jm_getWaypointPathsList :jm_setTarget jm_setTarget :jm_setTargetWithDistance jm_setTargetWithDistance :jm_clearTarget jm_clearTarget :jm_updatePathOnTargetMove jm_updatePathOnTargetMove})


