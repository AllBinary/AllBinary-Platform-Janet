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
# package org.allbinary.layer.event

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- EventStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/util/event/EventStrings" "jm_getInstance" args))
(import ../../../../org/allbinary/logic/util/event/handler/BasicEventHandler :as BasicEventHandler)
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))

# Java class LayerManagerEventHandler
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_addListener nil)
(var jm_removeAllListeners nil)
(var jm_removeListener nil)
(var jm_fireEvent nil)
(var jm_fireDeleteEvent nil)
(var jm_process nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "LayerManagerEventHandler" :jname "org.allbinary.layer.event.LayerManagerEventHandler" :f_list nil :f_CREATE nil :f_DELETE nil} jproto))
    (JR/initReceiver this BasicEventHandler/jproto BasicEventHandler/jnew_0)
    (put this :f_list (BasicArrayListD/jnew_0))
    (put this :f_CREATE "Create")
    (put this :f_DELETE "Delete")
    this))
    
(set jm_addListener (fn jm_addListener [this _layerManagerEventListener]
        (if (not (JR/invoke (this :f_list) :jm_contains _layerManagerEventListener))
            (do
            (JR/invoke (this :f_list) :jm_add _layerManagerEventListener)))))
    
(set jm_removeAllListeners (fn jm_removeAllListeners [this]
        (JR/invoke (this :f_list) :jm_clear)
        (JR/invokeFrom BasicEventHandler/jproto this :jm_removeAllListeners)))
    
(set jm_removeListener (fn jm_removeListener [this _eventListenerInterface]
        (JR/invoke (this :f_list) :jm_remove _eventListenerInterface)
        (JR/invokeFrom BasicEventHandler/jproto this :jm_removeListener _eventListenerInterface)))
    
(set jm_fireEvent (fn jm_fireEvent [this _eventObject]
        (do
            (var _index (JR/invoke (this :f_list) :jm_size))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (try
                (do
                (var _layerManagerEventListener (((this :f_list) :f_objectArray) _index))
                (JR/invoke _layerManagerEventListener :jm_onCreateLayerManagerEvent _eventObject))
                ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((EventStrings/jm_getInstance) :f_FIRE_EVENT) _e)))))))
        (JR/invokeFrom BasicEventHandler/jproto this :jm_fireEvent _eventObject)))
    
(set jm_fireDeleteEvent (fn jm_fireDeleteEvent [this _eventObject]
        (do
            (var _index (JR/invoke (this :f_list) :jm_size))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (try
                (do
                (var _layerManagerEventListener (((this :f_list) :f_objectArray) _index))
                (JR/invoke _layerManagerEventListener :jm_onDeleteLayerManagerEvent _eventObject))
                ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((EventStrings/jm_getInstance) :f_FIRE_EVENT) _e)))))))
        (var _eventListenerInterfaceList (this :f_eventListenerInterfaceList))
        (var _eventListenerInterface nil)
        (var _layerManagerEventListenerInterface nil)
        (var _listenerIndex 0)
        (do
            (while (< _listenerIndex (JR/invoke _eventListenerInterfaceList :jm_size))
                (do
            (try
                (do
                (set _eventListenerInterface ((_eventListenerInterfaceList :f_objectArray) _listenerIndex))
                (set _layerManagerEventListenerInterface _eventListenerInterface)
                (JR/invoke _layerManagerEventListenerInterface :jm_onDeleteLayerManagerEvent _eventObject))
                ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((EventStrings/jm_getInstance) :f_FIRE_EVENT) _e))))
            (set _listenerIndex (JR/i32 (+ _listenerIndex 1))))))))
    
(set jm_process (fn jm_process [this _eventObject _eventListenerInterface]
        (var _layerManagerEventListenerInterface _eventListenerInterface)
        (JR/invoke _layerManagerEventListenerInterface :jm_onCreateLayerManagerEvent _eventObject)))

(set jproto (table/setproto @{:java-type "LayerManagerEventHandler" :java-interfaces [] :jm_addListener jm_addListener :types_jm_addListener_1 ["Any" "LayerManagerEventListener" ]  :jm_addListener_1 jm_addListener :jm_removeAllListeners jm_removeAllListeners :jm_removeAllListeners_0 jm_removeAllListeners :jm_removeListener jm_removeListener :types_jm_removeListener_1 ["Any" "EventListenerInterface" ]  :jm_removeListener_1 jm_removeListener :jm_fireEvent jm_fireEvent :types_jm_fireEvent_1 ["Any" "AllBinaryEventObject" ]  :jm_fireEvent_1 jm_fireEvent :jm_fireDeleteEvent jm_fireDeleteEvent :types_jm_fireDeleteEvent_1 ["Any" "AllBinaryEventObject" ]  :jm_fireDeleteEvent_1 jm_fireDeleteEvent :jm_process jm_process :types_jm_process_2 ["Any" "AllBinaryEventObject" "EventListenerInterface" ]  :jm_process_2 jm_process} BasicEventHandler/jproto))


