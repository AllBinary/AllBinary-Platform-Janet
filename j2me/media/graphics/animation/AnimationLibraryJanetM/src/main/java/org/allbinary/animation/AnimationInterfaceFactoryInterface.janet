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
(import ./BasicAnimationInterfaceFactoryInterface :as BasicAnimationInterfaceFactoryInterface)

# Java class AnimationInterfaceFactoryInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_setInitialScale nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "AnimationInterfaceFactoryInterface" :jname "org.allbinary.animation.AnimationInterfaceFactoryInterface"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance [this _instanceId]
    (error (JR/newException "AbstractMethodError" "getInstance"))))
    
(set jm_setInitialScale (fn jm_setInitialScale [this _scaleProperties]
    (error (JR/newException "AbstractMethodError" "setInitialScale"))))

(set jproto @{:java-type "AnimationInterfaceFactoryInterface" :java-interfaces ["BasicAnimationInterfaceFactoryInterface" ] :jm_getInstance jm_getInstance :jm_getInstance_1 jm_getInstance :jm_setInitialScale jm_setInitialScale :types_jm_setInitialScale_1 ["Any" "ScaleProperties" ]  :jm_setInitialScale_1 jm_setInitialScale})


