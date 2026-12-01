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

# Java class WaypointLogHelper
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_onWaypointEvent nil)
(var jm_addWaypointFromBuilding nil)
(var jm_addWaypointFromBuildingList nil)
(var jm_insertWaypoint nil)
(var jm_insertWaypointList nil)
(var jm_setRandomGeographicMapCellHistoryList nil)
(var jm_moveAwayFromBuilding nil)
(var jm_needToMove nil)
(var jm_setRandomGeographicMapCellHistory nil)
(var jm_setCurrentPathGeographicMapCellPosition nil)
(var jm_setNextUnvisitedPathGeographicMapCellPosition nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "WaypointLogHelper"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_onWaypointEvent (fn jm_onWaypointEvent [this _associatedAdvancedRTSGameLayer _advancedRTSGameLayer]
    nil))
    
(set jm_addWaypointFromBuilding (fn jm_addWaypointFromBuilding [this _associatedAdvancedRTSGameLayer _advancedRTSGameLayer]
    nil))
    
(set jm_addWaypointFromBuildingList (fn jm_addWaypointFromBuildingList [this _associatedAdvancedRTSGameLayer _advancedRTSGameLayer _list]
    nil))
    
(set jm_insertWaypoint (fn jm_insertWaypoint [this _associatedAdvancedRTSGameLayer _index _rtsLayer _waypointName]
    nil))
    
(set jm_insertWaypointList (fn jm_insertWaypointList [this _associatedAdvancedRTSGameLayer _index _rtsLayer _waypointName _list]
    nil))
    
(set jm_setRandomGeographicMapCellHistoryList (fn jm_setRandomGeographicMapCellHistoryList [this _associatedAdvancedRTSGameLayer _pathsList]
    nil))
    
(set jm_moveAwayFromBuilding (fn jm_moveAwayFromBuilding [this _associatedAdvancedRTSGameLayer]
    nil))
    
(set jm_needToMove (fn jm_needToMove [this _associatedAdvancedRTSGameLayer _unitWaypointBehavior]
    nil))
    
(set jm_setRandomGeographicMapCellHistory (fn jm_setRandomGeographicMapCellHistory [this _associatedAdvancedRTSGameLayer]
    nil))
    
(set jm_setCurrentPathGeographicMapCellPosition (fn jm_setCurrentPathGeographicMapCellPosition [this _associatedAdvancedRTSGameLayer _existingCurrentPathGeographicMapCellPosition _currentPathGeographicMapCellPosition]
    nil))
    
(set jm_setNextUnvisitedPathGeographicMapCellPosition (fn jm_setNextUnvisitedPathGeographicMapCellPosition [this _associatedAdvancedRTSGameLayer _existingNextUnvisitedPathGeographicMapCellPosition _nextUnvisitedPathGeographicMapCellPosition]
    nil))

(set jproto @{:jm_onWaypointEvent jm_onWaypointEvent :jm_addWaypointFromBuilding jm_addWaypointFromBuilding :jm_addWaypointFromBuildingList jm_addWaypointFromBuildingList :jm_insertWaypoint jm_insertWaypoint :jm_insertWaypointList jm_insertWaypointList :jm_setRandomGeographicMapCellHistoryList jm_setRandomGeographicMapCellHistoryList :jm_moveAwayFromBuilding jm_moveAwayFromBuilding :jm_needToMove jm_needToMove :jm_setRandomGeographicMapCellHistory jm_setRandomGeographicMapCellHistory :jm_setCurrentPathGeographicMapCellPosition jm_setCurrentPathGeographicMapCellPosition :jm_setNextUnvisitedPathGeographicMapCellPosition jm_setNextUnvisitedPathGeographicMapCellPosition})


