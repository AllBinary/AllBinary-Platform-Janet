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
# package org.allbinary.game.tracking

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER [& args] (JR/call jfile "../../../../org/allbinary/layer/AllBinaryLayer" "jstatic_NULL_ALLBINARY_LAYER" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(import ../../../../org/allbinary/logic/util/event/AllBinaryEventObject :as AllBinaryEventObject)
(defn- TrackingEventHandler/jm_getInstance [& args] (JR/call jfile "./TrackingEventHandler" "jm_getInstance" args))

# Java class TrackingEvent
(var jproto nil)
(var jnew_1 nil)
(var jm_init nil)
(var jm_getLayerInterface nil)
(var jm_setLayerInterface nil)
(var jm_setLayerInterfaceForCircularStaticPool nil)
(var jm_toString nil)

    
(set jnew_1 (fn jnew_1 [_allBinaryLayerInterface]
    (var this (JR/constructorTable @{:jclass "TrackingEvent" :jname "org.allbinary.game.tracking.TrackingEvent" :f_layerInterface nil} jproto))
        (JR/initReceiver this AllBinaryEventObject/jproto AllBinaryEventObject/jnew_1 _allBinaryLayerInterface)
    (put this :f_layerInterface (AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER))
        (if (not= _allBinaryLayerInterface (TrackingEventHandler/jm_getInstance))
            (do
            (JR/invoke this :jm_setLayerInterface _allBinaryLayerInterface)))
    this))
    
(set jm_init (fn jm_init [this _anyType]
        (JR/invoke this :jm_setSource _anyType)))
    
(set jm_getLayerInterface (fn jm_getLayerInterface [this]
        (this :f_layerInterface)))
    
(set jm_setLayerInterface (fn jm_setLayerInterface [this _layerInterface]
        (set (this :f_layerInterface) _layerInterface)))
    
(set jm_setLayerInterfaceForCircularStaticPool (fn jm_setLayerInterfaceForCircularStaticPool [this _layerInterface]
        (set (this :f_layerInterface) _layerInterface)))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append "TrackingEvent: \n")
        (JR/invoke _stringBuffer :jm_append "LayerInterface: ")
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_layerInterface) :jm_toString))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto (table/setproto @{:java-type "TrackingEvent" :java-interfaces [] :jm_init jm_init :types_jm_init_1 ["Any" "Any" ]  :jm_init_1 jm_init :jm_getLayerInterface jm_getLayerInterface :jm_getLayerInterface_0 jm_getLayerInterface :jm_setLayerInterface jm_setLayerInterface :types_jm_setLayerInterface_1 ["Any" "AllBinaryLayer" ]  :jm_setLayerInterface_1 jm_setLayerInterface :jm_setLayerInterfaceForCircularStaticPool jm_setLayerInterfaceForCircularStaticPool :types_jm_setLayerInterfaceForCircularStaticPool_1 ["Any" "AllBinaryLayer" ]  :jm_setLayerInterfaceForCircularStaticPool_1 jm_setLayerInterfaceForCircularStaticPool :jm_toString jm_toString :jm_toString_0 jm_toString} AllBinaryEventObject/jproto))


