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
# package org.allbinary.input.motion.gesture.observer

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- TouchMotionGestureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" "jm_getInstance" args))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))

# Java class ReleaseControlledMotionGestureListener
(var jproto nil)
(var jnew_1 nil)
(var jm_onEvent nil)
(var jm_onUpMotionGestureEvent nil)
(var jm_onDownMotionGestureEvent nil)
(var jm_onLeftMotionGestureEvent nil)
(var jm_onRightMotionGestureEvent nil)
(var jm_onDiagonalDownRightMotionGestureEvent nil)
(var jm_onDiagonalDownLeftMotionGestureEvent nil)
(var jm_onDiagonalUpRightMotionGestureEvent nil)
(var jm_onDiagonalUpLeftMotionGestureEvent nil)
(var jm_onPressedMotionGestureEvent nil)
(var jm_onScrolledMotionGestureEvent nil)
(var jm_released nil)
(var jm_onMotionGestureEvent nil)

    
(set jnew_1 (fn jnew_1 [_signed]
    (var this (JR/constructorTable @{:jclass "ReleaseControlledMotionGestureListener" :jname "org.allbinary.input.motion.gesture.observer.ReleaseControlledMotionGestureListener" :f_logUtil nil :f_commonStrings nil :f_currentMotionGesture nil :f_isMouseGestureOccurring false :f_motionGestureCollection nil :f_signed nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_currentMotionGesture ((TouchMotionGestureFactory/jm_getInstance) :f_NO_MOTION))
    (put this :f_isMouseGestureOccurring false)
    (put this :f_motionGestureCollection (BasicArrayListD/jnew_0))
    
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (set (this :f_signed) _signed)
    this))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
        (ForcedLogUtil/jm_log ((this :f_commonStrings) :f_NOT_IMPLEMENTED) this)))
    
(set jm_onUpMotionGestureEvent (fn jm_onUpMotionGestureEvent [this _ev]
        (JR/invoke this :jm_onMotionGestureEvent _ev)))
    
(set jm_onDownMotionGestureEvent (fn jm_onDownMotionGestureEvent [this _ev]
        (JR/invoke this :jm_onMotionGestureEvent _ev)))
    
(set jm_onLeftMotionGestureEvent (fn jm_onLeftMotionGestureEvent [this _ev]
        (JR/invoke this :jm_onMotionGestureEvent _ev)))
    
(set jm_onRightMotionGestureEvent (fn jm_onRightMotionGestureEvent [this _ev]
        (JR/invoke this :jm_onMotionGestureEvent _ev)))
    
(set jm_onDiagonalDownRightMotionGestureEvent (fn jm_onDiagonalDownRightMotionGestureEvent [this _ev]
        (JR/invoke this :jm_onMotionGestureEvent _ev)))
    
(set jm_onDiagonalDownLeftMotionGestureEvent (fn jm_onDiagonalDownLeftMotionGestureEvent [this _ev]
        (JR/invoke this :jm_onMotionGestureEvent _ev)))
    
(set jm_onDiagonalUpRightMotionGestureEvent (fn jm_onDiagonalUpRightMotionGestureEvent [this _ev]
        (JR/invoke this :jm_onMotionGestureEvent _ev)))
    
(set jm_onDiagonalUpLeftMotionGestureEvent (fn jm_onDiagonalUpLeftMotionGestureEvent [this _ev]
        (JR/invoke this :jm_onMotionGestureEvent _ev)))
    
(set jm_onPressedMotionGestureEvent (fn jm_onPressedMotionGestureEvent [this _ev]
        (set (this :f_isMouseGestureOccurring) true)
        (set (this :f_currentMotionGesture) ((TouchMotionGestureFactory/jm_getInstance) :f_NO_MOTION))
        (JR/invoke this :jm_onMotionGestureEvent _ev)))
    
(set jm_onScrolledMotionGestureEvent (fn jm_onScrolledMotionGestureEvent [this _motionGestureEvent]
    nil))
    
(set jm_released (fn jm_released [this _ev]
    (label jreturn
        (try
            (do
            (if (= (this :f_isMouseGestureOccurring) false)
                (do
                (return jreturn)))
            (set (this :f_isMouseGestureOccurring) false)
            (JR/invoke (this :f_signed) :jm_onMotionGestureCompleted (this :f_motionGestureCollection))
            (JR/invoke (this :f_motionGestureCollection) :jm_clear))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_commonStrings) :f_EXCEPTION_LABEL)) :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString (JR/invoke _ev :jm_getMotionGesture))) :jm_toString) this "release" _e)))))))
    
(set jm_onMotionGestureEvent (fn jm_onMotionGestureEvent [this _ev]
        (if (= (this :f_isMouseGestureOccurring) false)
            (do
            (break)))
        (var _motionGestureInput (JR/invoke _ev :jm_getMotionGesture))
        (if (= _motionGestureInput ((TouchMotionGestureFactory/jm_getInstance) :f_PRESSED))
            (do
            (JR/invoke this :jm_onPressedMotionGestureEvent _ev))
            (if (= _motionGestureInput ((TouchMotionGestureFactory/jm_getInstance) :f_RELEASED))
            (do
            (JR/invoke this :jm_released _ev))
            (do
            (if (not= (this :f_currentMotionGesture) _motionGestureInput)
                (do
                (set (this :f_currentMotionGesture) _motionGestureInput)
                (JR/invoke (this :f_motionGestureCollection) :jm_add (JR/invoke _ev :jm_getMotionGesture)))))))))

(set jproto @{:java-type "ReleaseControlledMotionGestureListener" :java-interfaces ["MotionGestureEventListener" ] :jm_onEvent jm_onEvent :types_jm_onEvent_1 ["Any" "AllBinaryEventObject" ]  :jm_onEvent_1 jm_onEvent :jm_onUpMotionGestureEvent jm_onUpMotionGestureEvent :types_jm_onUpMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onUpMotionGestureEvent_1 jm_onUpMotionGestureEvent :jm_onDownMotionGestureEvent jm_onDownMotionGestureEvent :types_jm_onDownMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onDownMotionGestureEvent_1 jm_onDownMotionGestureEvent :jm_onLeftMotionGestureEvent jm_onLeftMotionGestureEvent :types_jm_onLeftMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onLeftMotionGestureEvent_1 jm_onLeftMotionGestureEvent :jm_onRightMotionGestureEvent jm_onRightMotionGestureEvent :types_jm_onRightMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onRightMotionGestureEvent_1 jm_onRightMotionGestureEvent :jm_onDiagonalDownRightMotionGestureEvent jm_onDiagonalDownRightMotionGestureEvent :types_jm_onDiagonalDownRightMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onDiagonalDownRightMotionGestureEvent_1 jm_onDiagonalDownRightMotionGestureEvent :jm_onDiagonalDownLeftMotionGestureEvent jm_onDiagonalDownLeftMotionGestureEvent :types_jm_onDiagonalDownLeftMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onDiagonalDownLeftMotionGestureEvent_1 jm_onDiagonalDownLeftMotionGestureEvent :jm_onDiagonalUpRightMotionGestureEvent jm_onDiagonalUpRightMotionGestureEvent :types_jm_onDiagonalUpRightMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onDiagonalUpRightMotionGestureEvent_1 jm_onDiagonalUpRightMotionGestureEvent :jm_onDiagonalUpLeftMotionGestureEvent jm_onDiagonalUpLeftMotionGestureEvent :types_jm_onDiagonalUpLeftMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onDiagonalUpLeftMotionGestureEvent_1 jm_onDiagonalUpLeftMotionGestureEvent :jm_onPressedMotionGestureEvent jm_onPressedMotionGestureEvent :types_jm_onPressedMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onPressedMotionGestureEvent_1 jm_onPressedMotionGestureEvent :jm_onScrolledMotionGestureEvent jm_onScrolledMotionGestureEvent :types_jm_onScrolledMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onScrolledMotionGestureEvent_1 jm_onScrolledMotionGestureEvent :jm_released jm_released :types_jm_released_1 ["Any" "MotionGestureEvent" ]  :jm_released_1 jm_released :jm_onMotionGestureEvent jm_onMotionGestureEvent :types_jm_onMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onMotionGestureEvent_1 jm_onMotionGestureEvent})


