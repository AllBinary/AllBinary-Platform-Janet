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
# package org.allbinary.animation

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- PrimitiveIntUtil/jm_getArrayInstance [& args] (JR/call jfile "../../../org/allbinary/logic/math/PrimitiveIntUtil" "jm_getArrayInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ./Animation :as Animation)

# Java class IndexedAnimation
(var jproto nil)
(var jnew_1 nil)
(var jm_getAnimationBehavior nil)
(var jm_reset nil)
(var jm_setFrame nil)
(var jm_getFrame nil)
(var jm_getAnimationSize nil)
(var jm_getSize nil)
(var jm_previousFrame nil)
(var jm_isLastFrame nil)
(var jm_setSequence nil)
(var jm_getSequence nil)
(var jm_setState nil)
(var jm_getWidth nil)
(var jm_getHeight nil)

    
(set jnew_1 (fn jnew_1 [_animationBehavior]
    (var this (JR/constructorTable @{:jclass "IndexedAnimation" :jname "org.allbinary.animation.IndexedAnimation" :f_logUtil nil :f_commonStrings nil :f_animationBehaviorP nil} jproto))
    (JR/initReceiver this Animation/jproto Animation/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    
        (set (this :f_animationBehaviorP) _animationBehavior)
    this))
    
(set jm_getAnimationBehavior (fn jm_getAnimationBehavior [this]
        (this :f_animationBehaviorP)))
    
(set jm_reset (fn jm_reset [this]
        (JR/invoke (this :f_animationBehaviorP) :jm_reset)
        (JR/invoke this :jm_setFrame 0)))
    
(set jm_setFrame (fn jm_setFrame [this _index]
    nil))
    
(set jm_getFrame (fn jm_getFrame [this]
        0))
    
(set jm_getAnimationSize (fn jm_getAnimationSize [this]
        (error (JR/newException "Exception" ((this :f_commonStrings) :f_NOT_IMPLEMENTED)))))
    
(set jm_getSize (fn jm_getSize [this]
        0))
    
(set jm_previousFrame (fn jm_previousFrame [this]
    nil))
    
(set jm_isLastFrame (fn jm_isLastFrame [this]
        (if (= (JR/invoke this :jm_getFrame) (JR/i32 (- (JR/invoke this :jm_getSize) 1)))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_setSequence (fn jm_setSequence [this _sequence]
    nil))
    
(set jm_getSequence (fn jm_getSequence [this]
        (PrimitiveIntUtil/jm_getArrayInstance)))
    
(set jm_setState (fn jm_setState [this _indexedAnimation]
        (JR/invoke this :jm_setFrame (JR/invoke _indexedAnimation :jm_getFrame))
        (JR/invoke this :jm_setDx (JR/invoke _indexedAnimation :jm_getDx))
        (JR/invoke this :jm_setDy (JR/invoke _indexedAnimation :jm_getDy))))
    
(set jm_getWidth (fn jm_getWidth [this]
        0))
    
(set jm_getHeight (fn jm_getHeight [this]
        0))

(set jproto (table/setproto @{:java-type "IndexedAnimation" :java-interfaces ["IndexedAnimationInterface" ] :jm_getAnimationBehavior jm_getAnimationBehavior :jm_getAnimationBehavior_0 jm_getAnimationBehavior :jm_reset jm_reset :jm_reset_0 jm_reset :jm_setFrame jm_setFrame :jm_setFrame_1 jm_setFrame :jm_getFrame jm_getFrame :jm_getFrame_0 jm_getFrame :jm_getAnimationSize jm_getAnimationSize :jm_getAnimationSize_0 jm_getAnimationSize :jm_getSize jm_getSize :jm_getSize_0 jm_getSize :jm_previousFrame jm_previousFrame :jm_previousFrame_0 jm_previousFrame :jm_isLastFrame jm_isLastFrame :jm_isLastFrame_0 jm_isLastFrame :jm_setSequence jm_setSequence :jm_setSequence_1 jm_setSequence :jm_getSequence jm_getSequence :jm_getSequence_0 jm_getSequence :jm_setState jm_setState :types_jm_setState_1 ["Any" "IndexedAnimation" ]  :jm_setState_1 jm_setState :jm_getWidth jm_getWidth :jm_getWidth_0 jm_getWidth :jm_getHeight jm_getHeight :jm_getHeight_0 jm_getHeight} Animation/jproto))


