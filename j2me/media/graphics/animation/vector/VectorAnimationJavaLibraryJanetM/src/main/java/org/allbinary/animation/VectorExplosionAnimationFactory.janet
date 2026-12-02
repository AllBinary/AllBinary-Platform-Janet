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
(defn- VectorExplosionGenerator/jm_getInstance [& args] (JR/call jfile "./VectorExplosionGenerator" "jm_getInstance" args))
(defn- VectorRotationAnimation/jnew_3 [& args] (JR/call jfile "./VectorRotationAnimation" "jnew_3" args))

# Java class VectorExplosionAnimationFactory
(var jproto nil)
(var jnew_2 nil)
(var jm_getInstanceAnimation nil)
(var jm_setBasicColorP nil)
(var jm_getBasicColorP nil)

    
(set jnew_2 (fn jnew_2 [_basicColor _animationBehaviorFactory]
    (var this (JR/constructorTable @{:jclass "VectorExplosionAnimationFactory" :jname "org.allbinary.animation.VectorExplosionAnimationFactory" :f_vectorExplosionGenerator nil :f_basicColor nil :f_animationBehaviorFactory nil} jproto))
    (put this :f_vectorExplosionGenerator (VectorExplosionGenerator/jm_getInstance))
    (put this :f_basicColor ((BasicColorFactory/jm_getInstance) :f_WHITE))
    
        (set (this :f_animationBehaviorFactory) _animationBehaviorFactory)
        (JR/invoke this :jm_setBasicColorP _basicColor)
    this))
    
(set jm_getInstanceAnimation (fn jm_getInstanceAnimation [this _animationInterface]
        (var _vectorRotationAnimationInterface _animationInterface)
        (var _frame (JR/invoke _vectorRotationAnimationInterface :jm_getFrame))
        (var _framePoints (JR/invoke _vectorRotationAnimationInterface :jm_getPoints _frame))
        (var _points (JR/invoke (this :f_vectorExplosionGenerator) :jm_getInstance _framePoints 6 ((this :f_vectorExplosionGenerator) :f_ROTATION)))
        (VectorRotationAnimation/jnew_3 _points (JR/invoke this :jm_getBasicColorP) (JR/invoke (this :f_animationBehaviorFactory) :jm_getOrCreateInstance))))
    
(set jm_setBasicColorP (fn jm_setBasicColorP [this _basicColor]
        (set (this :f_basicColor) _basicColor)))
    
(set jm_getBasicColorP (fn jm_getBasicColorP [this]
        (this :f_basicColor)))

(set jproto @{:java-type "VectorExplosionAnimationFactory" :java-interfaces ["ProceduralAnimationInterfaceFactoryInterface" ] :jm_getInstanceAnimation jm_getInstanceAnimation :types_jm_getInstanceAnimation_1 ["Any" "Animation" ]  :jm_getInstanceAnimation_1 jm_getInstanceAnimation :jm_setBasicColorP jm_setBasicColorP :types_jm_setBasicColorP_1 ["Any" "BasicColor" ]  :jm_setBasicColorP_1 jm_setBasicColorP :jm_getBasicColorP jm_getBasicColorP :jm_getBasicColorP_0 jm_getBasicColorP})


