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

# Java class WaypointLayerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_getMoveOutOfBuildAreaPath nil)
(var jm_setClosestGeographicMapCellHistory nil)
(var jm_teleportTo nil)
(var jm_setLoad nil)
(var jm_getSurroundingGeographicMapCellPositionList nil)
(var jm_isSelected nil)
(var jm_shouldAddWaypointFromBuilding nil)
(var jm_isShowMoreCaptionStates nil)
(var jm_trackTo nil)
(var jm_trackToDXY nil)
(var jm_buildingChase nil)
(var jm_getTrackingEvent nil)
(var jm_allStop nil)
(var jm_isWaypointListEmptyOrOnlyTargets nil)
(var jm_getCurrentGeographicMapCellPosition nil)
(var jm_getTopLeftGeographicMapCellPosition nil)
(var jm_getCaptionAnimationHelper nil)
(var jm_getWaypointBehavior nil)
(var jm_getWaypointLogHelper nil)
(var jm_getWaypoint2LogHelper nil)
(var jm_getWaypointRunnableLogHelper nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "WaypointLayerInterface"} jproto))
    this))

    
(set jm_init (fn jm_init [this _geographicMapCellHistory _geographicMapCellPositionBasicArrayList]
    (error (JR/newException "AbstractMethodError" "init"))))
    
(set jm_getMoveOutOfBuildAreaPath (fn jm_getMoveOutOfBuildAreaPath [this _geographicMapCellPosition]
    (error (JR/newException "AbstractMethodError" "getMoveOutOfBuildAreaPath"))))
    
(set jm_setClosestGeographicMapCellHistory (fn jm_setClosestGeographicMapCellHistory [this _pathsList]
    (error (JR/newException "AbstractMethodError" "setClosestGeographicMapCellHistory"))))
    
(set jm_teleportTo (fn jm_teleportTo [this _geographicMapCellPosition]
    (error (JR/newException "AbstractMethodError" "teleportTo"))))
    
(set jm_setLoad (fn jm_setLoad [this _resource]
    (error (JR/newException "AbstractMethodError" "setLoad"))))
    
(set jm_getSurroundingGeographicMapCellPositionList (fn jm_getSurroundingGeographicMapCellPositionList [this]
    (error (JR/newException "AbstractMethodError" "getSurroundingGeographicMapCellPositionList"))))
    
(set jm_isSelected (fn jm_isSelected [this]
    (error (JR/newException "AbstractMethodError" "isSelected"))))
    
(set jm_shouldAddWaypointFromBuilding (fn jm_shouldAddWaypointFromBuilding [this]
    (error (JR/newException "AbstractMethodError" "shouldAddWaypointFromBuilding"))))
    
(set jm_isShowMoreCaptionStates (fn jm_isShowMoreCaptionStates [this]
    (error (JR/newException "AbstractMethodError" "isShowMoreCaptionStates"))))
    
(set jm_trackTo (fn jm_trackTo [this _reason]
    (error (JR/newException "AbstractMethodError" "trackTo"))))
    
(set jm_trackToDXY (fn jm_trackToDXY [this _dx _dy]
    (error (JR/newException "AbstractMethodError" "trackToDXY"))))
    
(set jm_buildingChase (fn jm_buildingChase [this _allbinaryLayer _cellPosition]
    (error (JR/newException "AbstractMethodError" "buildingChase"))))
    
(set jm_getTrackingEvent (fn jm_getTrackingEvent [this]
    (error (JR/newException "AbstractMethodError" "getTrackingEvent"))))
    
(set jm_allStop (fn jm_allStop [this]
    (error (JR/newException "AbstractMethodError" "allStop"))))
    
(set jm_isWaypointListEmptyOrOnlyTargets (fn jm_isWaypointListEmptyOrOnlyTargets [this]
    (error (JR/newException "AbstractMethodError" "isWaypointListEmptyOrOnlyTargets"))))
    
(set jm_getCurrentGeographicMapCellPosition (fn jm_getCurrentGeographicMapCellPosition [this]
    (error (JR/newException "AbstractMethodError" "getCurrentGeographicMapCellPosition"))))
    
(set jm_getTopLeftGeographicMapCellPosition (fn jm_getTopLeftGeographicMapCellPosition [this]
    (error (JR/newException "AbstractMethodError" "getTopLeftGeographicMapCellPosition"))))
    
(set jm_getCaptionAnimationHelper (fn jm_getCaptionAnimationHelper [this]
    (error (JR/newException "AbstractMethodError" "getCaptionAnimationHelper"))))
    
(set jm_getWaypointBehavior (fn jm_getWaypointBehavior [this]
    (error (JR/newException "AbstractMethodError" "getWaypointBehavior"))))
    
(set jm_getWaypointLogHelper (fn jm_getWaypointLogHelper [this]
    (error (JR/newException "AbstractMethodError" "getWaypointLogHelper"))))
    
(set jm_getWaypoint2LogHelper (fn jm_getWaypoint2LogHelper [this]
    (error (JR/newException "AbstractMethodError" "getWaypoint2LogHelper"))))
    
(set jm_getWaypointRunnableLogHelper (fn jm_getWaypointRunnableLogHelper [this]
    (error (JR/newException "AbstractMethodError" "getWaypointRunnableLogHelper"))))

(set jproto @{:jm_init jm_init :jm_getMoveOutOfBuildAreaPath jm_getMoveOutOfBuildAreaPath :jm_setClosestGeographicMapCellHistory jm_setClosestGeographicMapCellHistory :jm_teleportTo jm_teleportTo :jm_setLoad jm_setLoad :jm_getSurroundingGeographicMapCellPositionList jm_getSurroundingGeographicMapCellPositionList :jm_isSelected jm_isSelected :jm_shouldAddWaypointFromBuilding jm_shouldAddWaypointFromBuilding :jm_isShowMoreCaptionStates jm_isShowMoreCaptionStates :jm_trackTo jm_trackTo :jm_trackToDXY jm_trackToDXY :jm_buildingChase jm_buildingChase :jm_getTrackingEvent jm_getTrackingEvent :jm_allStop jm_allStop :jm_isWaypointListEmptyOrOnlyTargets jm_isWaypointListEmptyOrOnlyTargets :jm_getCurrentGeographicMapCellPosition jm_getCurrentGeographicMapCellPosition :jm_getTopLeftGeographicMapCellPosition jm_getTopLeftGeographicMapCellPosition :jm_getCaptionAnimationHelper jm_getCaptionAnimationHelper :jm_getWaypointBehavior jm_getWaypointBehavior :jm_getWaypointLogHelper jm_getWaypointLogHelper :jm_getWaypoint2LogHelper jm_getWaypoint2LogHelper :jm_getWaypointRunnableLogHelper jm_getWaypointRunnableLogHelper})


