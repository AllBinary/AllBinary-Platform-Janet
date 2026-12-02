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
# package org.allbinary.animation.image

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./ImageBaseRotationAnimation :as ImageBaseRotationAnimation)

# Java class AdjustedImageBaseRotationAnimation
(var jproto nil)
(var jnew_6 nil)
(var jm_init nil)
(var jm_paintXY nil)

    
(set jnew_6 (fn jnew_6 [_image _angleInfo _totalAngle _dx _dy _animationBehavior]
    (var this (JR/constructorTable @{:jclass "AdjustedImageBaseRotationAnimation" :jname "org.allbinary.animation.image.AdjustedImageBaseRotationAnimation" :f_dx 0 :f_dy 0} jproto))
        (JR/initReceiver this ImageBaseRotationAnimation/jproto ImageBaseRotationAnimation/jnew_4 _image _angleInfo _totalAngle _animationBehavior)
    
    
        (JR/invoke this :jm_init _dx _dy)
    this))
    
(set jm_init (fn jm_init [this _dx _dy]
        (set (this :f_dx) _dx)
        (set (this :f_dy) _dy)))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (JR/invokeFrom ImageBaseRotationAnimation/jproto this :jm_paintXY _graphics (JR/i32 (+ _x (this :f_dx))) (JR/i32 (+ _y (this :f_dy))))))

(set jproto (table/setproto @{:java-type "AdjustedImageBaseRotationAnimation" :java-interfaces [] :jm_init jm_init :jm_init_2 jm_init :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY} ImageBaseRotationAnimation/jproto))


