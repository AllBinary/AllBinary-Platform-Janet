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
(defn- AllBinaryGameLayerManager/jm_getNullInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" "jm_getNullInstance" args))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- EventStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/util/event/EventStrings" "jm_getInstance" args))
(defn- NoSound/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/NoSound" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))

# Java class WaypointBase
(var jproto nil)
(var jcell_NULL_WAYPOINT_BASE :jnone)
(var jstatic_NULL_WAYPOINT_BASE nil)
(var jsetstatic_NULL_WAYPOINT_BASE nil)
(var jnew_1 nil)
(var jm_getSound nil)
(var jm_setAllBinaryGameLayerManager nil)
(var jm_getConnectedWaypointList nil)
(var jm_onEvent nil)
(var jm_getPathFindingInfo nil)
(var jm_getPathsList nil)
(var jm_getPathsListRunnable nil)
(var jm_getPathsListFromCacheOnly nil)
(var jm_visit nil)
(var jm_reset nil)
(var jm_getType nil)

(set jstatic_NULL_WAYPOINT_BASE (fn jstatic_NULL_WAYPOINT_BASE []
  (when (= jcell_NULL_WAYPOINT_BASE :jnone) (set jcell_NULL_WAYPOINT_BASE (jnew_1 (NoSound/jm_getInstance))))
  jcell_NULL_WAYPOINT_BASE))
(set jsetstatic_NULL_WAYPOINT_BASE (fn jsetstatic_NULL_WAYPOINT_BASE [value] (set jcell_NULL_WAYPOINT_BASE value)))

    
(set jnew_1 (fn jnew_1 [_sound]
    (var this (table/setproto @{:jclass "WaypointBase" :f_connectedWaypointList nil :f_sound nil :f_allBinaryGameLayerManagerP nil} jproto))
    (put this :f_connectedWaypointList (BasicArrayListD/jnew_0))
    
    (put this :f_allBinaryGameLayerManagerP (AllBinaryGameLayerManager/jm_getNullInstance))
        (set (this :f_sound) _sound)
    this))
    
(set jm_getSound (fn jm_getSound [this]
    (label jreturn
        (return jreturn (this :f_sound)))))
    
(set jm_setAllBinaryGameLayerManager (fn jm_setAllBinaryGameLayerManager [this _allBinaryGameLayerManager]
        (set (this :f_allBinaryGameLayerManagerP) _allBinaryGameLayerManager)))
    
(set jm_getConnectedWaypointList (fn jm_getConnectedWaypointList [this]
    (label jreturn
        (return jreturn (this :f_connectedWaypointList)))))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
        (ForcedLogUtil/jm_log ((EventStrings/jm_getInstance) :f_PERFORMANCE_MESSAGE) this)))
    
(set jm_getPathFindingInfo (fn jm_getPathFindingInfo [this _geographicMapCellPosition]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getPathsList (fn jm_getPathsList [this _geographicMapCellPosition _pathFindingInfo _multipassState]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getPathsListRunnable (fn jm_getPathsListRunnable [this _geographicMapCellPosition]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getPathsListFromCacheOnly (fn jm_getPathsListFromCacheOnly [this _geographicMapCellPosition]
        (error (JR/newException "RuntimeException"))))
    
(set jm_visit (fn jm_visit [this _unitLayer]
    nil))
    
(set jm_reset (fn jm_reset [this]
    nil))
    
(set jm_getType (fn jm_getType [this]
    (label jreturn
        (return jreturn 0))))

(set jproto @{:jm_getSound jm_getSound :jm_setAllBinaryGameLayerManager jm_setAllBinaryGameLayerManager :jm_getConnectedWaypointList jm_getConnectedWaypointList :jm_onEvent jm_onEvent :jm_getPathFindingInfo jm_getPathFindingInfo :jm_getPathsList jm_getPathsList :jm_getPathsListRunnable jm_getPathsListRunnable :jm_getPathsListFromCacheOnly jm_getPathsListFromCacheOnly :jm_visit jm_visit :jm_reset jm_reset :jm_getType jm_getType})


