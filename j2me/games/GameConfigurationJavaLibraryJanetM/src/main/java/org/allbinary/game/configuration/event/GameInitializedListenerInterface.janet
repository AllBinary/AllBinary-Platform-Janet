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
# package org.allbinary.game.configuration.event

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/logic/util/event/EventListenerInterface :as EventListenerInterface)

# Java class GameInitializedListenerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_onGameInitialized nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GameInitializedListenerInterface" :jname "org.allbinary.game.configuration.event.GameInitializedListenerInterface"} jproto))
    this))

    
(set jm_onGameInitialized (fn jm_onGameInitialized [this _gameInitializedEvent]
    (error (JR/newException "AbstractMethodError" "onGameInitialized"))))

(set jproto @{:java-type "GameInitializedListenerInterface" :java-interfaces ["EventListenerInterface" ] :jm_onGameInitialized jm_onGameInitialized :types_jm_onGameInitialized_1 ["Any" "GameInitializedEvent" ]  :jm_onGameInitialized_1 jm_onGameInitialized})


