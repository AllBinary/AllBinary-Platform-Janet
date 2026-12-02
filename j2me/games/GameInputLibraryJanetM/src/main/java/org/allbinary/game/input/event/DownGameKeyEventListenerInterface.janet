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

# Java class DownGameKeyEventListenerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_onDownGameKeyEvent nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DownGameKeyEventListenerInterface" :jname "org.allbinary.game.input.event.DownGameKeyEventListenerInterface"} jproto))
    this))

    
(set jm_onDownGameKeyEvent (fn jm_onDownGameKeyEvent [this _gameKeyEvent]
    (error (JR/newException "AbstractMethodError" "onDownGameKeyEvent"))))

(set jproto @{:java-type "DownGameKeyEventListenerInterface" :java-interfaces ["EventListenerInterface" ] :jm_onDownGameKeyEvent jm_onDownGameKeyEvent :types_jm_onDownGameKeyEvent_1 ["Any" "GameKeyEvent" ]  :jm_onDownGameKeyEvent_1 jm_onDownGameKeyEvent})


