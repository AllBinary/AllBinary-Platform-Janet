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
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(import ./ImageArrayAnimation :as ImageArrayAnimation)

# Java class ImageArraySpecialAnimation
(var jproto nil)
(var jnew_2 nil)
(var jm_getLoopCount nil)
(var jm_setLastFrame nil)
(var jm_reset nil)
(var jm_nextFrame nil)
(var jm_isComplete nil)
(var jm_paintXY nil)

    
(set jnew_2 (fn jnew_2 [_imageArray _animationBehavior]
    (var this (JR/constructorTable @{:jclass "ImageArraySpecialAnimation" :jname "org.allbinary.animation.image.ImageArraySpecialAnimation" :f_timeDelayHelper nil :f_loopCount 0 :f_loopCountTotal 0} jproto))
        (JR/initReceiver this ImageArrayAnimation/jproto ImageArrayAnimation/jnew_2 _imageArray _animationBehavior)
    (put this :f_timeDelayHelper (TimeDelayHelper/jnew_1 270))
    (put this :f_loopCount 0)
    (put this :f_loopCountTotal 1)
        (JR/invoke this :jm_reset)
    this))
    
(set jm_getLoopCount (fn jm_getLoopCount [this]
        (this :f_loopCount)))
    
(set jm_setLastFrame (fn jm_setLastFrame [this]
        (JR/invoke (this :f_circularIndexUtil) :jm_setIndex (JR/i32 (- (JR/invoke (this :f_circularIndexUtil) :jm_getSize) 1)))))
    
(set jm_reset (fn jm_reset [this]
        (JR/invoke this :jm_setFrame (JR/i32 (- (JR/invoke this :jm_getSize) 1)))
        (set (this :f_loopCount) 0)))
    
(set jm_nextFrame (fn jm_nextFrame [this]
        (if (> (JR/invoke this :jm_getFrame) 0)
            (do
            (if (JR/invoke (this :f_timeDelayHelper) :jm_isTime ((GameTickTimeDelayHelperFactory/jm_getInstance) :f_startTime))
                (do
                (JR/invoke this :jm_previousFrame)
                (if (= (JR/invoke this :jm_getFrame) 0)
                    (do
                    (set (this :f_loopCount) (JR/i32 (+ (this :f_loopCount) 1)))))))))))
    
(set jm_isComplete (fn jm_isComplete [this]
        (if (or (< (this :f_loopCount) (this :f_loopCountTotal)) (not= (JR/invoke this :jm_getFrame) 0))
            (do
            (break false))
            (do
            (break true)))))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
    (var _x _x)
    (var _y _y)
        (set _x (JR/i32 (- (JR/invoke (DisplayInfoSingleton/jm_getInstance) :jm_getLastHalfWidth) (brshift (JR/invoke (JR/invoke this :jm_getImage (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)) :jm_getWidth) 1))))
        (set _y 5)
        (JR/invokeFrom ImageArrayAnimation/jproto this :jm_paintXY _graphics _x _y)))

(set jproto (table/setproto @{:java-type "ImageArraySpecialAnimation" :java-interfaces ["SpecialAnimationInterface" ] :jm_getLoopCount jm_getLoopCount :jm_getLoopCount_0 jm_getLoopCount :jm_setLastFrame jm_setLastFrame :jm_setLastFrame_0 jm_setLastFrame :jm_reset jm_reset :jm_reset_0 jm_reset :jm_nextFrame jm_nextFrame :jm_nextFrame_0 jm_nextFrame :jm_isComplete jm_isComplete :jm_isComplete_0 jm_isComplete :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY} ImageArrayAnimation/jproto))


