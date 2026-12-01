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
# package org.allbinary.game.layer.waypoint.event

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- WaypointEventHandler/jnew_0 [& args] (JR/call jfile "./WaypointEventHandler" "jnew_0" args))

# Java class WaypointEventHandlerFactory
(var jproto nil)
(var jcell_eventHandlerArray :jnone)
(var jstatic_eventHandlerArray nil)
(var jsetstatic_eventHandlerArray nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_removeAll nil)

(set jstatic_eventHandlerArray (fn jstatic_eventHandlerArray []
  (when (= jcell_eventHandlerArray :jnone) (set jcell_eventHandlerArray @[(WaypointEventHandler/jnew_0) (WaypointEventHandler/jnew_0) (WaypointEventHandler/jnew_0) (WaypointEventHandler/jnew_0) (WaypointEventHandler/jnew_0) (WaypointEventHandler/jnew_0) (WaypointEventHandler/jnew_0) (WaypointEventHandler/jnew_0) (WaypointEventHandler/jnew_0) (WaypointEventHandler/jnew_0)]))
  jcell_eventHandlerArray))
(set jsetstatic_eventHandlerArray (fn jsetstatic_eventHandlerArray [value] (set jcell_eventHandlerArray value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "WaypointEventHandlerFactory"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance [_groupInterface]
    (label jreturn
        (var _groupId (:jm_getGroupId _groupInterface))
        (return jreturn ((jstatic_eventHandlerArray) _groupId)))))
    
(set jm_removeAll (fn jm_removeAll []
        (do
            (var _index (JR/i32 (- (length (jstatic_eventHandlerArray)) 1)))
            (while (>= _index 0)
                (do
            (JR/className ((jstatic_eventHandlerArray) _index)))
                (do (set _index (JR/i32 (- _index 1))))))))

(set jproto @{})


