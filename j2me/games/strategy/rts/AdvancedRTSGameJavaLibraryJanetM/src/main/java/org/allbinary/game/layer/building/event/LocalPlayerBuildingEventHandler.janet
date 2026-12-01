# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.layer.building.event

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler :as BasicEventHandler)

# Java class LocalPlayerBuildingEventHandler
(var jproto nil)
(var jcell_eventHandler :jnone)
(var jstatic_eventHandler nil)
(var jsetstatic_eventHandler nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_process nil)

(set jstatic_eventHandler (fn jstatic_eventHandler []
  (when (= jcell_eventHandler :jnone) (set jcell_eventHandler (jnew_0)))
  jcell_eventHandler))
(set jsetstatic_eventHandler (fn jsetstatic_eventHandler [value] (set jcell_eventHandler value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "LocalPlayerBuildingEventHandler"} jproto))
    (JR/superInit this (BasicEventHandler/jnew_0))
    this))
    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_eventHandler)))))
    
(set jm_process (fn jm_process [this _eventObject _eventListenerInterface]
        (var _buildingEventListenerInterface _eventListenerInterface)
        (:jm_onBuildingEvent _buildingEventListenerInterface _eventObject)))

(set jproto (table/setproto @{:jm_process jm_process} BasicEventHandler/jproto))


