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
# package org.allbinary.animation.caption

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AnimationBehavior/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(defn- NullAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/NullAnimationFactory" "jm_getFactoryInstance" args))
(defn- TextAnimation/jnew_2 [& args] (JR/call jfile "../../../../org/allbinary/animation/text/TextAnimation" "jnew_2" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(import ./CaptionAnimationHelperBase :as CaptionAnimationHelperBase)
(defn- CaptionAnimation/jnew_6 [& args] (JR/call jfile "./CaptionAnimation" "jnew_6" args))

# Java class CaptionAnimationHelper
(var jproto nil)
(var jnew_5 nil)
(var jm_isShowing nil)
(var jm_tick nil)
(var jm_update nil)
(var jm_paintXY nil)

    
(set jnew_5 (fn jnew_5 [_captionAnimation _captionDx _captionDy _dx _dy]
    (var this (JR/constructorTable @{:jclass "CaptionAnimationHelper" :jname "org.allbinary.animation.caption.CaptionAnimationHelper" :f_timeHelper nil :f_textAnimation nil :f_captionAnimation nil :f_animation nil} jproto))
    (JR/initReceiver this CaptionAnimationHelperBase/jproto CaptionAnimationHelperBase/jnew_0)
    (put this :f_timeHelper (TimeDelayHelper/jnew_1 620))
    (put this :f_textAnimation (TextAnimation/jnew_2 ((StringUtil/jm_getInstance) :f_EMPTY_STRING) (AnimationBehavior/jm_getInstance)))
    
    (put this :f_animation (JR/invoke (NullAnimationFactory/jm_getFactoryInstance) :jm_getInstance 0))
        (set (this :f_captionAnimation) (CaptionAnimation/jnew_6 _captionAnimation (this :f_textAnimation) _captionDx _captionDy _dx _dy))
    this))
    
(set jm_isShowing (fn jm_isShowing [this]
        (if (= (this :f_animation) (this :f_captionAnimation))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_tick (fn jm_tick [this]
        (if (JR/invoke (this :f_timeHelper) :jm_isTime ((GameTickTimeDelayHelperFactory/jm_getInstance) :f_startTime))
            (do
            (set (this :f_animation) (JR/invoke (NullAnimationFactory/jm_getFactoryInstance) :jm_getInstance 0))))))
    
(set jm_update (fn jm_update [this _message _basicColor]
        (JR/invoke (this :f_textAnimation) :jm_setBasicColorP _basicColor)
        (JR/invoke (this :f_textAnimation) :jm_setText _message)
        (set (this :f_animation) (this :f_captionAnimation))
        (JR/invoke (this :f_timeHelper) :jm_setStartTimeTNT)))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (JR/invoke (this :f_animation) :jm_paintXY _graphics _x _y)))

(set jproto (table/setproto @{:java-type "CaptionAnimationHelper" :java-interfaces [] :jm_isShowing jm_isShowing :jm_isShowing_0 jm_isShowing :jm_tick jm_tick :jm_tick_0 jm_tick :jm_update jm_update :types_jm_update_2 ["Any" "String" "BasicColor" ]  :jm_update_2 jm_update :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY} CaptionAnimationHelperBase/jproto))


