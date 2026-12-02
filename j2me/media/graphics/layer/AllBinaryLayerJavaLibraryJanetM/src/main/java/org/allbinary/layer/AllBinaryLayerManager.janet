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
# package org.allbinary.layer

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LayerManagerEvent/jnew_2 [& args] (JR/call jfile "../../../org/allbinary/layer/event/LayerManagerEvent" "jnew_2" args))
(defn- LayerManagerEventHandler/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/layer/event/LayerManagerEventHandler" "jm_getInstance" args))
(import ./LayerManager :as LayerManager)
(defn- LayerManagerNoDebug/jm_getInstance [& args] (JR/call jfile "./LayerManagerNoDebug" "jm_getInstance" args))

# Java class AllBinaryLayerManager
(var jproto nil)
(var jnew_0 nil)
(var jm_getLayerProcessorArray nil)
(var jm_setLayerProcessorArray nil)
(var jm_log nil)
(var jm_append nil)
(var jm_appendAt nil)
(var jm_appendProcessors nil)
(var jm_remove nil)
(var jm_process nil)
(var jm_cleanup nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "AllBinaryLayerManager" :jname "org.allbinary.layer.AllBinaryLayerManager" :f_layerManagerEventHandler nil :f_createLayerManagerEvent nil :f_deleteLayerManagerEvent nil :f_basicLayerProcessorArray nil} jproto))
        (JR/initReceiver this LayerManager/jproto LayerManager/jnew_1 (LayerManagerNoDebug/jm_getInstance))
    (put this :f_layerManagerEventHandler (LayerManagerEventHandler/jm_getInstance))
    (put this :f_createLayerManagerEvent (LayerManagerEvent/jnew_2 this ((this :f_layerManagerEventHandler) :f_CREATE)))
    (put this :f_deleteLayerManagerEvent (LayerManagerEvent/jnew_2 this ((this :f_layerManagerEventHandler) :f_DELETE)))
    (put this :f_basicLayerProcessorArray (array/new-filled 0 nil))
    this))
    
(set jm_getLayerProcessorArray (fn jm_getLayerProcessorArray [this]
        (this :f_basicLayerProcessorArray)))
    
(set jm_setLayerProcessorArray (fn jm_setLayerProcessorArray [this _layerProcessorArray]
        (set (this :f_basicLayerProcessorArray) _layerProcessorArray)))
    
(set jm_log (fn jm_log [this]
        (var _size (length (this :f_basicLayerProcessorArray)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (var _layerProcessorInterface ((this :f_basicLayerProcessorArray) _index)))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_append (fn jm_append [this _layerInterface]
        (if (not (JR/invoke this :jm_contains _layerInterface))
            (do
            (JR/invoke this :jm_appendProcessors _layerInterface)
            (JR/invokeFrom LayerManager/jproto this :jm_append _layerInterface)))))
    
(set jm_appendAt (fn jm_appendAt [this _layerInterface _index]
        (if (not (JR/invoke this :jm_contains _layerInterface))
            (do
            (JR/invoke this :jm_appendProcessors _layerInterface)
            (JR/invokeFrom LayerManager/jproto this :jm_appendAt _layerInterface _index)))))
    
(set jm_appendProcessors (fn jm_appendProcessors [this _layerInterface]
        (JR/invoke (this :f_createLayerManagerEvent) :jm_setLayerInterface _layerInterface)
        (JR/invoke (this :f_layerManagerEventHandler) :jm_fireEvent (this :f_createLayerManagerEvent))
        (var _layerProcessorInterface nil)
        (do
            (var _index (length (this :f_basicLayerProcessorArray)))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (set _layerProcessorInterface ((this :f_basicLayerProcessorArray) _index))
            (if (JR/invoke _layerProcessorInterface :jm_isProcessorLayer _layerInterface)
                (do
                (JR/invoke (JR/invoke _layerProcessorInterface :jm_getLayerManager) :jm_append _layerInterface))))))))
    
(set jm_remove (fn jm_remove [this _layerInterface]
        (JR/invoke (this :f_deleteLayerManagerEvent) :jm_setLayerInterface _layerInterface)
        (JR/invoke (this :f_layerManagerEventHandler) :jm_fireDeleteEvent (this :f_deleteLayerManagerEvent))
        (var _layerProcessorInterface nil)
        (do
            (var _index (length (this :f_basicLayerProcessorArray)))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (set _layerProcessorInterface ((this :f_basicLayerProcessorArray) _index))
            (JR/invoke (JR/invoke _layerProcessorInterface :jm_getLayerManager) :jm_remove _layerInterface))))
        (JR/invokeFrom LayerManager/jproto this :jm_remove _layerInterface)))
    
(set jm_process (fn jm_process [this]
        (var _layerProcessorInterface nil)
        (var _size (length (this :f_basicLayerProcessorArray)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _layerProcessorInterface ((this :f_basicLayerProcessorArray) _index))
            (JR/invoke _layerProcessorInterface :jm_process this))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_cleanup (fn jm_cleanup [this]
        (var _layerProcessorInterface nil)
        (var _size (length (this :f_basicLayerProcessorArray)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _layerProcessorInterface ((this :f_basicLayerProcessorArray) _index))
            (JR/invoke (JR/invoke _layerProcessorInterface :jm_getLayerManager) :jm_cleanup))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invokeFrom LayerManager/jproto this :jm_cleanup)))

(set jproto (table/setproto @{:java-type "AllBinaryLayerManager" :java-interfaces [] :jm_getLayerProcessorArray jm_getLayerProcessorArray :jm_getLayerProcessorArray_0 jm_getLayerProcessorArray :jm_setLayerProcessorArray jm_setLayerProcessorArray :jm_setLayerProcessorArray_1 jm_setLayerProcessorArray :jm_log jm_log :jm_log_0 jm_log :jm_append jm_append :types_jm_append_1 ["Any" "AllBinaryLayer" ]  :jm_append_1 jm_append :jm_appendAt jm_appendAt :types_jm_appendAt_2 ["Any" "AllBinaryLayer" "INT" ]  :jm_appendAt_2 jm_appendAt :jm_appendProcessors jm_appendProcessors :types_jm_appendProcessors_1 ["Any" "AllBinaryLayer" ]  :jm_appendProcessors_1 jm_appendProcessors :jm_remove jm_remove :types_jm_remove_1 ["Any" "AllBinaryLayer" ]  :jm_remove_1 jm_remove :jm_process jm_process :jm_process_0 jm_process :jm_cleanup jm_cleanup :jm_cleanup_0 jm_cleanup} LayerManager/jproto))


