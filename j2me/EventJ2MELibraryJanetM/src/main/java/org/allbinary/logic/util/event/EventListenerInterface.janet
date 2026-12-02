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
# package org.allbinary.logic.util.event

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class EventListenerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_onEvent nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "EventListenerInterface" :jname "org.allbinary.logic.util.event.EventListenerInterface"} jproto))
    this))

    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
    (error (JR/newException "AbstractMethodError" "onEvent"))))

(set jproto @{:java-type "EventListenerInterface" :java-interfaces [] :jm_onEvent jm_onEvent :types_jm_onEvent_1 ["Any" "AllBinaryEventObject" ]  :jm_onEvent_1 jm_onEvent})


