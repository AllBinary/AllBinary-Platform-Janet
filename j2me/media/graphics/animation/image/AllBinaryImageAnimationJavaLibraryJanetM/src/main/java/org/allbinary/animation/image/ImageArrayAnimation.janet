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
(import ../../../../org/allbinary/animation/IndexedAnimation :as IndexedAnimation)
(defn- Anchor/jstatic_TOP_LEFT [& args] (JR/call jfile "../../../../org/allbinary/graphics/Anchor" "jstatic_TOP_LEFT" args))
(defn- PrimitiveIntUtil/jm_getArrayInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/PrimitiveIntUtil" "jm_getArrayInstance" args))
(defn- CircularIndexUtil/jm_createInstance [& args] (JR/call jfile "../../../../org/allbinary/util/CircularIndexUtil" "jm_createInstance" args))
(defn- CircularIndexUtil/jstatic_NULL_CIRCULAR_INDEX_UTIL [& args] (JR/call jfile "../../../../org/allbinary/util/CircularIndexUtil" "jstatic_NULL_CIRCULAR_INDEX_UTIL" args))

# Java class ImageArrayAnimation
(var jproto nil)
(var jnew_2 nil)
(var jm_getAnimationSize nil)
(var jm_nextFrame nil)
(var jm_previousFrame nil)
(var jm_setFrame nil)
(var jm_getFrame nil)
(var jm_getSize nil)
(var jm_setSequence nil)
(var jm_getSequence nil)
(var jm_getImage nil)
(var jm_getImageArray nil)
(var jm_setImageArray nil)
(var jm_paintXY nil)

    
(set jnew_2 (fn jnew_2 [_imageArray _animationBehavior]
    (var this (JR/constructorTable @{:jclass "ImageArrayAnimation" :jname "org.allbinary.animation.image.ImageArrayAnimation" :f_imageArray nil :f_totalFrames 0 :f_circularIndexUtil nil :f_anchor 0} jproto))
        (JR/initReceiver this IndexedAnimation/jproto IndexedAnimation/jnew_1 _animationBehavior)
    (put this :f_imageArray (NullImage/jstatic_NULL_IMAGE_ARRAY))
    
    (put this :f_circularIndexUtil (CircularIndexUtil/jstatic_NULL_CIRCULAR_INDEX_UTIL))
    (put this :f_anchor (Anchor/jstatic_TOP_LEFT))
        (JR/invoke this :jm_setImageArray _imageArray)
    this))
    
(set jm_getAnimationSize (fn jm_getAnimationSize [this]
        (JR/invoke this :jm_getSize)))
    
(set jm_nextFrame (fn jm_nextFrame [this]
        (JR/invoke (this :f_circularIndexUtil) :jm_next)))
    
(set jm_previousFrame (fn jm_previousFrame [this]
        (JR/invoke (this :f_circularIndexUtil) :jm_previous)))
    
(set jm_setFrame (fn jm_setFrame [this _index]
        (JR/invoke (this :f_circularIndexUtil) :jm_setIndex _index)))
    
(set jm_getFrame (fn jm_getFrame [this]
        (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)))
    
(set jm_getSize (fn jm_getSize [this]
        (this :f_totalFrames)))
    
(set jm_setSequence (fn jm_setSequence [this _sequence]
    nil))
    
(set jm_getSequence (fn jm_getSequence [this]
        (PrimitiveIntUtil/jm_getArrayInstance)))
    
(set jm_getImage (fn jm_getImage [this _index]
        ((this :f_imageArray) _index)))
    
(set jm_getImageArray (fn jm_getImageArray [this]
        (this :f_imageArray)))
    
(set jm_setImageArray (fn jm_setImageArray [this _imageArray]
        (set (this :f_imageArray) _imageArray)
        (set (this :f_totalFrames) (length _imageArray))
        (set (this :f_circularIndexUtil) (CircularIndexUtil/jm_createInstance (this :f_totalFrames)))))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (JR/invoke _graphics :jm_drawImage ((this :f_imageArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)) _x _y (this :f_anchor))))

(set jproto (table/setproto @{:java-type "ImageArrayAnimation" :java-interfaces [] :jm_getAnimationSize jm_getAnimationSize :jm_getAnimationSize_0 jm_getAnimationSize :jm_nextFrame jm_nextFrame :jm_nextFrame_0 jm_nextFrame :jm_previousFrame jm_previousFrame :jm_previousFrame_0 jm_previousFrame :jm_setFrame jm_setFrame :jm_setFrame_1 jm_setFrame :jm_getFrame jm_getFrame :jm_getFrame_0 jm_getFrame :jm_getSize jm_getSize :jm_getSize_0 jm_getSize :jm_setSequence jm_setSequence :jm_setSequence_1 jm_setSequence :jm_getSequence jm_getSequence :jm_getSequence_0 jm_getSequence :jm_getImage jm_getImage :jm_getImage_1 jm_getImage :jm_getImageArray jm_getImageArray :jm_getImageArray_0 jm_getImageArray :jm_setImageArray jm_setImageArray :jm_setImageArray_1 jm_setImageArray :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY} IndexedAnimation/jproto))


