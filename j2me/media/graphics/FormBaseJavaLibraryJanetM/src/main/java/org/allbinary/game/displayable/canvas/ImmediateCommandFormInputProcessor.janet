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
# package org.allbinary.game.displayable.canvas

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(import ./CommandFormInputProcessor :as CommandFormInputProcessor)

# Java class ImmediateCommandFormInputProcessor
(var jproto nil)
(var jnew_4 nil)
(var jm_onPressGameKeyEvent nil)
(var jm_onDownGameKeyEvent nil)
(var jm_onUpGameKeyEvent nil)
(var jm_onMotionGestureEvent nil)

    
(set jnew_4 (fn jnew_4 [_gameKeyEventList _playerInputId _gameCommandCanvas _form]
    (var this (JR/constructorTable @{:jclass "ImmediateCommandFormInputProcessor" :jname "org.allbinary.game.displayable.canvas.ImmediateCommandFormInputProcessor" :f_timeHelper nil :f_gameCommandCanvas nil} jproto))
        (JR/initReceiver this CommandFormInputProcessor/jproto CommandFormInputProcessor/jnew_4 _gameKeyEventList _playerInputId _gameCommandCanvas _form)
    (put this :f_timeHelper (TimeDelayHelper/jnew_1 25))
    
        (set (this :f_gameCommandCanvas) _gameCommandCanvas)
    this))
    
(set jm_onPressGameKeyEvent (fn jm_onPressGameKeyEvent [this _gameKeyEvent]
        (try
            (do
            (JR/invokeFrom CommandFormInputProcessor/jproto this :jm_onPressGameKeyEvent _gameKeyEvent)
            (if (JR/invoke (this :f_timeHelper) :jm_isTimeTNT)
                (do
                (JR/invoke this :jm_processInputList)
                (JR/invoke ((this :f_gameCommandCanvas) :f_repaintBehavior) :jm_onChangeRepaint (JR/invoke this :jm_getCanvas)))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_gameInputStrings) :f_ON_PRESS_GAME_KEY) _e))))))
    
(set jm_onDownGameKeyEvent (fn jm_onDownGameKeyEvent [this _gameKeyEvent]
        (try
            (do
            (JR/invokeFrom CommandFormInputProcessor/jproto this :jm_onDownGameKeyEvent _gameKeyEvent)
            (if (JR/invoke (this :f_timeHelper) :jm_isTimeTNT)
                (do
                (JR/invoke this :jm_processInputList)
                (JR/invoke ((this :f_gameCommandCanvas) :f_repaintBehavior) :jm_onChangeRepaint (JR/invoke this :jm_getCanvas)))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_gameInputStrings) :f_ON_DOWN_GAME_KEY) _e))))))
    
(set jm_onUpGameKeyEvent (fn jm_onUpGameKeyEvent [this _gameKeyEvent]
        (try
            (do
            (JR/invokeFrom CommandFormInputProcessor/jproto this :jm_onUpGameKeyEvent _gameKeyEvent)
            (if (JR/invoke (this :f_timeHelper) :jm_isTimeTNT)
                (do
                (JR/invoke this :jm_processInputList)
                (JR/invoke ((this :f_gameCommandCanvas) :f_repaintBehavior) :jm_onChangeRepaint (JR/invoke this :jm_getCanvas)))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_gameInputStrings) :f_ON_UP_GAME_KEY) _e))))))
    
(set jm_onMotionGestureEvent (fn jm_onMotionGestureEvent [this _motionGestureEvent]
        (try
            (do
            (JR/invokeFrom CommandFormInputProcessor/jproto this :jm_onMotionGestureEvent _motionGestureEvent)
            (if (JR/invoke (this :f_timeHelper) :jm_isTimeTNT)
                (do
                (JR/invoke this :jm_processInputList)
                (JR/invoke ((this :f_gameCommandCanvas) :f_repaintBehavior) :jm_onChangeRepaint (JR/invoke this :jm_getCanvas)))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "onMotionGestureEvent" _e))))))

(set jproto (table/setproto @{:java-type "ImmediateCommandFormInputProcessor" :java-interfaces [] :jm_onPressGameKeyEvent jm_onPressGameKeyEvent :types_jm_onPressGameKeyEvent_1 ["Any" "GameKeyEvent" ]  :jm_onPressGameKeyEvent_1 jm_onPressGameKeyEvent :jm_onDownGameKeyEvent jm_onDownGameKeyEvent :types_jm_onDownGameKeyEvent_1 ["Any" "GameKeyEvent" ]  :jm_onDownGameKeyEvent_1 jm_onDownGameKeyEvent :jm_onUpGameKeyEvent jm_onUpGameKeyEvent :types_jm_onUpGameKeyEvent_1 ["Any" "GameKeyEvent" ]  :jm_onUpGameKeyEvent_1 jm_onUpGameKeyEvent :jm_onMotionGestureEvent jm_onMotionGestureEvent :types_jm_onMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onMotionGestureEvent_1 jm_onMotionGestureEvent} CommandFormInputProcessor/jproto))


