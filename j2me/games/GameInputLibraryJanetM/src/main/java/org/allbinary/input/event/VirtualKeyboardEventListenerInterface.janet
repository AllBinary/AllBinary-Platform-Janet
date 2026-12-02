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
# package org.allbinary.input.event

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/logic/util/event/EventListenerInterface :as EventListenerInterface)

# Java class VirtualKeyboardEventListenerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_onVirtualKeyboardEvent nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "VirtualKeyboardEventListenerInterface" :jname "org.allbinary.input.event.VirtualKeyboardEventListenerInterface"} jproto))
    this))

    
(set jm_onVirtualKeyboardEvent (fn jm_onVirtualKeyboardEvent [this _virtualKeyboardEvent]
    (error (JR/newException "AbstractMethodError" "onVirtualKeyboardEvent"))))

(set jproto @{:java-type "VirtualKeyboardEventListenerInterface" :java-interfaces ["EventListenerInterface" ] :jm_onVirtualKeyboardEvent jm_onVirtualKeyboardEvent :types_jm_onVirtualKeyboardEvent_1 ["Any" "VirtualKeyboardEvent" ]  :jm_onVirtualKeyboardEvent_1 jm_onVirtualKeyboardEvent})


