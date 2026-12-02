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
(defn- AnimationFactorySpriteScaleUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/image/sprite/AnimationFactorySpriteScaleUtil" "jm_getInstance" args))
(defn- PrimitiveIntUtil/jm_getArrayInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/PrimitiveIntUtil" "jm_getArrayInstance" args))
(defn- SpriteIndexedAnimation/jnew_4 [& args] (JR/call jfile "./SpriteIndexedAnimation" "jnew_4" args))

# Java class ColorCompositeSpriteIndexedAnimationFactory
(var jproto nil)
(var jnew_5 nil)
(var jm_getInstance nil)
(var jm_getInstanceAnimation nil)

    
(set jnew_5 (fn jnew_5 [_image _basicColorArray _width _height _animationBehaviorFactory]
    (var this (JR/constructorTable @{:jclass "ColorCompositeSpriteIndexedAnimationFactory" :jname "org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory" :f_animationFactorySpriteScaleUtil nil :f_basicColorArray nil} jproto))
        (JR/initReceiver this BaseImageAnimationFactory/jproto BaseImageAnimationFactory/jnew_7 _image (PrimitiveIntUtil/jm_getArrayInstance) _width _height 0 0 _animationBehaviorFactory)
    (put this :f_animationFactorySpriteScaleUtil (AnimationFactorySpriteScaleUtil/jm_getInstance))
    
        (set (this :f_basicColorArray) _basicColorArray)
    this))
    
(set jm_getInstance (fn jm_getInstance [this _instanceId]
        (var _sprite (JR/invoke (this :f_animationFactorySpriteScaleUtil) :jm_createImage (JR/invoke this :jm_getImage) ((this :f_animationFactoryInitializationVisitor) :f_width) ((this :f_animationFactoryInitializationVisitor) :f_height) ((this :f_scaleProperties) :f_scaleWidth) ((this :f_scaleProperties) :f_scaleHeight)))
        (SpriteIndexedAnimation/jnew_4 _sprite (JR/invoke this :jm_getImage) (this :f_basicColorArray) (JR/invoke (this :f_animationBehaviorFactory) :jm_getOrCreateInstance))))
    
(set jm_getInstanceAnimation (fn jm_getInstanceAnimation [this _animationInterface]
        (JR/invoke this :jm_getInstance 0)))

(set jproto (table/setproto @{:java-type "ColorCompositeSpriteIndexedAnimationFactory" :java-interfaces ["ProceduralAnimationInterfaceFactoryInterface" ] :jm_getInstance jm_getInstance :jm_getInstance_1 jm_getInstance :jm_getInstanceAnimation jm_getInstanceAnimation :types_jm_getInstanceAnimation_1 ["Any" "Animation" ]  :jm_getInstanceAnimation_1 jm_getInstanceAnimation} BaseImageAnimationFactory/jproto))


