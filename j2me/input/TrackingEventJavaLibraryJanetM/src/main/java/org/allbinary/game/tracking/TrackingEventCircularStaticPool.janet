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
(defn- AllBinaryEventCircularPool/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/logic/util/event/AllBinaryEventCircularPool" "jnew_1" args))
(defn- TrackingEventFactory/jnew_0 [& args] (JR/call jfile "./TrackingEventFactory" "jnew_0" args))

# Java class TrackingEventCircularStaticPool
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)
(var jm_getNextInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "TrackingEventCircularStaticPool" :jname "org.allbinary.game.tracking.TrackingEventCircularStaticPool" :f_EVENT_POOL nil} jproto))
    (put this :f_EVENT_POOL (AllBinaryEventCircularPool/jnew_1 20))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_init (fn jm_init [this]
        (JR/invoke (this :f_EVENT_POOL) :jm_initAllBinaryEventCircularPool (TrackingEventFactory/jnew_0))))
    
(set jm_getNextInstance (fn jm_getNextInstance [this _layerInterface]
        (var _trackingEvent (JR/invoke (this :f_EVENT_POOL) :jm_getNextInstance))
        (JR/invoke _trackingEvent :jm_setLayerInterfaceForCircularStaticPool _layerInterface)
        _trackingEvent))

(set jproto @{:java-type "TrackingEventCircularStaticPool" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init :jm_getNextInstance jm_getNextInstance :types_jm_getNextInstance_1 ["Any" "AllBinaryLayer" ]  :jm_getNextInstance_1 jm_getNextInstance})


