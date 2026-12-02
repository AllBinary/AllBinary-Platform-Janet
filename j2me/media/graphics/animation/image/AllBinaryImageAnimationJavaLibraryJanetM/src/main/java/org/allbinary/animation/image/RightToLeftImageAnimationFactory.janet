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
(defn- PrimitiveIntUtil/jm_getArrayInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/PrimitiveIntUtil" "jm_getArrayInstance" args))
(import ./BaseImageAnimationFactory :as BaseImageAnimationFactory)
(defn- RightToLeftImageAnimation/jnew_2 [& args] (JR/call jfile "./RightToLeftImageAnimation" "jnew_2" args))
(defn- AdjustedRightToLeftImageAnimation/jnew_4 [& args] (JR/call jfile "./AdjustedRightToLeftImageAnimation" "jnew_4" args))

# Java class RightToLeftImageAnimationFactory
(var jproto nil)
(var jnew_4 nil)
(var jm_getInstance nil)

    
(set jnew_4 (fn jnew_4 [_image _dx _dy _animationBehaviorFactory]
    (var this (JR/constructorTable @{:jclass "RightToLeftImageAnimationFactory" :jname "org.allbinary.animation.image.RightToLeftImageAnimationFactory"} jproto))
        (JR/initReceiver this BaseImageAnimationFactory/jproto BaseImageAnimationFactory/jnew_7 _image (PrimitiveIntUtil/jm_getArrayInstance) (JR/invoke _image :jm_getWidth) (JR/invoke _image :jm_getHeight) _dx _dy _animationBehaviorFactory)
    this))
    
(set jm_getInstance (fn jm_getInstance [this _instanceId]
        (var _scaledImage (JR/invoke (this :f_animationFactoryImageScaleUtil) :jm_createImage (JR/invoke this :jm_getImage) ((this :f_animationFactoryInitializationVisitor) :f_width) ((this :f_animationFactoryInitializationVisitor) :f_height) ((this :f_scaleProperties) :f_scaleWidth) ((this :f_scaleProperties) :f_scaleHeight)))
        (if (or (not= ((this :f_animationFactoryInitializationVisitor) :f_dx) 0) (not= ((this :f_animationFactoryInitializationVisitor) :f_dy) 0))
            (do
            (JR/invoke (this :f_animationFactoryImageScaleUtil) :jm_processAdjust this)
            (break (AdjustedRightToLeftImageAnimation/jnew_4 _scaledImage ((this :f_animationFactoryInitializationVisitor) :f_dx) ((this :f_animationFactoryInitializationVisitor) :f_dy) (JR/invoke (this :f_animationBehaviorFactory) :jm_getOrCreateInstance))))
            (do
            (break (RightToLeftImageAnimation/jnew_2 _scaledImage (JR/invoke (this :f_animationBehaviorFactory) :jm_getOrCreateInstance)))))))

(set jproto (table/setproto @{:java-type "RightToLeftImageAnimationFactory" :java-interfaces [] :jm_getInstance jm_getInstance :jm_getInstance_1 jm_getInstance} BaseImageAnimationFactory/jproto))


