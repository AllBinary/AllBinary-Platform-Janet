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
# package org.allbinary.game.input.event

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/logic/util/event/EventListenerInterface :as EventListenerInterface)
(import ../../../../../java/lang/Integer :as Integer)

# Java class UpKeyEventListenerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_onUpKeyEvent nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "UpKeyEventListenerInterface" :jname "org.allbinary.game.input.event.UpKeyEventListenerInterface"} jproto))
    this))

    
(set jm_onUpKeyEvent (fn jm_onUpKeyEvent [this _keyAsInteger]
    (error (JR/newException "AbstractMethodError" "onUpKeyEvent"))))

(set jproto @{:java-type "UpKeyEventListenerInterface" :java-interfaces ["EventListenerInterface" ] :jm_onUpKeyEvent jm_onUpKeyEvent :types_jm_onUpKeyEvent_1 ["Any" "Integer" ]  :jm_onUpKeyEvent_1 jm_onUpKeyEvent})


