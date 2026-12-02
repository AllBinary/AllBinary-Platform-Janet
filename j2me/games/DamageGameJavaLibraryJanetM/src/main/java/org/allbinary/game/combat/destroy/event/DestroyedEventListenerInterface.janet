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
# package org.allbinary.game.combat.destroy.event

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../org/allbinary/logic/util/event/EventListenerInterface :as EventListenerInterface)

# Java class DestroyedEventListenerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_onDestroyed nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DestroyedEventListenerInterface" :jname "org.allbinary.game.combat.destroy.event.DestroyedEventListenerInterface"} jproto))
    this))

    
(set jm_onDestroyed (fn jm_onDestroyed [this _destroyedEvent]
    (error (JR/newException "AbstractMethodError" "onDestroyed"))))

(set jproto @{:java-type "DestroyedEventListenerInterface" :java-interfaces ["EventListenerInterface" ] :jm_onDestroyed jm_onDestroyed :types_jm_onDestroyed_1 ["Any" "DestroyedEvent" ]  :jm_onDestroyed_1 jm_onDestroyed})


