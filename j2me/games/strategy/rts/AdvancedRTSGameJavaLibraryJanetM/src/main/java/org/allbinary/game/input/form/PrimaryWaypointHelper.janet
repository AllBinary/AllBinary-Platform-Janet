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

# Java class PrimaryWaypointHelper
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getWaypointLayer nil)
(var jm_setWaypointLayer nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PrimaryWaypointHelper" :f_waypointLayer nil} jproto))
    (put this :f_waypointLayer (NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER))
    this))
    
(set jm_getWaypointLayer (fn jm_getWaypointLayer [this]
    (label jreturn
        (return jreturn (this :f_waypointLayer)))))
    
(set jm_setWaypointLayer (fn jm_setWaypointLayer [this _waypointLayer]
        (set (this :f_waypointLayer) _waypointLayer)))

(set jproto @{:jm_getWaypointLayer jm_getWaypointLayer :jm_setWaypointLayer jm_setWaypointLayer})


