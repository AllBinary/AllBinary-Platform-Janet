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
(defn- SpecialAnimation/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/animation/special/SpecialAnimation" "jm_getInstance" args))

# Java class NullSpecialAnimationFactory
(var jproto nil)
(var jcell_NULL_SPECIAL_ANIMATION_FACTORY :jnone)
(var jstatic_NULL_SPECIAL_ANIMATION_FACTORY nil)
(var jsetstatic_NULL_SPECIAL_ANIMATION_FACTORY nil)
(var jnew_0 nil)
(var jm_getFactoryInstance nil)
(var jm_getInstance nil)
(var jm_getInstanceAnimation nil)
(var jm_setInitialScale nil)

(set jstatic_NULL_SPECIAL_ANIMATION_FACTORY (fn jstatic_NULL_SPECIAL_ANIMATION_FACTORY []
  (when (= jcell_NULL_SPECIAL_ANIMATION_FACTORY :jnone) (set jcell_NULL_SPECIAL_ANIMATION_FACTORY (jnew_0)))
  jcell_NULL_SPECIAL_ANIMATION_FACTORY))
(set jsetstatic_NULL_SPECIAL_ANIMATION_FACTORY (fn jsetstatic_NULL_SPECIAL_ANIMATION_FACTORY [value] (set jcell_NULL_SPECIAL_ANIMATION_FACTORY value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "NullSpecialAnimationFactory" :jname "org.allbinary.animation.NullSpecialAnimationFactory"} jproto))
    this))
    
(set jm_getFactoryInstance (fn jm_getFactoryInstance []
        (jstatic_NULL_SPECIAL_ANIMATION_FACTORY)))
    
(set jm_getInstance (fn jm_getInstance [this _instanceId]
        (SpecialAnimation/jm_getInstance)))
    
(set jm_getInstanceAnimation (fn jm_getInstanceAnimation [this _animationInterface]
        (SpecialAnimation/jm_getInstance)))
    
(set jm_setInitialScale (fn jm_setInitialScale [this _scaleProperties]
    nil))

(set jproto @{:java-type "NullSpecialAnimationFactory" :java-interfaces ["AnimationInterfaceFactoryInterface" "ProceduralAnimationInterfaceFactoryInterface" ] :jm_getInstance jm_getInstance :jm_getInstance_1 jm_getInstance :jm_getInstanceAnimation jm_getInstanceAnimation :types_jm_getInstanceAnimation_1 ["Any" "Animation" ]  :jm_getInstanceAnimation_1 jm_getInstanceAnimation :jm_setInitialScale jm_setInitialScale :types_jm_setInitialScale_1 ["Any" "ScaleProperties" ]  :jm_setInitialScale_1 jm_setInitialScale})


