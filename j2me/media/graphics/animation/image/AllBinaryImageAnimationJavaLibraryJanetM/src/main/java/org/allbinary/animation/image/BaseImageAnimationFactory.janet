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
(defn- NullAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/NullAnimationFactory" "jm_getFactoryInstance" args))
(defn- AnimationFactoryImageScaleUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/image/AnimationFactoryImageScaleUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- ScaleProperties/jstatic_instance [& args] (JR/call jfile "../../../../org/allbinary/media/ScaleProperties" "jstatic_instance" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- AnimationFactoryInitializationVisitor/jnew_0 [& args] (JR/call jfile "./AnimationFactoryInitializationVisitor" "jnew_0" args))

# Java class BaseImageAnimationFactory
(var jproto nil)
(var jnew_7 nil)
(var jm_createFactoryBase nil)
(var jm_getInstance nil)
(var jm_getImage nil)
(var jm_getSequenceArray nil)
(var jm_setInitialScale nil)
(var jm_getAnimationFactoryInitializationVisitorP nil)
(var jm_getScalePropertiesP nil)
(var jm_toString nil)

    
(set jm_createFactoryBase (fn jm_createFactoryBase [_image _sequenceArray _width _height _animationBehaviorFactory]
        (jnew_7 _image _sequenceArray _width _height 0 0 _animationBehaviorFactory)))
    
(set jnew_7 (fn jnew_7 [_image _sequenceArray _width _height _dx _dy _animationBehaviorFactory]
    (var this (JR/constructorTable @{:jclass "BaseImageAnimationFactory" :jname "org.allbinary.animation.image.BaseImageAnimationFactory" :f_animationFactoryImageScaleUtil nil :f_image nil :f_animationBehaviorFactory nil :f_sequenceArray nil :f_animationFactoryInitializationVisitor nil :f_scaleProperties nil} jproto))
    (put this :f_animationFactoryImageScaleUtil (AnimationFactoryImageScaleUtil/jm_getInstance))
    
    
    
    
    (put this :f_scaleProperties (ScaleProperties/jstatic_instance))
        (set (this :f_animationFactoryInitializationVisitor) (AnimationFactoryInitializationVisitor/jnew_0))
        (set (this :f_image) _image)
        (set ((this :f_animationFactoryInitializationVisitor) :f_width) _width)
        (set ((this :f_animationFactoryInitializationVisitor) :f_height) _height)
        (set (this :f_animationBehaviorFactory) _animationBehaviorFactory)
        (set (this :f_sequenceArray) _sequenceArray)
        (set ((this :f_animationFactoryInitializationVisitor) :f_dx) _dx)
        (set ((this :f_animationFactoryInitializationVisitor) :f_dy) _dy)
    this))
    
(set jm_getInstance (fn jm_getInstance [this _instanceId]
        (JR/invoke (NullAnimationFactory/jm_getFactoryInstance) :jm_getInstance _instanceId)))
    
(set jm_getImage (fn jm_getImage [this]
        (this :f_image)))
    
(set jm_getSequenceArray (fn jm_getSequenceArray [this]
        (this :f_sequenceArray)))
    
(set jm_setInitialScale (fn jm_setInitialScale [this _scaleProperties]
        (set (this :f_scaleProperties) _scaleProperties)
        (if ((this :f_scaleProperties) :f_shouldScale)
            (do
            (set ((this :f_scaleProperties) :f_scaleWidth) (JR/d2i (* ((this :f_animationFactoryInitializationVisitor) :f_width) ((this :f_scaleProperties) :f_scaleX))))
            (set ((this :f_scaleProperties) :f_scaleHeight) (JR/d2i (* ((this :f_animationFactoryInitializationVisitor) :f_height) ((this :f_scaleProperties) :f_scaleY)))))
            (do
            nil))))
    
(set jm_getAnimationFactoryInitializationVisitorP (fn jm_getAnimationFactoryInitializationVisitorP [this]
        (this :f_animationFactoryInitializationVisitor)))
    
(set jm_getScalePropertiesP (fn jm_getScalePropertiesP [this]
        (this :f_scaleProperties)))
    
(set jm_toString (fn jm_toString [this]
        (var _commonSeps (CommonSeps/jm_getInstance))
        (var _commonLabels (CommonLabels/jm_getInstance))
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append (JR/objectToString this))
        (JR/invoke _stringBuffer :jm_append (_commonLabels :f_HEIGHT_LABEL))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (this :f_image) :jm_getHeight))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_animationFactoryInitializationVisitor) :jm_toString))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto @{:java-type "BaseImageAnimationFactory" :java-interfaces ["AnimationInterfaceFactoryInterface" ] :jm_getInstance jm_getInstance :jm_getInstance_1 jm_getInstance :jm_getImage jm_getImage :jm_getImage_0 jm_getImage :jm_getSequenceArray jm_getSequenceArray :jm_getSequenceArray_0 jm_getSequenceArray :jm_setInitialScale jm_setInitialScale :types_jm_setInitialScale_1 ["Any" "ScaleProperties" ]  :jm_setInitialScale_1 jm_setInitialScale :jm_getAnimationFactoryInitializationVisitorP jm_getAnimationFactoryInitializationVisitorP :jm_getAnimationFactoryInitializationVisitorP_0 jm_getAnimationFactoryInitializationVisitorP :jm_getScalePropertiesP jm_getScalePropertiesP :jm_getScalePropertiesP_0 jm_getScalePropertiesP :jm_toString jm_toString :jm_toString_0 jm_toString})


