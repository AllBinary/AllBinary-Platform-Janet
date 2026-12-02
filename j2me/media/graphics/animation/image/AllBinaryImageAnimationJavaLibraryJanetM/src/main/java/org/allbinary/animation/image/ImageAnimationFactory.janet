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
(defn- AnimationBehaviorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehaviorFactory" "jm_getInstance" args))
(defn- OpenGLUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLUtil" "jm_getInstance" args))
(defn- PrimitiveIntUtil/jm_getArrayInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/PrimitiveIntUtil" "jm_getArrayInstance" args))
(import ./BaseImageAnimationFactory :as BaseImageAnimationFactory)
(defn- ImageAnimation/jnew_2 [& args] (JR/call jfile "./ImageAnimation" "jnew_2" args))
(defn- AdjustedImageAnimation/jnew_4 [& args] (JR/call jfile "./AdjustedImageAnimation" "jnew_4" args))

# Java class ImageAnimationFactory
(var jproto nil)
(var jnew_6 nil)
(var jm_createFactory nil)
(var jm_getInstance nil)

    
(set jm_createFactory (fn jm_createFactory [_image]
        (jnew_6 _image (JR/invoke _image :jm_getWidth) (JR/invoke _image :jm_getHeight) 0 0 (AnimationBehaviorFactory/jm_getInstance))))
    
(set jnew_6 (fn jnew_6 [_image _width _height _dx _dy _animationBehaviorFactory]
    (var this (JR/constructorTable @{:jclass "ImageAnimationFactory" :jname "org.allbinary.animation.image.ImageAnimationFactory"} jproto))
        (JR/initReceiver this BaseImageAnimationFactory/jproto BaseImageAnimationFactory/jnew_7 _image (PrimitiveIntUtil/jm_getArrayInstance) _width _height _dx _dy _animationBehaviorFactory)
    this))
    
(set jm_getInstance (fn jm_getInstance [this _instanceId]
        (var _scaledImage (JR/invoke (this :f_animationFactoryImageScaleUtil) :jm_createImage (JR/invoke this :jm_getImage) ((this :f_animationFactoryInitializationVisitor) :f_width) ((this :f_animationFactoryInitializationVisitor) :f_height) ((this :f_scaleProperties) :f_scaleWidth) ((this :f_scaleProperties) :f_scaleHeight)))
        (var _openGLUtil (OpenGLUtil/jm_getInstance))
        (set _scaledImage (JR/invoke _openGLUtil :jm_addImage _scaledImage))
        (if (or (not= ((this :f_animationFactoryInitializationVisitor) :f_dx) 0) (not= ((this :f_animationFactoryInitializationVisitor) :f_dy) 0))
            (do
            (JR/invoke (this :f_animationFactoryImageScaleUtil) :jm_processAdjust this)
            (break (AdjustedImageAnimation/jnew_4 _scaledImage ((this :f_animationFactoryInitializationVisitor) :f_dx) ((this :f_animationFactoryInitializationVisitor) :f_dy) (JR/invoke (this :f_animationBehaviorFactory) :jm_getOrCreateInstance))))
            (do
            (break (ImageAnimation/jnew_2 _scaledImage (JR/invoke (this :f_animationBehaviorFactory) :jm_getOrCreateInstance)))))))

(set jproto (table/setproto @{:java-type "ImageAnimationFactory" :java-interfaces [] :jm_getInstance jm_getInstance :jm_getInstance_1 jm_getInstance} BaseImageAnimationFactory/jproto))


