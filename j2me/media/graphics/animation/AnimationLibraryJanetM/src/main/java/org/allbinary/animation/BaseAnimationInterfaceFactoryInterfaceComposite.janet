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
# package org.allbinary.animation

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "./NullAnimationFactory" "jm_getFactoryInstance" args))

# Java class BaseAnimationInterfaceFactoryInterfaceComposite
(var jproto nil)
(var jnew_1 nil)
(var jm_getInstance nil)
(var jm_getBasicAnimationInterfaceFactoryInterfaceArray nil)
(var jm_setBasicAnimationInterfaceFactoryInterfaceArray nil)
(var jm_setInitialScale nil)

    
(set jnew_1 (fn jnew_1 [_basicAnimationInterfaceFactoryInterfaceArray]
    (var this (JR/constructorTable @{:jclass "BaseAnimationInterfaceFactoryInterfaceComposite" :jname "org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite" :f_basicAnimationInterfaceFactoryInterfaceArray nil} jproto))
    
        (set (this :f_basicAnimationInterfaceFactoryInterfaceArray) _basicAnimationInterfaceFactoryInterfaceArray)
    this))
    
(set jm_getInstance (fn jm_getInstance [this _instanceId]
        (JR/invoke (NullAnimationFactory/jm_getFactoryInstance) :jm_getInstance 0)))
    
(set jm_getBasicAnimationInterfaceFactoryInterfaceArray (fn jm_getBasicAnimationInterfaceFactoryInterfaceArray [this]
        (this :f_basicAnimationInterfaceFactoryInterfaceArray)))
    
(set jm_setBasicAnimationInterfaceFactoryInterfaceArray (fn jm_setBasicAnimationInterfaceFactoryInterfaceArray [this _basicAnimationInterfaceFactoryInterfaceArray]
        (set (this :f_basicAnimationInterfaceFactoryInterfaceArray) _basicAnimationInterfaceFactoryInterfaceArray)))
    
(set jm_setInitialScale (fn jm_setInitialScale [this _scaleProperties]
    nil))

(set jproto @{:java-type "BaseAnimationInterfaceFactoryInterfaceComposite" :java-interfaces ["AnimationInterfaceFactoryInterface" ] :jm_getInstance jm_getInstance :jm_getInstance_1 jm_getInstance :jm_getBasicAnimationInterfaceFactoryInterfaceArray jm_getBasicAnimationInterfaceFactoryInterfaceArray :jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 jm_getBasicAnimationInterfaceFactoryInterfaceArray :jm_setBasicAnimationInterfaceFactoryInterfaceArray jm_setBasicAnimationInterfaceFactoryInterfaceArray :jm_setBasicAnimationInterfaceFactoryInterfaceArray_1 jm_setBasicAnimationInterfaceFactoryInterfaceArray :jm_setInitialScale jm_setInitialScale :types_jm_setInitialScale_1 ["Any" "ScaleProperties" ]  :jm_setInitialScale_1 jm_setInitialScale})


