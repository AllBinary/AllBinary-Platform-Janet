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
(import ./CompoundAnimationInterfaceFactory :as CompoundAnimationInterfaceFactory)
(defn- SimultaneousCompoundIndexedAnimation/jnew_2 [& args] (JR/call jfile "./SimultaneousCompoundIndexedAnimation" "jnew_2" args))

# Java class SimultaneousCompoundIndexedAnimationInterfaceFactory
(var jproto nil)
(var jnew_2 nil)
(var jm_createArray nil)
(var jm_createAnimation nil)

    
(set jnew_2 (fn jnew_2 [_basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory]
    (var this (JR/constructorTable @{:jclass "SimultaneousCompoundIndexedAnimationInterfaceFactory" :jname "org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory"} jproto))
        (JR/initReceiver this CompoundAnimationInterfaceFactory/jproto CompoundAnimationInterfaceFactory/jnew_2 _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
    this))
    
(set jm_createArray (fn jm_createArray [this _size]
        (array/new-filled _size nil)))
    
(set jm_createAnimation (fn jm_createAnimation [this _animationArray]
        (SimultaneousCompoundIndexedAnimation/jnew_2 _animationArray (JR/invoke (this :f_animationBehaviorFactory) :jm_getOrCreateInstance))))

(set jproto (table/setproto @{:java-type "SimultaneousCompoundIndexedAnimationInterfaceFactory" :java-interfaces [] :jm_createArray jm_createArray :jm_createArray_1 jm_createArray :jm_createAnimation jm_createAnimation :jm_createAnimation_1 jm_createAnimation} CompoundAnimationInterfaceFactory/jproto))


