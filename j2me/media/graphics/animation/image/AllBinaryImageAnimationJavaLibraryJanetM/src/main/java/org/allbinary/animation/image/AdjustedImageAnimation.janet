# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.animation.image

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./ImageAnimation :as ImageAnimation)

# Java class AdjustedImageAnimation
(var jproto nil)
(var jnew_4 nil)
(var jm_init nil)
(var jm_paintXY nil)
(var jm_setDx nil)
(var jm_getDx nil)
(var jm_setDy nil)
(var jm_getDy nil)

    
(set jnew_4 (fn jnew_4 [_image _dx _dy _animationBehavior]
    (var this (JR/constructorTable @{:jclass "AdjustedImageAnimation" :jname "org.allbinary.animation.image.AdjustedImageAnimation" :f_dx 0 :f_dy 0} jproto))
        (JR/initReceiver this ImageAnimation/jproto ImageAnimation/jnew_2 _image _animationBehavior)
    
    
        (JR/invoke this :jm_init _dx _dy)
    this))
    
(set jm_init (fn jm_init [this _dx _dy]
        (JR/invoke this :jm_setDx _dx)
        (JR/invoke this :jm_setDy _dy)))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (JR/invokeFrom ImageAnimation/jproto this :jm_paintXY _graphics (JR/i32 (+ _x (this :f_dx))) (JR/i32 (+ _y (this :f_dy))))))
    
(set jm_setDx (fn jm_setDx [this _dx]
        (set (this :f_dx) _dx)))
    
(set jm_getDx (fn jm_getDx [this]
        (this :f_dx)))
    
(set jm_setDy (fn jm_setDy [this _dy]
        (set (this :f_dy) _dy)))
    
(set jm_getDy (fn jm_getDy [this]
        (this :f_dy)))

(set jproto (table/setproto @{:java-type "AdjustedImageAnimation" :java-interfaces [] :jm_init jm_init :jm_init_2 jm_init :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY :jm_setDx jm_setDx :jm_setDx_1 jm_setDx :jm_getDx jm_getDx :jm_getDx_0 jm_getDx :jm_setDy jm_setDy :jm_setDy_1 jm_setDy :jm_getDy jm_getDy :jm_getDy_0 jm_getDy} ImageAnimation/jproto))


