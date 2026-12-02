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
# package org.allbinary.game.input.motion.action

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../org/allbinary/game/input/CompleteMotionGestureInputEventListener :as CompleteMotionGestureInputEventListener)
(defn- PressGameKeyEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/game/input/event/PressGameKeyEventHandler" "jm_getInstance" args))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- EventStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/util/event/EventStrings" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))

# Java class SingleKeyPressGameKeyFromMotionGestureEventListener
(var jproto nil)
(var jnew_0 nil)
(var jm_onEvent nil)
(var jm_onCompleteMotionGestureInputEvent nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "SingleKeyPressGameKeyFromMotionGestureEventListener" :jname "org.allbinary.game.input.motion.action.SingleKeyPressGameKeyFromMotionGestureEventListener" :f_logUtil nil} jproto))
    (JR/initReceiver this CompleteMotionGestureInputEventListener/jproto CompleteMotionGestureInputEventListener/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    this))

    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
        (ForcedLogUtil/jm_log ((EventStrings/jm_getInstance) :f_PERFORMANCE_MESSAGE) this)))
    
(set jm_onCompleteMotionGestureInputEvent (fn jm_onCompleteMotionGestureInputEvent [this _completeMotionGestureInputEvent]
        (try
            (do
            (var _gameKeyCompleteMotionGestureInputEvent _completeMotionGestureInputEvent)
            (var _gameKeyEvent (JR/invoke _gameKeyCompleteMotionGestureInputEvent :jm_getGameKeyEvent))
            (JR/invoke (PressGameKeyEventHandler/jm_getInstance) :jm_fireEvent _gameKeyEvent))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this "onCompleteMotionGestureInputEvent" _e))))))

(set jproto (table/setproto @{:java-type "SingleKeyPressGameKeyFromMotionGestureEventListener" :java-interfaces [] :jm_onEvent jm_onEvent :types_jm_onEvent_1 ["Any" "AllBinaryEventObject" ]  :jm_onEvent_1 jm_onEvent :jm_onCompleteMotionGestureInputEvent jm_onCompleteMotionGestureInputEvent :types_jm_onCompleteMotionGestureInputEvent_1 ["Any" "CompleteMotionGestureInputEvent" ]  :jm_onCompleteMotionGestureInputEvent_1 jm_onCompleteMotionGestureInputEvent} CompleteMotionGestureInputEventListener/jproto))


