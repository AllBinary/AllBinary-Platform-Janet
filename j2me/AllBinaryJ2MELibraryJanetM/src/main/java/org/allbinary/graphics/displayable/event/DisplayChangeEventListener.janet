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
# package org.allbinary.graphics.displayable.event

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/logic/util/event/EventListenerInterface :as EventListenerInterface)

# Java class DisplayChangeEventListener
(var jproto nil)
(var jnew_0 nil)
(var jm_onDisplayChangeEvent nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DisplayChangeEventListener" :jname "org.allbinary.graphics.displayable.event.DisplayChangeEventListener"} jproto))
    this))

    
(set jm_onDisplayChangeEvent (fn jm_onDisplayChangeEvent [this _displayChangeEvent]
    (error (JR/newException "AbstractMethodError" "onDisplayChangeEvent"))))

(set jproto @{:java-type "DisplayChangeEventListener" :java-interfaces ["EventListenerInterface" ] :jm_onDisplayChangeEvent jm_onDisplayChangeEvent :types_jm_onDisplayChangeEvent_1 ["Any" "DisplayChangeEvent" ]  :jm_onDisplayChangeEvent_1 jm_onDisplayChangeEvent})


