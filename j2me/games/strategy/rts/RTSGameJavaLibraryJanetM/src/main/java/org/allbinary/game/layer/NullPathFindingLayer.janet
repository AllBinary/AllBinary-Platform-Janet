# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

# Java class NullPathFindingLayer
(var jproto nil)
(var jcell_NULL_PATH_FINDING_LAYER :jnone)
(var jstatic_NULL_PATH_FINDING_LAYER nil)
(var jsetstatic_NULL_PATH_FINDING_LAYER nil)
(var jnew_0 nil)
(var jm_getName nil)
(var jm_getEndGeographicMapCellPositionList nil)
(var jm_shouldHandleStartSameAsEnd nil)
(var jm_getGeographicMapCellPositionArea nil)
(var jm_getHudPaintable nil)
(var jm_handleCost nil)
(var jm_getParentLayer nil)
(var jm_getRTSLayer2LogHelper nil)
(var jm_setTarget nil)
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
(var jm_getGroupInterface nil)
(var jm_isDestroyed nil)
(var jm_getSourceId nil)

(set jstatic_NULL_PATH_FINDING_LAYER (fn jstatic_NULL_PATH_FINDING_LAYER []
  (when (= jcell_NULL_PATH_FINDING_LAYER :jnone) (set jcell_NULL_PATH_FINDING_LAYER (jnew_0)))
  jcell_NULL_PATH_FINDING_LAYER))
(set jsetstatic_NULL_PATH_FINDING_LAYER (fn jsetstatic_NULL_PATH_FINDING_LAYER [value] (set jcell_NULL_PATH_FINDING_LAYER value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "NullPathFindingLayer"} jproto))
    this))

    
(set jm_getName (fn jm_getName [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getEndGeographicMapCellPositionList (fn jm_getEndGeographicMapCellPositionList [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_shouldHandleStartSameAsEnd (fn jm_shouldHandleStartSameAsEnd [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getGeographicMapCellPositionArea (fn jm_getGeographicMapCellPositionArea [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getHudPaintable (fn jm_getHudPaintable [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_handleCost (fn jm_handleCost [this _ownerLayer]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getParentLayer (fn jm_getParentLayer [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getRTSLayer2LogHelper (fn jm_getRTSLayer2LogHelper [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_setTarget (fn jm_setTarget [this _targetGameLayer]
        (error (JR/newException "RuntimeException"))))
    
(set jm_init (fn jm_init [this _geographicMapCellHistory _geographicMapCellPositionBasicArrayList]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getMoveOutOfBuildAreaPath (fn jm_getMoveOutOfBuildAreaPath [this _geographicMapCellPosition]
        (error (JR/newException "RuntimeException"))))
    
(set jm_setClosestGeographicMapCellHistory (fn jm_setClosestGeographicMapCellHistory [this _pathsList]
        (error (JR/newException "RuntimeException"))))
    
(set jm_teleportTo (fn jm_teleportTo [this _geographicMapCellPosition]
        (error (JR/newException "RuntimeException"))))
    
(set jm_setLoad (fn jm_setLoad [this _resource]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getSurroundingGeographicMapCellPositionList (fn jm_getSurroundingGeographicMapCellPositionList [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_isSelected (fn jm_isSelected [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_shouldAddWaypointFromBuilding (fn jm_shouldAddWaypointFromBuilding [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_isShowMoreCaptionStates (fn jm_isShowMoreCaptionStates [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_trackTo (fn jm_trackTo [this _reason]
        (error (JR/newException "RuntimeException"))))
    
(set jm_trackToDXY (fn jm_trackToDXY [this _dx _dy]
        (error (JR/newException "RuntimeException"))))
    
(set jm_buildingChase (fn jm_buildingChase [this _allbinaryLayer _cellPosition]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getTrackingEvent (fn jm_getTrackingEvent [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_allStop (fn jm_allStop [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_isWaypointListEmptyOrOnlyTargets (fn jm_isWaypointListEmptyOrOnlyTargets [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getCurrentGeographicMapCellPosition (fn jm_getCurrentGeographicMapCellPosition [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getTopLeftGeographicMapCellPosition (fn jm_getTopLeftGeographicMapCellPosition [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getCaptionAnimationHelper (fn jm_getCaptionAnimationHelper [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getWaypointBehavior (fn jm_getWaypointBehavior [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getWaypointLogHelper (fn jm_getWaypointLogHelper [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getWaypoint2LogHelper (fn jm_getWaypoint2LogHelper [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getWaypointRunnableLogHelper (fn jm_getWaypointRunnableLogHelper [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getGroupInterface (fn jm_getGroupInterface [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_isDestroyed (fn jm_isDestroyed [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getSourceId (fn jm_getSourceId [this]
        (error (JR/newException "RuntimeException"))))

(set jproto @{:jm_getName jm_getName :jm_getEndGeographicMapCellPositionList jm_getEndGeographicMapCellPositionList :jm_shouldHandleStartSameAsEnd jm_shouldHandleStartSameAsEnd :jm_getGeographicMapCellPositionArea jm_getGeographicMapCellPositionArea :jm_getHudPaintable jm_getHudPaintable :jm_handleCost jm_handleCost :jm_getParentLayer jm_getParentLayer :jm_getRTSLayer2LogHelper jm_getRTSLayer2LogHelper :jm_setTarget jm_setTarget :jm_init jm_init :jm_getMoveOutOfBuildAreaPath jm_getMoveOutOfBuildAreaPath :jm_setClosestGeographicMapCellHistory jm_setClosestGeographicMapCellHistory :jm_teleportTo jm_teleportTo :jm_setLoad jm_setLoad :jm_getSurroundingGeographicMapCellPositionList jm_getSurroundingGeographicMapCellPositionList :jm_isSelected jm_isSelected :jm_shouldAddWaypointFromBuilding jm_shouldAddWaypointFromBuilding :jm_isShowMoreCaptionStates jm_isShowMoreCaptionStates :jm_trackTo jm_trackTo :jm_trackToDXY jm_trackToDXY :jm_buildingChase jm_buildingChase :jm_getTrackingEvent jm_getTrackingEvent :jm_allStop jm_allStop :jm_isWaypointListEmptyOrOnlyTargets jm_isWaypointListEmptyOrOnlyTargets :jm_getCurrentGeographicMapCellPosition jm_getCurrentGeographicMapCellPosition :jm_getTopLeftGeographicMapCellPosition jm_getTopLeftGeographicMapCellPosition :jm_getCaptionAnimationHelper jm_getCaptionAnimationHelper :jm_getWaypointBehavior jm_getWaypointBehavior :jm_getWaypointLogHelper jm_getWaypointLogHelper :jm_getWaypoint2LogHelper jm_getWaypoint2LogHelper :jm_getWaypointRunnableLogHelper jm_getWaypointRunnableLogHelper :jm_getGroupInterface jm_getGroupInterface :jm_isDestroyed jm_isDestroyed :jm_getSourceId jm_getSourceId})


