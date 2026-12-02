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
# package org.allbinary.animation.special

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- IndexedAnimationBehavior/jnew_2 [& args] (JR/call jfile "../../../../org/allbinary/animation/IndexedAnimationBehavior" "jnew_2" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- ABSystemWrapper/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/ABSystemWrapper" "jm_getInstance" args))
(defn- PrimitiveIntUtil/jm_getArrayInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/PrimitiveIntUtil" "jm_getArrayInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(import ./SpecialAnimation :as SpecialAnimation)

# Java class TitleAnimation
(var jproto nil)
(var jnew_7 nil)
(var jm_createAnimation nil)
(var jm_nextFrame nil)
(var jm_isComplete nil)
(var jm_setSequence nil)
(var jm_getSequence nil)
(var jm_getSize nil)
(var jm_getFrame nil)
(var jm_setFrame nil)
(var jm_setLastFrame nil)
(var jm_reset nil)
(var jm_previousFrame nil)
(var jm_paintFrameXY nil)
(var jm_paintXY nil)

    
(set jm_createAnimation (fn jm_createAnimation [_animationInterfaceArray _basicColorArray _dxArray _dyArray _y _width]
        (jnew_7 _animationInterfaceArray _basicColorArray _dxArray _dyArray _y _width (IndexedAnimationBehavior/jnew_2 1 250))))
    
(set jnew_7 (fn jnew_7 [_animationInterfaceArray _basicColorArray _dxArray _dyArray _y _width _animationBehavior]
    (var this (JR/constructorTable @{:jclass "TitleAnimation" :jname "org.allbinary.animation.special.TitleAnimation" :f_systemWrapper nil :f_deltaX 0.0 :f_deltaY 0.0 :f_deltaZ 0.0 :f_basicColorArray nil :f_dxArray nil :f_dyArray nil :f_widthP 0 :f_animationInterfaceArray nil :f_sizeP 0 :f_y 0 :f_lastFrameStartTime 0 :f_displayInfoSingleton nil :f_CLEAR_COLOR nil} jproto))
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 _animationBehavior)
    (put this :f_systemWrapper (ABSystemWrapper/jm_getInstance))
    
    
    
    
    
    
    
    
    
    
    
    (put this :f_displayInfoSingleton (DisplayInfoSingleton/jm_getInstance))
    (put this :f_CLEAR_COLOR ((BasicColorFactory/jm_getInstance) :f_CLEAR_COLOR))
        (set (this :f_lastFrameStartTime) (JR/invoke (this :f_systemWrapper) :jm_currentTimeMillis))
        (set (this :f_animationInterfaceArray) _animationInterfaceArray)
        (set (this :f_sizeP) (length (this :f_animationInterfaceArray)))
        (set (this :f_basicColorArray) _basicColorArray)
        (set (this :f_dxArray) _dxArray)
        (set (this :f_dyArray) _dyArray)
        (set (this :f_y) _y)
        (set (this :f_widthP) _width)
        (JR/invoke this :jm_reset)
    this))
    
(set jm_nextFrame (fn jm_nextFrame [this]
        (var _currentTime (JR/invoke (this :f_systemWrapper) :jm_currentTimeMillis))
        (var _totalTimeElapsed (- _currentTime (this :f_lastFrameStartTime)))
        (var _indexedAnimationBehavior (JR/invoke this :jm_getAnimationBehavior))
        (if (> _totalTimeElapsed (_indexedAnimationBehavior :f_frameDelayTime))
            (do
            (JR/invoke this :jm_previousFrame)
            (set (this :f_lastFrameStartTime) _currentTime)))
        (if (= (JR/invoke ((this :f_animationInterfaceArray) 0) :jm_getFrame) 0)
            (do
            (set (_indexedAnimationBehavior :f_loopIndex) (JR/i32 (+ (_indexedAnimationBehavior :f_loopIndex) 1)))))))
    
(set jm_isComplete (fn jm_isComplete [this]
        (var _indexedAnimationBehavior (JR/invoke this :jm_getAnimationBehavior))
        (if (or (or (= (_indexedAnimationBehavior :f_loopTotal) (JR/i32 (- 1))) (< (_indexedAnimationBehavior :f_loopIndex) (_indexedAnimationBehavior :f_loopTotal))) (not= (JR/invoke this :jm_getFrame) 0))
            (do
            (break false))
            (do
            (break true)))))
    
(set jm_setSequence (fn jm_setSequence [this _sequence]
    nil))
    
(set jm_getSequence (fn jm_getSequence [this]
        (PrimitiveIntUtil/jm_getArrayInstance)))
    
(set jm_getSize (fn jm_getSize [this]
        (JR/invoke ((this :f_animationInterfaceArray) 0) :jm_getSize)))
    
(set jm_getFrame (fn jm_getFrame [this]
        (JR/invoke ((this :f_animationInterfaceArray) 0) :jm_getFrame)))
    
(set jm_setFrame (fn jm_setFrame [this _frame]
        (do
            (var _index 0)
            (while (< _index (this :f_sizeP))
                (do
            (JR/invoke ((this :f_animationInterfaceArray) _index) :jm_setFrame _frame))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_setLastFrame (fn jm_setLastFrame [this]
        (JR/invoke this :jm_setFrame (JR/i32 (- (JR/invoke this :jm_getSize) 1)))))
    
(set jm_reset (fn jm_reset [this]
        (JR/invoke this :jm_setLastFrame)
        (var _indexedAnimationBehavior (JR/invoke this :jm_getAnimationBehavior))
        (JR/invoke _indexedAnimationBehavior :jm_reset)))
    
(set jm_previousFrame (fn jm_previousFrame [this]
        (do
            (var _index 0)
            (while (< _index (this :f_sizeP))
                (do
            (JR/invoke ((this :f_animationInterfaceArray) _index) :jm_previousFrame))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_paintFrameXY (fn jm_paintFrameXY [this _graphics _frame _x _y]
        (JR/invoke this :jm_setFrame _frame)
        (JR/invoke this :jm_paintXY _graphics _x _y)))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _ax _ay]
        (var _x 0)
        (if (not= (this :f_widthP) (Integer/jstatic_MIN_VALUE))
            (do
            (set _x (JR/idiv (JR/i32 (- (JR/invoke (this :f_displayInfoSingleton) :jm_getLastWidth) (this :f_widthP))) 2))))
        (var _deltaX 0)
        (var _deltaY 0)
        (do
            (var _index 0)
            (while (< _index (this :f_sizeP))
                (do
            (set _deltaX (JR/i32 (+ ((this :f_dxArray) _index) _x)))
            (set _deltaY (JR/i32 (+ ((this :f_dyArray) _index) (this :f_y))))
            (if (not= ((this :f_basicColorArray) _index) (this :f_CLEAR_COLOR))
                (do
                (JR/invoke (this :f_basicSetColorUtil) :jm_setBasicColorP _graphics ((this :f_basicColorArray) _index))))
            (JR/invoke ((this :f_animationInterfaceArray) _index) :jm_paintXY _graphics _deltaX _deltaY))
                (do (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "TitleAnimation" :java-interfaces [] :jm_nextFrame jm_nextFrame :jm_nextFrame_0 jm_nextFrame :jm_isComplete jm_isComplete :jm_isComplete_0 jm_isComplete :jm_setSequence jm_setSequence :jm_setSequence_1 jm_setSequence :jm_getSequence jm_getSequence :jm_getSequence_0 jm_getSequence :jm_getSize jm_getSize :jm_getSize_0 jm_getSize :jm_getFrame jm_getFrame :jm_getFrame_0 jm_getFrame :jm_setFrame jm_setFrame :jm_setFrame_1 jm_setFrame :jm_setLastFrame jm_setLastFrame :jm_setLastFrame_0 jm_setLastFrame :jm_reset jm_reset :jm_reset_0 jm_reset :jm_previousFrame jm_previousFrame :jm_previousFrame_0 jm_previousFrame :jm_paintFrameXY jm_paintFrameXY :types_jm_paintFrameXY_4 ["Any" "Graphics" "INT" "INT" "INT" ]  :jm_paintFrameXY_4 jm_paintFrameXY :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY} SpecialAnimation/jproto))


