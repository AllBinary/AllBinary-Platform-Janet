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
# package org.allbinary.game.layer.unit

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))

# Java class UnitWaypointStrings
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "UnitWaypointStrings" :f_PATHING nil :f_WANDERING nil :f_THINKING nil :f_THINKING_ABOUT_TARGET nil :f_TARGET nil :f_KILL nil :f_STOP nil :f_WAYPOINT_DESTROYED_SHORT nil :f_WAYPOINT_DESTROYED nil :f_ALL_VISITED_SHORT nil :f_ALL_VISITED nil :f_ALREADY_THERE_SHORT nil :f_ALREADY_THERE nil :f_NEXT_PATH_NODE nil :f__ALL_VISITED_SHORT nil :f__ALREADY_THERE_SHORT nil :f_VISITED_MOST_OF_THE_PATH nil :f_RETURNING_AS_WAYPOINT_PATH_LIST nil} jproto))
    (put this :f_PATHING "Pathing")
    (put this :f_WANDERING "Order?")
    (put this :f_THINKING "Thinking")
    (put this :f_THINKING_ABOUT_TARGET "Hmmm")
    (put this :f_TARGET "Target")
    (put this :f_KILL "Kill!")
    (put this :f_STOP "Stop")
    (put this :f_WAYPOINT_DESTROYED_SHORT "Uh Oh")
    (put this :f_WAYPOINT_DESTROYED "Waypoint Destroyed")
    (put this :f_ALL_VISITED_SHORT "Arrived")
    (put this :f_ALL_VISITED "All Visited")
    (put this :f_ALREADY_THERE_SHORT "Again?")
    (put this :f_ALREADY_THERE "Already There")
    (put this :f_NEXT_PATH_NODE (string (JR/str ((CommonLabels/jm_getInstance) :f_NEXT)) " Path Node"))
    (put this :f__ALL_VISITED_SHORT " Arrived")
    (put this :f__ALREADY_THERE_SHORT " Again?")
    (put this :f_VISITED_MOST_OF_THE_PATH " visited most of the path")
    (put this :f_RETURNING_AS_WAYPOINT_PATH_LIST " returning as waypointPathsList was runningWaypointPathList")
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))

(set jproto @{})


