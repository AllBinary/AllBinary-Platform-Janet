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
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- EventStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/util/event/EventStrings" "jm_getInstance" args))
(import ../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler :as BasicEventHandler)
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ../../../../../java/lang/Integer :as Integer)

# Java class DownKeyEventHandlerBase
(var jproto nil)
(var jcell_TOTAL_LISTENERS :jnone)
(var jstatic_TOTAL_LISTENERS nil)
(var jsetstatic_TOTAL_LISTENERS nil)
(var jcell_LISTENER_LABEL :jnone)
(var jstatic_LISTENER_LABEL nil)
(var jsetstatic_LISTENER_LABEL nil)
(var jnew_0 nil)
(var jm_addListener nil)
(var jm_removeAllListeners nil)
(var jm_removeListenerSingleThreaded nil)
(var jm_removeListener nil)
(var jm_fireEventI nil)
(var jm_fireEventForGameKeyEvent nil)
(var jm_processI nil)
(var jm_processEvent nil)
(var jm_toString nil)

(set jstatic_TOTAL_LISTENERS (fn jstatic_TOTAL_LISTENERS []
  (when (= jcell_TOTAL_LISTENERS :jnone) (set jcell_TOTAL_LISTENERS " Total PlayerGameInput Listeners: "))
  jcell_TOTAL_LISTENERS))
(set jsetstatic_TOTAL_LISTENERS (fn jsetstatic_TOTAL_LISTENERS [value] (set jcell_TOTAL_LISTENERS value)))

(set jstatic_LISTENER_LABEL (fn jstatic_LISTENER_LABEL []
  (when (= jcell_LISTENER_LABEL :jnone) (set jcell_LISTENER_LABEL " PlayerGameInput Listener: "))
  jcell_LISTENER_LABEL))
(set jsetstatic_LISTENER_LABEL (fn jsetstatic_LISTENER_LABEL [value] (set jcell_LISTENER_LABEL value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DownKeyEventHandlerBase" :jname "org.allbinary.game.input.event.DownKeyEventHandlerBase" :f_list nil} jproto))
    (JR/initReceiver this BasicEventHandler/jproto BasicEventHandler/jnew_0)
    (put this :f_list (BasicArrayListD/jnew_0))
    this))
    
(set jm_addListener (fn jm_addListener [this _playerGameInput]
        (if (not (JR/invoke (this :f_list) :jm_contains _playerGameInput))
            (do
            (JR/invoke (this :f_list) :jm_add _playerGameInput)))))
    
(set jm_removeAllListeners (fn jm_removeAllListeners [this]
        (JR/invoke (this :f_list) :jm_clear)
        (JR/invokeFrom BasicEventHandler/jproto this :jm_removeAllListeners)))
    
(set jm_removeListenerSingleThreaded (fn jm_removeListenerSingleThreaded [this _eventListenerInterface]
        (JR/invoke (this :f_list) :jm_remove _eventListenerInterface)
        (JR/invokeFrom BasicEventHandler/jproto this :jm_removeListenerSingleThreaded _eventListenerInterface)))
    
(set jm_removeListener (fn jm_removeListener [this _eventListenerInterface]
        (JR/invoke (this :f_list) :jm_remove _eventListenerInterface)
        (JR/invokeFrom BasicEventHandler/jproto this :jm_removeListener _eventListenerInterface)))
    
(set jm_fireEventI (fn jm_fireEventI [this _eventObject]
        (do
            (var _index (JR/invoke (this :f_list) :jm_size))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (try
                (do
                (var _playerGameInput (((this :f_list) :f_objectArray) _index))
                (JR/invoke _playerGameInput :jm_onDownKey _eventObject))
                ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((EventStrings/jm_getInstance) :f_FIRE_EVENT) _e)))))))
        (var _index 0)
        (var _eventListenerInterface nil)
        (do
            (while (< _index (JR/invoke (this :f_eventListenerInterfaceList) :jm_size))
                (do
            (try
                (do
                (set _eventListenerInterface (JR/invoke (this :f_eventListenerInterfaceList) :jm_get _index))
                (JR/invoke this :jm_processI _eventObject _eventListenerInterface))
                ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((EventStrings/jm_getInstance) :f_FIRE_EVENT) _e))))
            (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_fireEventForGameKeyEvent (fn jm_fireEventForGameKeyEvent [this _eventObject]
        (var _size (JR/invoke (this :f_list) :jm_size))
        (do
            (var _index _size)
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (try
                (do
                (var _playerGameInput (((this :f_list) :f_objectArray) _index))
                (JR/invoke _playerGameInput :jm_onDownKeyEvent _eventObject))
                ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((EventStrings/jm_getInstance) :f_FIRE_EVENT) _e)))))))
        (var _index 0)
        (var _eventListenerInterface nil)
        (do
            (while (< _index (JR/invoke (this :f_eventListenerInterfaceList) :jm_size))
                (do
            (try
                (do
                (set _eventListenerInterface (JR/invoke (this :f_eventListenerInterfaceList) :jm_get _index))
                (JR/invoke this :jm_processEvent _eventObject _eventListenerInterface))
                ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((EventStrings/jm_getInstance) :f_FIRE_EVENT) _e))))
            (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_processI (fn jm_processI [this _eventObject _eventListenerInterface]
        (var _downKeyEventListenerInterface _eventListenerInterface)
        (JR/invoke _downKeyEventListenerInterface :jm_onDownKey _eventObject)))
    
(set jm_processEvent (fn jm_processEvent [this _eventObject _eventListenerInterface]
        (var _downKeyEventListenerInterface _eventListenerInterface)
        (JR/invoke _downKeyEventListenerInterface :jm_onDownKeyEvent _eventObject)))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append (JR/invokeFrom BasicEventHandler/jproto this :jm_toString))
        (JR/invoke _stringBuffer :jm_append (jstatic_TOTAL_LISTENERS))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (this :f_list) :jm_size))
        (var _eventListenerInterface nil)
        (do
            (var _index 0)
            (while (< _index (JR/invoke (this :f_list) :jm_size))
                (do
            (try
                (do
                (set _eventListenerInterface (JR/invoke (this :f_list) :jm_get _index))
                (JR/invoke _stringBuffer :jm_append (jstatic_LISTENER_LABEL))
                (JR/invoke _stringBuffer :jm_append (JR/invoke _eventListenerInterface :jm_toString)))
                ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_TOSTRING) _e)))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto (table/setproto @{:java-type "DownKeyEventHandlerBase" :java-interfaces [] :jm_addListener jm_addListener :types_jm_addListener_1 ["Any" "PlayerGameInput" ]  :jm_addListener_1 jm_addListener :jm_removeAllListeners jm_removeAllListeners :jm_removeAllListeners_0 jm_removeAllListeners :jm_removeListenerSingleThreaded jm_removeListenerSingleThreaded :types_jm_removeListenerSingleThreaded_1 ["Any" "EventListenerInterface" ]  :jm_removeListenerSingleThreaded_1 jm_removeListenerSingleThreaded :jm_removeListener jm_removeListener :types_jm_removeListener_1 ["Any" "EventListenerInterface" ]  :jm_removeListener_1 jm_removeListener :jm_fireEventI jm_fireEventI :types_jm_fireEventI_1 ["Any" "Integer" ]  :jm_fireEventI_1 jm_fireEventI :jm_fireEventForGameKeyEvent jm_fireEventForGameKeyEvent :types_jm_fireEventForGameKeyEvent_1 ["Any" "GameKeyEvent" ]  :jm_fireEventForGameKeyEvent_1 jm_fireEventForGameKeyEvent :jm_processI jm_processI :types_jm_processI_2 ["Any" "Integer" "EventListenerInterface" ]  :jm_processI_2 jm_processI :jm_processEvent jm_processEvent :types_jm_processEvent_2 ["Any" "GameKeyEvent" "EventListenerInterface" ]  :jm_processEvent_2 jm_processEvent :jm_toString jm_toString :jm_toString_0 jm_toString} BasicEventHandler/jproto))


