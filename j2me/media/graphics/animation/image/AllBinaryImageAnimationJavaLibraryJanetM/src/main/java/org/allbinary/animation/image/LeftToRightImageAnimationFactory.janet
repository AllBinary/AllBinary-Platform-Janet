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
(import ./BaseImageAnimationFactory :as BaseImageAnimationFactory)
(defn- LeftToRightImageAnimation/jnew_3 [& args] (JR/call jfile "./LeftToRightImageAnimation" "jnew_3" args))
(defn- AdjustedLeftToRightImageAnimation/jnew_5 [& args] (JR/call jfile "./AdjustedLeftToRightImageAnimation" "jnew_5" args))

# Java class LeftToRightImageAnimationFactory
(var jproto nil)
(var jnew_5 nil)
(var jm_getInstance nil)

    
(set jnew_5 (fn jnew_5 [_image _sequenceArray _dx _dy _animationBehaviorFactory]
    (var this (JR/constructorTable @{:jclass "LeftToRightImageAnimationFactory" :jname "org.allbinary.animation.image.LeftToRightImageAnimationFactory"} jproto))
        (JR/initReceiver this BaseImageAnimationFactory/jproto BaseImageAnimationFactory/jnew_7 _image _sequenceArray (JR/invoke _image :jm_getWidth) (JR/invoke _image :jm_getHeight) _dx _dy _animationBehaviorFactory)
    this))
    
(set jm_getInstance (fn jm_getInstance [this _instanceId]
        (var _scaledImage (JR/invoke (this :f_animationFactoryImageScaleUtil) :jm_createImage (JR/invoke this :jm_getImage) ((this :f_animationFactoryInitializationVisitor) :f_width) ((this :f_animationFactoryInitializationVisitor) :f_height) ((this :f_scaleProperties) :f_scaleWidth) ((this :f_scaleProperties) :f_scaleHeight)))
        (if (or (not= ((this :f_animationFactoryInitializationVisitor) :f_dx) 0) (not= ((this :f_animationFactoryInitializationVisitor) :f_dy) 0))
            (do
            (JR/invoke (this :f_animationFactoryImageScaleUtil) :jm_processAdjust this)
            (break (AdjustedLeftToRightImageAnimation/jnew_5 _scaledImage (JR/invoke this :jm_getSequenceArray) ((this :f_animationFactoryInitializationVisitor) :f_dx) ((this :f_animationFactoryInitializationVisitor) :f_dy) (JR/invoke (this :f_animationBehaviorFactory) :jm_getOrCreateInstance))))
            (do
            (break (LeftToRightImageAnimation/jnew_3 _scaledImage (JR/invoke this :jm_getSequenceArray) (JR/invoke (this :f_animationBehaviorFactory) :jm_getOrCreateInstance)))))))

(set jproto (table/setproto @{:java-type "LeftToRightImageAnimationFactory" :java-interfaces [] :jm_getInstance jm_getInstance :jm_getInstance_1 jm_getInstance} BaseImageAnimationFactory/jproto))


