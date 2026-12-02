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
# package org.allbinary.logic.util.event.handler

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class BasicEventHandlerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_addListenerInterface nil)
(var jm_addListeners nil)
(var jm_fireEvent nil)
(var jm_removeAllListeners nil)
(var jm_removeListener nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "BasicEventHandlerInterface" :jname "org.allbinary.logic.util.event.handler.BasicEventHandlerInterface"} jproto))
    this))

    
(set jm_addListenerInterface (fn jm_addListenerInterface [this _eventListenerInterface]
    (error (JR/newException "AbstractMethodError" "addListenerInterface"))))
    
(set jm_addListeners (fn jm_addListeners [this _basicArrayList]
    (error (JR/newException "AbstractMethodError" "addListeners"))))
    
(set jm_fireEvent (fn jm_fireEvent [this _eventObject]
    (error (JR/newException "AbstractMethodError" "fireEvent"))))
    
(set jm_removeAllListeners (fn jm_removeAllListeners [this]
    (error (JR/newException "AbstractMethodError" "removeAllListeners"))))
    
(set jm_removeListener (fn jm_removeListener [this _eventListenerInterface]
    (error (JR/newException "AbstractMethodError" "removeListener"))))

(set jproto @{:java-type "BasicEventHandlerInterface" :java-interfaces [] :jm_addListenerInterface jm_addListenerInterface :types_jm_addListenerInterface_1 ["Any" "EventListenerInterface" ]  :jm_addListenerInterface_1 jm_addListenerInterface :jm_addListeners jm_addListeners :types_jm_addListeners_1 ["Any" "BasicArrayList" ]  :jm_addListeners_1 jm_addListeners :jm_fireEvent jm_fireEvent :types_jm_fireEvent_1 ["Any" "AllBinaryEventObject" ]  :jm_fireEvent_1 jm_fireEvent :jm_removeAllListeners jm_removeAllListeners :jm_removeAllListeners_0 jm_removeAllListeners :jm_removeListener jm_removeListener :types_jm_removeListener_1 ["Any" "EventListenerInterface" ]  :jm_removeListener_1 jm_removeListener})


