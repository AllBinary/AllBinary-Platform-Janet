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
(defn- DisposalUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/DisposalUtil" "jm_getInstance" args))
(import ../../../../org/allbinary/animation/IndexedAnimation :as IndexedAnimation)
(defn- Anchor/jstatic_TOP_LEFT [& args] (JR/call jfile "../../../../org/allbinary/graphics/Anchor" "jstatic_TOP_LEFT" args))
(defn- PrimitiveIntUtil/jm_getArrayInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/PrimitiveIntUtil" "jm_getArrayInstance" args))
(defn- CircularIndexUtil/jm_createInstance [& args] (JR/call jfile "../../../../org/allbinary/util/CircularIndexUtil" "jm_createInstance" args))

# Java class TweenedImageAnimation
(var jproto nil)
(var jnew_5 nil)
(var jm_getAnimationSize nil)
(var jm_nextFrame nil)
(var jm_previousFrame nil)
(var jm_setFrame nil)
(var jm_getFrame nil)
(var jm_getSize nil)
(var jm_setSequence nil)
(var jm_getSequence nil)
(var jm_paintXY nil)
(var jm_close nil)
(var jm_finalize nil)

    
(set jnew_5 (fn jnew_5 [_image _dx _dy _totalFrames _animationBehavior]
    (var this (JR/constructorTable @{:jclass "TweenedImageAnimation" :jname "org.allbinary.animation.image.TweenedImageAnimation" :f_image nil :f_dx 0 :f_dy 0 :f_totalFrames 0 :f_circularIndexUtil nil :f_anchor 0} jproto))
        (JR/initReceiver this IndexedAnimation/jproto IndexedAnimation/jnew_1 _animationBehavior)
    
    
    
    
    
    (put this :f_anchor (Anchor/jstatic_TOP_LEFT))
        (set (this :f_image) _image)
        (set (this :f_dx) _dx)
        (set (this :f_dy) _dy)
        (set (this :f_totalFrames) _totalFrames)
        (set (this :f_circularIndexUtil) (CircularIndexUtil/jm_createInstance (this :f_totalFrames)))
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
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (var _frame (JR/invoke this :jm_getFrame))
        (var _currentX (JR/i32 (* (this :f_dx) _frame)))
        (var _currentY (JR/i32 (* (this :f_dy) _frame)))
        (JR/invoke _graphics :jm_drawImage (this :f_image) (JR/i32 (+ _x _currentX)) (JR/i32 (+ _y _currentY)) (this :f_anchor))))
    
(set jm_close (fn jm_close [this]
        (JR/invoke (DisposalUtil/jm_getInstance) :jm_disposeImage (this :f_image))))
    
(set jm_finalize (fn jm_finalize [this]
        (JR/invoke (DisposalUtil/jm_getInstance) :jm_disposeImage (this :f_image))))

(set jproto (table/setproto @{:java-type "TweenedImageAnimation" :java-interfaces [] :jm_getAnimationSize jm_getAnimationSize :jm_getAnimationSize_0 jm_getAnimationSize :jm_nextFrame jm_nextFrame :jm_nextFrame_0 jm_nextFrame :jm_previousFrame jm_previousFrame :jm_previousFrame_0 jm_previousFrame :jm_setFrame jm_setFrame :jm_setFrame_1 jm_setFrame :jm_getFrame jm_getFrame :jm_getFrame_0 jm_getFrame :jm_getSize jm_getSize :jm_getSize_0 jm_getSize :jm_setSequence jm_setSequence :jm_setSequence_1 jm_setSequence :jm_getSequence jm_getSequence :jm_getSequence_0 jm_getSequence :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY :jm_close jm_close :jm_close_0 jm_close :jm_finalize jm_finalize :jm_finalize_0 jm_finalize} IndexedAnimation/jproto))


