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

# Java class UpGameKeyEventListenerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_onUpGameKeyEvent nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "UpGameKeyEventListenerInterface" :jname "org.allbinary.game.input.event.UpGameKeyEventListenerInterface"} jproto))
    this))

    
(set jm_onUpGameKeyEvent (fn jm_onUpGameKeyEvent [this _gameKeyEvent]
    (error (JR/newException "AbstractMethodError" "onUpGameKeyEvent"))))

(set jproto @{:java-type "UpGameKeyEventListenerInterface" :java-interfaces ["EventListenerInterface" ] :jm_onUpGameKeyEvent jm_onUpGameKeyEvent :types_jm_onUpGameKeyEvent_1 ["Any" "GameKeyEvent" ]  :jm_onUpGameKeyEvent_1 jm_onUpGameKeyEvent})


