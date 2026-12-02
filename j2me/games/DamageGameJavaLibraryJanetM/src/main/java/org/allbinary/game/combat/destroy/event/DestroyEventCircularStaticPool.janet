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
(defn- AllBinaryEventCircularPool/jnew_1 [& args] (JR/call jfile "../../../../../../org/allbinary/logic/util/event/AllBinaryEventCircularPool" "jnew_1" args))
(defn- DestroyEventFactory/jnew_1 [& args] (JR/call jfile "./DestroyEventFactory" "jnew_1" args))

# Java class DestroyEventCircularStaticPool
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)
(var jm_getInstanceForLayer nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DestroyEventCircularStaticPool" :jname "org.allbinary.game.combat.destroy.event.DestroyEventCircularStaticPool" :f_EVENT_POOL nil} jproto))
    (put this :f_EVENT_POOL (AllBinaryEventCircularPool/jnew_1 20))
    this))
    
(set jm_init (fn jm_init [this _combatGameCanvas]
        (JR/invoke (this :f_EVENT_POOL) :jm_initAllBinaryEventCircularPool (DestroyEventFactory/jnew_1 _combatGameCanvas))))
    
(set jm_getInstanceForLayer (fn jm_getInstanceForLayer [this _layerInterface]
        (var _destroyedEvent (JR/invoke (this :f_EVENT_POOL) :jm_getNextInstance))
        (JR/invoke _destroyedEvent :jm_setLayerInterfaceForCircularStaticPool _layerInterface)
        _destroyedEvent))

(set jproto @{:java-type "DestroyEventCircularStaticPool" :java-interfaces [] :jm_init jm_init :types_jm_init_1 ["Any" "AllBinaryGameCanvas" ]  :jm_init_1 jm_init :jm_getInstanceForLayer jm_getInstanceForLayer :types_jm_getInstanceForLayer_1 ["Any" "AllBinaryLayer" ]  :jm_getInstanceForLayer_1 jm_getInstanceForLayer})


