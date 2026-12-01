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
# package org.allbinary.game.input.form

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/NullPathFindingLayer" "jstatic_NULL_PATH_FINDING_LAYER" args))
(defn- RTSLayerEvent/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/RTSLayerEvent" "jnew_1" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- PrimaryWaypointHelper/jm_getInstance [& args] (JR/call jfile "./PrimaryWaypointHelper" "jm_getInstance" args))

# Java class AssignWaypointsUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_set nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "AssignWaypointsUtil" :f_logUtil nil :f_WAYPOINT_EVENT nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_WAYPOINT_EVENT (RTSLayerEvent/jnew_1 (NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER)))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_set (fn jm_set [this _unitLayer _ownerAdvancedRTSGameLayer]
        (try
            (do
            (var _list (JR/className (:jm_getWaypointBehavior _ownerAdvancedRTSGameLayer)))
            (var _unitWaypointBehavior (:jm_getWaypointBehavior _unitLayer))
            (do
                (var _index (JR/i32 (- (:jm_size _list) 1)))
                (while (>= _index 0)
                    (do
                (var _ownedWaypointLayer (:jm_get _list _index))
                (:jm_setRtsLayer (this :f_WAYPOINT_EVENT) _ownedWaypointLayer)
                (:jm_onWaypointEvent _unitWaypointBehavior (this :f_WAYPOINT_EVENT)))
                    (do (set _index (JR/i32 (- _index 1))))))
            (var _waypointLayer (:jm_getWaypointLayer (PrimaryWaypointHelper/jm_getInstance)))
            (if (not= _waypointLayer (NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER))
                (do
                (:jm_setRtsLayer (this :f_WAYPOINT_EVENT) _waypointLayer)
                (:jm_onWaypointEvent _unitWaypointBehavior (this :f_WAYPOINT_EVENT)))))
            ([_e] (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (:jm_put (this :f_logUtil) (_commonStrings :f_EXCEPTION) this "set" _e))))))

(set jproto @{:jm_set jm_set})


