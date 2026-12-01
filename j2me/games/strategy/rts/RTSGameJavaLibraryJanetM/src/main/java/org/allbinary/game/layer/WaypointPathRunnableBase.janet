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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LayerDistanceUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/math/LayerDistanceUtil" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Thread :as Thread)
(defn- NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER [& args] (JR/call jfile "./NullPathFindingLayer" "jstatic_NULL_PATH_FINDING_LAYER" args))

# Java class WaypointPathRunnableBase
(var jproto nil)
(var jnew_0 nil)
(var jm_isRunning nil)
(var jm_setRunning nil)
(var jm_setThread nil)
(var jm_setTargetLayer nil)
(var jm_setPriority nil)
(var jm_getTargetLayer nil)
(var jm_setUnitLayer nil)
(var jm_getPriority nil)
(var jm_isDone nil)
(var jm_run nil)
(var jm_reset nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "WaypointPathRunnableBase" :f_layerDistanceUtil nil :f_pathFindingLayer nil :f_targetPathFindingLayer nil :f_priorityP 0 :f_runningP false} jproto))
    (put this :f_layerDistanceUtil (LayerDistanceUtil/jm_getInstance))
    (put this :f_pathFindingLayer (NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER))
    (put this :f_targetPathFindingLayer (NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER))
    (put this :f_priorityP (Integer/jstatic_MAX_VALUE))
    
    this))

    
(set jm_isRunning (fn jm_isRunning [this]
    (label jreturn
        (return jreturn (this :f_runningP)))))
    
(set jm_setRunning (fn jm_setRunning [this _isRunning]
        (set (this :f_runningP) _isRunning)))
    
(set jm_setThread (fn jm_setThread [this _thread]
    nil))
    
(set jm_setTargetLayer (fn jm_setTargetLayer [this _waypointLayer]
        (set (this :f_targetPathFindingLayer) _waypointLayer)
        (:jm_setPriority this)))
    
(set jm_setPriority (fn jm_setPriority [this]
        (var _pathFindingLayer (this :f_pathFindingLayer))
        (var _targetLayer (this :f_targetPathFindingLayer))
        (if (not (nil? _targetLayer))
            (do
            (var _distance (:jm_getDistance (this :f_layerDistanceUtil) _targetLayer _pathFindingLayer))
            (var _distanceCategory (JR/idiv _distance 70))
            (set (this :f_priorityP) _distanceCategory)))))
    
(set jm_getTargetLayer (fn jm_getTargetLayer [this]
    (label jreturn
        (return jreturn (this :f_targetPathFindingLayer)))))
    
(set jm_setUnitLayer (fn jm_setUnitLayer [this _unitLayer]
        (set (this :f_pathFindingLayer) _unitLayer)))
    
(set jm_getPriority (fn jm_getPriority [this]
    (label jreturn
        (return jreturn (this :f_priorityP)))))
    
(set jm_isDone (fn jm_isDone [this]
    (label jreturn
        (return jreturn true))))
    
(set jm_run (fn jm_run [this]
    nil))
    
(set jm_reset (fn jm_reset [this]
    nil))

(set jproto @{:jm_isRunning jm_isRunning :jm_setRunning jm_setRunning :jm_setThread jm_setThread :jm_setTargetLayer jm_setTargetLayer :jm_setPriority jm_setPriority :jm_getTargetLayer jm_getTargetLayer :jm_setUnitLayer jm_setUnitLayer :jm_getPriority jm_getPriority :jm_isDone jm_isDone :jm_run jm_run :jm_reset jm_reset})


