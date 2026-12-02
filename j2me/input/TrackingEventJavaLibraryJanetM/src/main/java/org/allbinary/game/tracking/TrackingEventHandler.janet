#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.game.tracking

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/logic/util/event/handler/BasicEventHandler :as BasicEventHandler)

# Java class TrackingEventHandler
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_process nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "TrackingEventHandler" :jname "org.allbinary.game.tracking.TrackingEventHandler"} jproto))
    (JR/initReceiver this BasicEventHandler/jproto BasicEventHandler/jnew_0)
    this))
    
(set jm_process (fn jm_process [this _eventObject _eventListenerInterface]
        (var _trackingEventListenerInterface _eventListenerInterface)
        (JR/invoke _trackingEventListenerInterface :jm_onMovement _eventObject)))

(set jproto (table/setproto @{:java-type "TrackingEventHandler" :java-interfaces [] :jm_process jm_process :types_jm_process_2 ["Any" "AllBinaryEventObject" "EventListenerInterface" ]  :jm_process_2 jm_process} BasicEventHandler/jproto))


