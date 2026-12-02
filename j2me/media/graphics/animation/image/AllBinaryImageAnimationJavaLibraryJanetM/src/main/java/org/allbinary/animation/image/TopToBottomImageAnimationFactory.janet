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
(defn- TopToBottomImageAnimation/jnew_3 [& args] (JR/call jfile "./TopToBottomImageAnimation" "jnew_3" args))

# Java class TopToBottomImageAnimationFactory
(var jproto nil)
(var jnew_3 nil)
(var jm_getInstance nil)

    
(set jnew_3 (fn jnew_3 [_image _sequenceArray _animationBehaviorFactory]
    (var this (JR/constructorTable @{:jclass "TopToBottomImageAnimationFactory" :jname "org.allbinary.animation.image.TopToBottomImageAnimationFactory"} jproto))
        (JR/initReceiver this BaseImageAnimationFactory/jproto BaseImageAnimationFactory/jnew_7 _image _sequenceArray (JR/invoke _image :jm_getWidth) (JR/invoke _image :jm_getHeight) 0 0 _animationBehaviorFactory)
    this))
    
(set jm_getInstance (fn jm_getInstance [this _instanceId]
        (var _scaledImage (JR/invoke (this :f_animationFactoryImageScaleUtil) :jm_createImage (JR/invoke this :jm_getImage) ((this :f_animationFactoryInitializationVisitor) :f_width) ((this :f_animationFactoryInitializationVisitor) :f_height) ((this :f_scaleProperties) :f_scaleWidth) ((this :f_scaleProperties) :f_scaleHeight)))
        (TopToBottomImageAnimation/jnew_3 _scaledImage (JR/invoke this :jm_getSequenceArray) (JR/invoke (this :f_animationBehaviorFactory) :jm_getOrCreateInstance))))

(set jproto (table/setproto @{:java-type "TopToBottomImageAnimationFactory" :java-interfaces [] :jm_getInstance jm_getInstance :jm_getInstance_1 jm_getInstance} BaseImageAnimationFactory/jproto))


