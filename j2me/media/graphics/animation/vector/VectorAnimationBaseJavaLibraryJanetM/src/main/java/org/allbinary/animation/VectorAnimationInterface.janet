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
(import ../../../org/allbinary/graphics/color/ColorCompositeInterface :as ColorCompositeInterface)
(import ./IndexedAnimationInterface :as IndexedAnimationInterface)

# Java class VectorAnimationInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getPoints nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "VectorAnimationInterface" :jname "org.allbinary.animation.VectorAnimationInterface"} jproto))
    this))

    
(set jm_getPoints (fn jm_getPoints [this _frame]
    (error (JR/newException "AbstractMethodError" "getPoints"))))

(set jproto @{:java-type "VectorAnimationInterface" :java-interfaces ["IndexedAnimationInterface" "ColorCompositeInterface" ] :jm_getPoints jm_getPoints :jm_getPoints_1 jm_getPoints})


