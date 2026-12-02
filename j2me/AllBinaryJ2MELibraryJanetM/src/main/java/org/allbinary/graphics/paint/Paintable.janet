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
# package org.allbinary.graphics.paint

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class Paintable
(var jproto nil)
(var jnew_0 nil)
(var jm_setBasicColorP nil)
(var jm_paint nil)
(var jm_paintThreed nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Paintable" :jname "org.allbinary.graphics.paint.Paintable"} jproto))
    this))

    
(set jm_setBasicColorP (fn jm_setBasicColorP [this _basicColor]
    nil))
    
(set jm_paint (fn jm_paint [this _graphics]
    nil))
    
(set jm_paintThreed (fn jm_paintThreed [this _graphics]
    nil))

(set jproto @{:java-type "Paintable" :java-interfaces ["PaintableInterface" ] :jm_setBasicColorP jm_setBasicColorP :types_jm_setBasicColorP_1 ["Any" "BasicColor" ]  :jm_setBasicColorP_1 jm_setBasicColorP :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_paintThreed jm_paintThreed :types_jm_paintThreed_1 ["Any" "Graphics" ]  :jm_paintThreed_1 jm_paintThreed})


