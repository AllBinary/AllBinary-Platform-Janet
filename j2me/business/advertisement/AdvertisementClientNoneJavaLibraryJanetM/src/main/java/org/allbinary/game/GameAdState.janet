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
# package org.allbinary.game

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../org/allbinary/business/advertisement/GameAdStateBase :as GameAdStateBase)
(defn- VirtualKeyboardEventHandler/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/input/event/VirtualKeyboardEventHandler" "jm_getInstance" args))

# Java class GameAdState
(var jproto nil)
(var jnew_1 nil)
(var jm_onVirtualKeyboardEvent nil)
(var jm_onEvent nil)

    
(set jnew_1 (fn jnew_1 [_adConfiguration]
    (var this (JR/constructorTable @{:jclass "GameAdState" :jname "org.allbinary.game.GameAdState"} jproto))
        (JR/initReceiver this GameAdStateBase/jproto GameAdStateBase/jnew_1 _adConfiguration)
        (JR/invoke (VirtualKeyboardEventHandler/jm_getInstance) :jm_addListenerInterface this)
    this))
    
(set jm_onVirtualKeyboardEvent (fn jm_onVirtualKeyboardEvent [this _virtualKeyboardEvent]
    nil))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
        (JR/invokeFrom GameAdStateBase/jproto this :jm_onEvent _eventObject)))

(set jproto (table/setproto @{:java-type "GameAdState" :java-interfaces ["VirtualKeyboardEventListenerInterface" ] :jm_onVirtualKeyboardEvent jm_onVirtualKeyboardEvent :types_jm_onVirtualKeyboardEvent_1 ["Any" "VirtualKeyboardEvent" ]  :jm_onVirtualKeyboardEvent_1 jm_onVirtualKeyboardEvent :jm_onEvent jm_onEvent :types_jm_onEvent_1 ["Any" "AllBinaryEventObject" ]  :jm_onEvent_1 jm_onEvent} GameAdStateBase/jproto))


