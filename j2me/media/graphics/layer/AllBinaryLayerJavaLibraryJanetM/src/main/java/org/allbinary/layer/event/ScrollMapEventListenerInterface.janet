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
# package org.allbinary.layer.event

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/logic/util/event/EventListenerInterface :as EventListenerInterface)

# Java class ScrollMapEventListenerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_onMoveEvent nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ScrollMapEventListenerInterface" :jname "org.allbinary.layer.event.ScrollMapEventListenerInterface"} jproto))
    this))

    
(set jm_onMoveEvent (fn jm_onMoveEvent [this _layerManagerEvent]
    (error (JR/newException "AbstractMethodError" "onMoveEvent"))))

(set jproto @{:java-type "ScrollMapEventListenerInterface" :java-interfaces ["EventListenerInterface" ] :jm_onMoveEvent jm_onMoveEvent :types_jm_onMoveEvent_1 ["Any" "ScrollMapEvent" ]  :jm_onMoveEvent_1 jm_onMoveEvent})


