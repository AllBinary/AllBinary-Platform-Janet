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
(import ../../../../../org/allbinary/animation/RotationAnimation :as RotationAnimation)
(defn- PrimitiveIntUtil/jm_getArrayInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/PrimitiveIntUtil" "jm_getArrayInstance" args))
(defn- CircularIndexUtil/jm_createInstance [& args] (JR/call jfile "../../../../../org/allbinary/util/CircularIndexUtil" "jm_createInstance" args))

# Java class HackRotationSpriteIndexedAnimation
(var jproto nil)
(var jnew_4 nil)
(var jm_getAnimationSize nil)
(var jm_paintFrame nil)
(var jm_paintXY nil)
(var jm_paint nil)
(var jm_nextRotation nil)
(var jm_previousRotation nil)
(var jm_getSize nil)
(var jm_setFrame nil)
(var jm_getFrame nil)
(var jm_setSequence nil)
(var jm_getSequence nil)

    
(set jnew_4 (fn jnew_4 [_sprite _image _angleInfo _animationBehavior]
    (var this (JR/constructorTable @{:jclass "HackRotationSpriteIndexedAnimation" :jname "org.allbinary.animation.image.sprite.HackRotationSpriteIndexedAnimation" :f_sprite nil :f_image nil} jproto))
        (JR/initReceiver this RotationAnimation/jproto RotationAnimation/jnew_3 _angleInfo (CircularIndexUtil/jm_createInstance (JR/idiv 360 (JR/invoke (JR/invoke _angleInfo :jm_getAngleIncrementInfo) :jm_getAngleIncrement))) _animationBehavior)
    
    
        (set (this :f_sprite) _sprite)
        (set (this :f_image) _image)
    this))
    
(set jm_getAnimationSize (fn jm_getAnimationSize [this]
        (JR/invoke this :jm_getSize)))
    
(set jm_paintFrame (fn jm_paintFrame [this _g _frame _x _y]
        (JR/invoke this :jm_setFrame _frame)
        (JR/invoke this :jm_paintXY _g _x _y)))
    
(set jm_paintXY (fn jm_paintXY [this _g _x _y]
        (JR/invoke (this :f_sprite) :jm_setPosition _x _y)
        (JR/invoke this :jm_paint _g)))
    
(set jm_paint (fn jm_paint [this _g]
        (JR/invoke (this :f_sprite) :jm_paint _g)))
    
(set jm_nextRotation (fn jm_nextRotation [this]
        (JR/invoke (this :f_sprite) :jm_nextFrame)))
    
(set jm_previousRotation (fn jm_previousRotation [this]
        (JR/invoke (this :f_sprite) :jm_prevFrame)))
    
(set jm_getSize (fn jm_getSize [this]
        (JR/invoke (this :f_sprite) :jm_getRawFrameCount)))
    
(set jm_setFrame (fn jm_setFrame [this _frame]
        (JR/invoke (this :f_sprite) :jm_setFrame _frame)))
    
(set jm_getFrame (fn jm_getFrame [this]
        (JR/invoke (this :f_sprite) :jm_getFrame)))
    
(set jm_setSequence (fn jm_setSequence [this _sequence]
    nil))
    
(set jm_getSequence (fn jm_getSequence [this]
        (PrimitiveIntUtil/jm_getArrayInstance)))

(set jproto (table/setproto @{:java-type "HackRotationSpriteIndexedAnimation" :java-interfaces [] :jm_getAnimationSize jm_getAnimationSize :jm_getAnimationSize_0 jm_getAnimationSize :jm_paintFrame jm_paintFrame :types_jm_paintFrame_4 ["Any" "Graphics" "INT" "INT" "INT" ]  :jm_paintFrame_4 jm_paintFrame :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_nextRotation jm_nextRotation :jm_nextRotation_0 jm_nextRotation :jm_previousRotation jm_previousRotation :jm_previousRotation_0 jm_previousRotation :jm_getSize jm_getSize :jm_getSize_0 jm_getSize :jm_setFrame jm_setFrame :jm_setFrame_1 jm_setFrame :jm_getFrame jm_getFrame :jm_getFrame_0 jm_getFrame :jm_setSequence jm_setSequence :jm_setSequence_1 jm_setSequence :jm_getSequence jm_getSequence :jm_getSequence_0 jm_getSequence} RotationAnimation/jproto))


