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
(defn- AndroidUtil/jm_isAndroid [& args] (JR/call jfile "../../../../../org/allbinary/AndroidUtil" "jm_isAndroid" args))
(import ../../../../../org/allbinary/animation/image/BaseImageAnimationFactory :as BaseImageAnimationFactory)
(defn- BasicColorUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- AnimationFactorySpriteScaleUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/image/sprite/AnimationFactorySpriteScaleUtil" "jm_getInstance" args))
(defn- PrimitiveIntUtil/jm_getArrayInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/PrimitiveIntUtil" "jm_getArrayInstance" args))
(defn- SpriteIndexedAnimation/jnew_4 [& args] (JR/call jfile "./SpriteIndexedAnimation" "jnew_4" args))
(defn- AdjustedSpriteIndexedAnimation/jnew_6 [& args] (JR/call jfile "./AdjustedSpriteIndexedAnimation" "jnew_6" args))

# Java class SpriteIndexedAnimationFactory
(var jproto nil)
(var jnew_8 nil)
(var jm_createCWHDXY nil)
(var jm_createCWH nil)
(var jm_createWH nil)
(var jm_initHWH nil)
(var jm_getInstance nil)
(var jm_getInstanceAnimation nil)

    
(set jm_createCWHDXY (fn jm_createCWHDXY [_image _basicColorArray _width _height _dx _dy _animationBehaviorFactory]
        (jnew_8 _image _basicColorArray (PrimitiveIntUtil/jm_getArrayInstance) _width _height _dx _dy _animationBehaviorFactory)))
    
(set jm_createCWH (fn jm_createCWH [_image _basicColorArray _width _height _animationBehaviorFactory]
        (var _spriteIndexedAnimationFactory (jnew_8 _image _basicColorArray (PrimitiveIntUtil/jm_getArrayInstance) _width _height 0 0 _animationBehaviorFactory))
        (JR/invoke _spriteIndexedAnimationFactory :jm_initHWH)
        _spriteIndexedAnimationFactory))
    
(set jm_createWH (fn jm_createWH [_image _width _height _animationBehaviorFactory]
        (jnew_8 _image ((BasicColorUtil/jm_getInstance) :f_ZERO_ARRAY) (PrimitiveIntUtil/jm_getArrayInstance) _width _height 0 0 _animationBehaviorFactory)))
    
(set jnew_8 (fn jnew_8 [_image _basicColorArray _sequenceArray _width _height _dx _dy _animationBehaviorFactory]
    (var this (JR/constructorTable @{:jclass "SpriteIndexedAnimationFactory" :jname "org.allbinary.animation.image.sprite.SpriteIndexedAnimationFactory" :f_animationFactorySpriteScaleUtil nil :f_basicColorArray nil} jproto))
        (JR/initReceiver this BaseImageAnimationFactory/jproto BaseImageAnimationFactory/jnew_7 _image _sequenceArray _width _height _dx _dy _animationBehaviorFactory)
    (put this :f_animationFactorySpriteScaleUtil (AnimationFactorySpriteScaleUtil/jm_getInstance))
    (put this :f_basicColorArray ((BasicColorUtil/jm_getInstance) :f_ZERO_ARRAY))
        (set (this :f_basicColorArray) _basicColorArray)
    this))
    
(set jm_initHWH (fn jm_initHWH [this]
        (set ((this :f_animationFactoryInitializationVisitor) :f_dx) (JR/i32 (- (brshift ((this :f_animationFactoryInitializationVisitor) :f_width) 2))))
        (set ((this :f_animationFactoryInitializationVisitor) :f_dy) (JR/i32 (- (brshift ((this :f_animationFactoryInitializationVisitor) :f_height) 2))))
        (if (AndroidUtil/jm_isAndroid)
            (do
            (set ((this :f_animationFactoryInitializationVisitor) :f_dx) (JR/i32 (+ ((this :f_animationFactoryInitializationVisitor) :f_dx) 3)))))))
    
(set jm_getInstance (fn jm_getInstance [this _instanceId]
        (var _sprite (JR/invoke (this :f_animationFactorySpriteScaleUtil) :jm_createImage (JR/invoke this :jm_getImage) ((this :f_animationFactoryInitializationVisitor) :f_width) ((this :f_animationFactoryInitializationVisitor) :f_height) ((this :f_scaleProperties) :f_scaleWidth) ((this :f_scaleProperties) :f_scaleHeight)))
        (if (or (not= ((this :f_animationFactoryInitializationVisitor) :f_dx) 0) (not= ((this :f_animationFactoryInitializationVisitor) :f_dy) 0))
            (do
            (break (AdjustedSpriteIndexedAnimation/jnew_6 _sprite (JR/invoke this :jm_getImage) (this :f_basicColorArray) ((this :f_animationFactoryInitializationVisitor) :f_dx) ((this :f_animationFactoryInitializationVisitor) :f_dy) (JR/invoke (this :f_animationBehaviorFactory) :jm_getOrCreateInstance))))
            (do
            (break (SpriteIndexedAnimation/jnew_4 _sprite (JR/invoke this :jm_getImage) (this :f_basicColorArray) (JR/invoke (this :f_animationBehaviorFactory) :jm_getOrCreateInstance)))))))
    
(set jm_getInstanceAnimation (fn jm_getInstanceAnimation [this _animationInterface]
        (JR/invoke this :jm_getInstance 0)))

(set jproto (table/setproto @{:java-type "SpriteIndexedAnimationFactory" :java-interfaces ["ProceduralAnimationInterfaceFactoryInterface" ] :jm_initHWH jm_initHWH :jm_initHWH_0 jm_initHWH :jm_getInstance jm_getInstance :jm_getInstance_1 jm_getInstance :jm_getInstanceAnimation jm_getInstanceAnimation :types_jm_getInstanceAnimation_1 ["Any" "Animation" ]  :jm_getInstanceAnimation_1 jm_getInstanceAnimation} BaseImageAnimationFactory/jproto))


