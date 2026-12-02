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
# package org.allbinary.animation.image.sprite

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./SpriteIndexedAnimation :as SpriteIndexedAnimation)

# Java class AdjustedSpriteIndexedAnimation
(var jproto nil)
(var jnew_6 nil)
(var jm_paintFrame nil)
(var jm_paintXY nil)
(var jm_paint nil)

    
(set jnew_6 (fn jnew_6 [_sprite _image _basicColorArray _dx _dy _animationBehavior]
    (var this (JR/constructorTable @{:jclass "AdjustedSpriteIndexedAnimation" :jname "org.allbinary.animation.image.sprite.AdjustedSpriteIndexedAnimation" :f_dx 0 :f_dy 0} jproto))
        (JR/initReceiver this SpriteIndexedAnimation/jproto SpriteIndexedAnimation/jnew_4 _sprite _image _basicColorArray _animationBehavior)
    
    
        (set (this :f_dx) _dx)
        (set (this :f_dy) _dy)
    this))
    
(set jm_paintFrame (fn jm_paintFrame [this _graphics _frame _x _y]
        (JR/invoke this :jm_setFrame _frame)
        (JR/invoke (this :f_sprite) :jm_setPosition (JR/i32 (+ _x (this :f_dx))) (JR/i32 (+ _y (this :f_dy))))
        (JR/invokeFrom SpriteIndexedAnimation/jproto this :jm_paint _graphics)))
    
(set jm_paintXY (fn jm_paintXY [this _g _x _y]
        (JR/invoke (this :f_sprite) :jm_setPosition (JR/i32 (+ _x (this :f_dx))) (JR/i32 (+ _y (this :f_dy))))
        (JR/invokeFrom SpriteIndexedAnimation/jproto this :jm_paint _g)))
    
(set jm_paint (fn jm_paint [this _g]
        (JR/invoke (this :f_sprite) :jm_setPosition (this :f_dx) (this :f_dy))
        (JR/invokeFrom SpriteIndexedAnimation/jproto this :jm_paint _g)))

(set jproto (table/setproto @{:java-type "AdjustedSpriteIndexedAnimation" :java-interfaces [] :jm_paintFrame jm_paintFrame :types_jm_paintFrame_4 ["Any" "Graphics" "INT" "INT" "INT" ]  :jm_paintFrame_4 jm_paintFrame :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint} SpriteIndexedAnimation/jproto))


