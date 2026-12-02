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
# package org.allbinary.game.part

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/animation/AnimationInterfaceCompositeInterface :as AnimationInterfaceCompositeInterface)
(import ../../../../org/allbinary/graphics/paint/PaintableInterface :as PaintableInterface)

# Java class PartInterface
(var jproto nil)
(var jnew_0 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "PartInterface" :jname "org.allbinary.game.part.PartInterface"} jproto))
    this))


(set jproto @{:java-type "PartInterface" :java-interfaces ["PaintableInterface" "AnimationInterfaceCompositeInterface" ] })


