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
(import ../../../../../org/allbinary/animation/image/BaseImageAnimationFactory :as BaseImageAnimationFactory)
(defn- BasicColorUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- AnimationFactorySpriteScaleUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/image/sprite/AnimationFactorySpriteScaleUtil" "jm_getInstance" args))
(defn- PrimitiveIntUtil/jm_getArrayInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/PrimitiveIntUtil" "jm_getArrayInstance" args))
(defn- SpriteIndexedAnimation/jnew_4 [& args] (JR/call jfile "./SpriteIndexedAnimation" "jnew_4" args))
(defn- AdjustedSpriteIndexedAnimation/jnew_6 [& args] (JR/call jfile "./AdjustedSpriteIndexedAnimation" "jnew_6" args))

# Java class OneRowSpriteIndexedAnimationFactory
(var jproto nil)
(var jnew_7 nil)
(var jm_createFactoryDX nil)
(var jm_createFactoryDXY nil)
(var jm_createFactoryWH nil)
(var jm_createFactory nil)
(var jm_init nil)
(var jm_initW nil)
(var jm_getInstance nil)

    
(set jm_createFactoryDX (fn jm_createFactoryDX [_image _dx _animationBehaviorFactory]
        (var _oneRowSpriteIndexedAnimationFactory (jnew_7 _image (PrimitiveIntUtil/jm_getArrayInstance) (JR/invoke _image :jm_getHeight) (JR/invoke _image :jm_getHeight) 0 0 _animationBehaviorFactory))
        (JR/invoke _oneRowSpriteIndexedAnimationFactory :jm_initW _dx)
        _oneRowSpriteIndexedAnimationFactory))
    
(set jm_createFactoryDXY (fn jm_createFactoryDXY [_image _dx _dy _animationBehaviorFactory]
        (var _oneRowSpriteIndexedAnimationFactory (jnew_7 _image (PrimitiveIntUtil/jm_getArrayInstance) (JR/invoke _image :jm_getHeight) (JR/invoke _image :jm_getHeight) 0 0 _animationBehaviorFactory))
        (JR/invoke _oneRowSpriteIndexedAnimationFactory :jm_init _dx _dy)
        _oneRowSpriteIndexedAnimationFactory))
    
(set jm_createFactoryWH (fn jm_createFactoryWH [_image _width _height _animationBehaviorFactory]
        (jnew_7 _image (PrimitiveIntUtil/jm_getArrayInstance) _width _height 0 0 _animationBehaviorFactory)))
    
(set jm_createFactory (fn jm_createFactory [_image _animationBehaviorFactory]
        (jnew_7 _image (PrimitiveIntUtil/jm_getArrayInstance) (JR/invoke _image :jm_getHeight) (JR/invoke _image :jm_getHeight) 0 0 _animationBehaviorFactory)))
    
(set jnew_7 (fn jnew_7 [_image _sequenceArray _width _height _dx _dy _animationBehaviorFactory]
    (var this (JR/constructorTable @{:jclass "OneRowSpriteIndexedAnimationFactory" :jname "org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory" :f_animationFactorySpriteScaleUtil nil} jproto))
        (JR/initReceiver this BaseImageAnimationFactory/jproto BaseImageAnimationFactory/jnew_7 _image _sequenceArray _width _height _dx _dy _animationBehaviorFactory)
    (put this :f_animationFactorySpriteScaleUtil (AnimationFactorySpriteScaleUtil/jm_getInstance))
    this))
    
(set jm_init (fn jm_init [this _dx _dy]
        (set ((this :f_animationFactoryInitializationVisitor) :f_dx) _dx)
        (set ((this :f_animationFactoryInitializationVisitor) :f_dy) _dy)))
    
(set jm_initW (fn jm_initW [this _dx]
        (JR/invoke this :jm_init _dx 0)
        (set ((this :f_animationFactoryInitializationVisitor) :f_dx) (JR/i32 (+ ((this :f_animationFactoryInitializationVisitor) :f_dx) (JR/i32 (- (brshift ((this :f_animationFactoryInitializationVisitor) :f_width) 2))))))))
    
(set jm_getInstance (fn jm_getInstance [this _instanceId]
        (var _sprite (JR/invoke (this :f_animationFactorySpriteScaleUtil) :jm_createImage (JR/invoke this :jm_getImage) ((this :f_animationFactoryInitializationVisitor) :f_width) ((this :f_animationFactoryInitializationVisitor) :f_height) ((this :f_scaleProperties) :f_scaleWidth) ((this :f_scaleProperties) :f_scaleHeight)))
        (if (or (not= ((this :f_animationFactoryInitializationVisitor) :f_dx) 0) (not= ((this :f_animationFactoryInitializationVisitor) :f_dy) 0))
            (do
            (break (AdjustedSpriteIndexedAnimation/jnew_6 _sprite (JR/invoke this :jm_getImage) ((BasicColorUtil/jm_getInstance) :f_ZERO_ARRAY) ((this :f_animationFactoryInitializationVisitor) :f_dx) ((this :f_animationFactoryInitializationVisitor) :f_dy) (JR/invoke (this :f_animationBehaviorFactory) :jm_getOrCreateInstance))))
            (do
            (break (SpriteIndexedAnimation/jnew_4 _sprite (JR/invoke this :jm_getImage) ((BasicColorUtil/jm_getInstance) :f_ZERO_ARRAY) (JR/invoke (this :f_animationBehaviorFactory) :jm_getOrCreateInstance)))))))

(set jproto (table/setproto @{:java-type "OneRowSpriteIndexedAnimationFactory" :java-interfaces [] :jm_init jm_init :jm_init_2 jm_init :jm_initW jm_initW :jm_initW_1 jm_initW :jm_getInstance jm_getInstance :jm_getInstance_1 jm_getInstance} BaseImageAnimationFactory/jproto))


