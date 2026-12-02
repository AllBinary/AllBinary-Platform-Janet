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
(import ./InitUpdatePaintable :as InitUpdatePaintable)

# Java class AnimationCompositePaintable
(var jproto nil)
(var jnew_1 nil)
(var jm_paint nil)
(var jm_paintThreed nil)

    
(set jnew_1 (fn jnew_1 [_animationInterface]
    (var this (JR/constructorTable @{:jclass "AnimationCompositePaintable" :jname "org.allbinary.graphics.paint.AnimationCompositePaintable" :f_animationInterface nil} jproto))
    (JR/initReceiver this InitUpdatePaintable/jproto InitUpdatePaintable/jnew_0)
    
        (set (this :f_animationInterface) _animationInterface)
    this))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_animationInterface) :jm_paintXY _graphics 0 0)))
    
(set jm_paintThreed (fn jm_paintThreed [this _graphics]
        (JR/invoke (this :f_animationInterface) :jm_paintThreedXYZ _graphics 0 0 0)))

(set jproto (table/setproto @{:java-type "AnimationCompositePaintable" :java-interfaces [] :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_paintThreed jm_paintThreed :types_jm_paintThreed_1 ["Any" "Graphics" ]  :jm_paintThreed_1 jm_paintThreed} InitUpdatePaintable/jproto))


