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
# package org.allbinary.animation.compound

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/NullAnimationFactory" "jm_getFactoryInstance" args))

# Java class CompoundAnimationInterfaceFactory
(var jproto nil)
(var jnew_2 nil)
(var jm_getInstance nil)
(var jm_createArray nil)
(var jm_createAnimation nil)
(var jm_getBasicAnimationInterfaceFactoryInterfaceArray nil)
(var jm_setInitialScale nil)

    
(set jnew_2 (fn jnew_2 [_basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory]
    (var this (JR/constructorTable @{:jclass "CompoundAnimationInterfaceFactory" :jname "org.allbinary.animation.compound.CompoundAnimationInterfaceFactory" :f_basicAnimationInterfaceFactoryInterfaceArrayP nil :f_animationBehaviorFactory nil} jproto))
    
    
        (set (this :f_basicAnimationInterfaceFactoryInterfaceArrayP) _basicAnimationInterfaceFactoryInterfaceArray)
        (set (this :f_animationBehaviorFactory) _animationBehaviorFactory)
    this))
    
(set jm_getInstance (fn jm_getInstance [this _instanceId]
        (var _size (length (this :f_basicAnimationInterfaceFactoryInterfaceArrayP)))
        (var _animationInterfaceArray (JR/invoke this :jm_createArray _size))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set (_animationInterfaceArray _index) (JR/invoke ((this :f_basicAnimationInterfaceFactoryInterfaceArrayP) _index) :jm_getInstance _instanceId)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke this :jm_createAnimation _animationInterfaceArray)))
    
(set jm_createArray (fn jm_createArray [this _size]
        ((NullAnimationFactory/jm_getFactoryInstance) :f_EMPTY_ARRAY)))
    
(set jm_createAnimation (fn jm_createAnimation [this _animationInterfaceArray]
        (JR/invoke (NullAnimationFactory/jm_getFactoryInstance) :jm_getInstance 0)))
    
(set jm_getBasicAnimationInterfaceFactoryInterfaceArray (fn jm_getBasicAnimationInterfaceFactoryInterfaceArray [this]
        (this :f_basicAnimationInterfaceFactoryInterfaceArrayP)))
    
(set jm_setInitialScale (fn jm_setInitialScale [this _scaleProperties]
        (var _size (length (this :f_basicAnimationInterfaceFactoryInterfaceArrayP)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke ((this :f_basicAnimationInterfaceFactoryInterfaceArrayP) _index) :jm_setInitialScale _scaleProperties))
                (do (set _index (JR/i32 (+ _index 1))))))))

(set jproto @{:java-type "CompoundAnimationInterfaceFactory" :java-interfaces ["AnimationInterfaceFactoryInterface" ] :jm_getInstance jm_getInstance :jm_getInstance_1 jm_getInstance :jm_createArray jm_createArray :jm_createArray_1 jm_createArray :jm_createAnimation jm_createAnimation :jm_createAnimation_1 jm_createAnimation :jm_getBasicAnimationInterfaceFactoryInterfaceArray jm_getBasicAnimationInterfaceFactoryInterfaceArray :jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 jm_getBasicAnimationInterfaceFactoryInterfaceArray :jm_setInitialScale jm_setInitialScale :types_jm_setInitialScale_1 ["Any" "ScaleProperties" ]  :jm_setInitialScale_1 jm_setInitialScale})


