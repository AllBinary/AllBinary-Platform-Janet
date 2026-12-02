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
(defn- NullImage/jstatic_NULL_IMAGE_ARRAY [& args] (JR/call jfile "../../../../javax/microedition/lcdui/NullImage" "jstatic_NULL_IMAGE_ARRAY" args))
(defn- DisposalUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/DisposalUtil" "jm_getInstance" args))
(import ../../../../org/allbinary/animation/RotationAnimation :as RotationAnimation)
(defn- Anchor/jstatic_TOP_LEFT [& args] (JR/call jfile "../../../../org/allbinary/graphics/Anchor" "jstatic_TOP_LEFT" args))
(defn- PrimitiveIntUtil/jm_getArrayInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/PrimitiveIntUtil" "jm_getArrayInstance" args))
(defn- ImageModifierUtil/jm_getInstanceOrCreate [& args] (JR/call jfile "../../../../org/allbinary/media/image/ImageModifierUtil" "jm_getInstanceOrCreate" args))
(defn- CircularIndexUtil/jm_createInstance [& args] (JR/call jfile "../../../../org/allbinary/util/CircularIndexUtil" "jm_createInstance" args))

# Java class ImageArrayBaseRotationAnimation
(var jproto nil)
(var jnew_3 nil)
(var jm_getAnimationSize nil)
(var jm_setAlpha nil)
(var jm_nextRotation nil)
(var jm_previousRotation nil)
(var jm_setFrame nil)
(var jm_setSequence nil)
(var jm_getSequence nil)
(var jm_setImageArray nil)
(var jm_paintXY nil)
(var jm_close nil)
(var jm_finalize nil)

    
(set jnew_3 (fn jnew_3 [_originalImageArray _angleInfo _animationBehavior]
    (var this (JR/constructorTable @{:jclass "ImageArrayBaseRotationAnimation" :jname "org.allbinary.animation.image.ImageArrayBaseRotationAnimation" :f_imageModifierUtil nil :f_originalImageArray nil :f_imageArray nil :f_currentImage nil :f_totalFrames 0 :f_anchor 0} jproto))
        (JR/initReceiver this RotationAnimation/jproto RotationAnimation/jnew_3 _angleInfo (CircularIndexUtil/jm_createInstance (JR/idiv 360 (JR/invoke (JR/invoke _angleInfo :jm_getAngleIncrementInfo) :jm_getAngleIncrement))) _animationBehavior)
    (put this :f_imageModifierUtil (ImageModifierUtil/jm_getInstanceOrCreate))
    
    (put this :f_imageArray (NullImage/jstatic_NULL_IMAGE_ARRAY))
    
    
    (put this :f_anchor (Anchor/jstatic_TOP_LEFT))
        (set (this :f_originalImageArray) _originalImageArray)
        (JR/invoke this :jm_setImageArray (JR/invoke (this :f_imageModifierUtil) :jm_getImageArray _originalImageArray))
        (set (this :f_currentImage) ((this :f_imageArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)))
    this))
    
(set jm_getAnimationSize (fn jm_getAnimationSize [this]
        (JR/invoke this :jm_getSize)))
    
(set jm_setAlpha (fn jm_setAlpha [this _alpha]
        (if (not= (this :f_alphaP) _alpha)
            (do
            (JR/invokeFrom RotationAnimation/jproto this :jm_setAlpha _alpha)
            (JR/invoke (this :f_imageModifierUtil) :jm_reset)
            (var _index (JR/invoke (this :f_circularIndexUtil) :jm_getIndex))
            (JR/invoke (this :f_imageModifierUtil) :jm_setAlpha ((this :f_originalImageArray) _index) ((this :f_imageArray) _index) _index (this :f_alphaP))))))
    
(set jm_nextRotation (fn jm_nextRotation [this]
        (JR/invokeFrom RotationAnimation/jproto this :jm_nextRotation)
        (var _index (JR/invoke (this :f_circularIndexUtil) :jm_getIndex))
        (JR/invoke (this :f_imageModifierUtil) :jm_setAlpha ((this :f_originalImageArray) _index) ((this :f_imageArray) _index) _index (this :f_alphaP))
        (set (this :f_currentImage) ((this :f_imageArray) _index))))
    
(set jm_previousRotation (fn jm_previousRotation [this]
        (JR/invokeFrom RotationAnimation/jproto this :jm_previousRotation)
        (var _index (JR/invoke (this :f_circularIndexUtil) :jm_getIndex))
        (JR/invoke (this :f_imageModifierUtil) :jm_setAlpha ((this :f_originalImageArray) _index) ((this :f_imageArray) _index) _index (this :f_alphaP))
        (set (this :f_currentImage) ((this :f_imageArray) _index))))
    
(set jm_setFrame (fn jm_setFrame [this _index2]
        (JR/invokeFrom RotationAnimation/jproto this :jm_setFrame _index2)
        (var _index (JR/invoke (this :f_circularIndexUtil) :jm_getIndex))
        (JR/invoke (this :f_imageModifierUtil) :jm_setAlpha ((this :f_originalImageArray) _index) ((this :f_imageArray) _index) _index (this :f_alphaP))
        (set (this :f_currentImage) ((this :f_imageArray) _index))))
    
(set jm_setSequence (fn jm_setSequence [this _sequence]
    nil))
    
(set jm_getSequence (fn jm_getSequence [this]
        (PrimitiveIntUtil/jm_getArrayInstance)))
    
(set jm_setImageArray (fn jm_setImageArray [this _imageArray]
        (set (this :f_imageArray) _imageArray)
        (set (this :f_totalFrames) (length _imageArray))
        (set (this :f_circularIndexUtil) (CircularIndexUtil/jm_createInstance (this :f_totalFrames)))))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (JR/invoke _graphics :jm_drawImage (this :f_currentImage) _x _y (this :f_anchor))))
    
(set jm_close (fn jm_close [this]
        (var _disposalUtil (DisposalUtil/jm_getInstance))
        (var _size2 (length (this :f_imageArray)))
        (do
            (var _index 0)
            (while (< _index _size2)
                (do
            (JR/invoke _disposalUtil :jm_disposeImage ((this :f_imageArray) _index)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _size (length (this :f_originalImageArray)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke _disposalUtil :jm_disposeImage ((this :f_originalImageArray) _index)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke _disposalUtil :jm_disposeImage (this :f_currentImage))))
    
(set jm_finalize (fn jm_finalize [this]
        (var _disposalUtil (DisposalUtil/jm_getInstance))
        (var _size2 (length (this :f_imageArray)))
        (do
            (var _index 0)
            (while (< _index _size2)
                (do
            (JR/invoke _disposalUtil :jm_disposeImage ((this :f_imageArray) _index)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _size (length (this :f_originalImageArray)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke _disposalUtil :jm_disposeImage ((this :f_originalImageArray) _index)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke _disposalUtil :jm_disposeImage (this :f_currentImage))))

(set jproto (table/setproto @{:java-type "ImageArrayBaseRotationAnimation" :java-interfaces [] :jm_getAnimationSize jm_getAnimationSize :jm_getAnimationSize_0 jm_getAnimationSize :jm_setAlpha jm_setAlpha :jm_setAlpha_1 jm_setAlpha :jm_nextRotation jm_nextRotation :jm_nextRotation_0 jm_nextRotation :jm_previousRotation jm_previousRotation :jm_previousRotation_0 jm_previousRotation :jm_setFrame jm_setFrame :jm_setFrame_1 jm_setFrame :jm_setSequence jm_setSequence :jm_setSequence_1 jm_setSequence :jm_getSequence jm_getSequence :jm_getSequence_0 jm_getSequence :jm_setImageArray jm_setImageArray :jm_setImageArray_1 jm_setImageArray :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY :jm_close jm_close :jm_close_0 jm_close :jm_finalize jm_finalize :jm_finalize_0 jm_finalize} RotationAnimation/jproto))


