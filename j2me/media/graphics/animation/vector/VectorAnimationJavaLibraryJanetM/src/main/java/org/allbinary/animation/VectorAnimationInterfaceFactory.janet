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
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- VectorAnimation/jnew_3 [& args] (JR/call jfile "./VectorAnimation" "jnew_3" args))

# Java class VectorAnimationInterfaceFactory
(var jproto nil)
(var jnew_3 nil)
(var jm_getInstance nil)
(var jm_setBasicColorP nil)
(var jm_getBasicColorP nil)
(var jm_setInitialScale nil)

    
(set jnew_3 (fn jnew_3 [_currentPoints _basicColor _animationBehaviorFactory]
    (var this (JR/constructorTable @{:jclass "VectorAnimationInterfaceFactory" :jname "org.allbinary.animation.VectorAnimationInterfaceFactory" :f_currentPoints nil :f_basicColor nil :f_animationBehaviorFactory nil} jproto))
    
    (put this :f_basicColor ((BasicColorFactory/jm_getInstance) :f_WHITE))
    
        (set (this :f_currentPoints) _currentPoints)
        (JR/invoke this :jm_setBasicColorP _basicColor)
        (set (this :f_animationBehaviorFactory) _animationBehaviorFactory)
    this))
    
(set jm_getInstance (fn jm_getInstance [this _instanceId]
        (VectorAnimation/jnew_3 (this :f_currentPoints) (JR/invoke this :jm_getBasicColorP) (JR/invoke (this :f_animationBehaviorFactory) :jm_getOrCreateInstance))))
    
(set jm_setBasicColorP (fn jm_setBasicColorP [this _basicColor]
        (set (this :f_basicColor) _basicColor)))
    
(set jm_getBasicColorP (fn jm_getBasicColorP [this]
        (this :f_basicColor)))
    
(set jm_setInitialScale (fn jm_setInitialScale [this _scaleProperties]
    nil))

(set jproto @{:java-type "VectorAnimationInterfaceFactory" :java-interfaces ["AnimationInterfaceFactoryInterface" ] :jm_getInstance jm_getInstance :jm_getInstance_1 jm_getInstance :jm_setBasicColorP jm_setBasicColorP :types_jm_setBasicColorP_1 ["Any" "BasicColor" ]  :jm_setBasicColorP_1 jm_setBasicColorP :jm_getBasicColorP jm_getBasicColorP :jm_getBasicColorP_0 jm_getBasicColorP :jm_setInitialScale jm_setInitialScale :types_jm_setInitialScale_1 ["Any" "ScaleProperties" ]  :jm_setInitialScale_1 jm_setInitialScale})


