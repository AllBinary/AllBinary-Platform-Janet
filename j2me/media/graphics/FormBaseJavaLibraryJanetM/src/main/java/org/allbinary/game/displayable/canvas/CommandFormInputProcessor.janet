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
(defn- Canvas/jstatic_LEFT [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Canvas" "jstatic_LEFT" args))
(defn- Canvas/jstatic_RIGHT [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Canvas" "jstatic_RIGHT" args))
(defn- Canvas/jstatic_UP [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Canvas" "jstatic_UP" args))
(defn- Canvas/jstatic_DOWN [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Canvas" "jstatic_DOWN" args))
(defn- Canvas/jstatic_FIRE [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Canvas" "jstatic_FIRE" args))
(defn- GameCommandsFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/commands/GameCommandsFactory" "jm_getInstance" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- InputFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/feature/InputFeatureFactory" "jm_getInstance" args))
(defn- GameKeyEventFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/event/GameKeyEventFactory" "jm_getInstance" args))
(defn- SWTUtil/jstatic_isSWT [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/SWTUtil" "jstatic_isSWT" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- TouchMotionGestureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- PrimaryPlayerQueueFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/PrimaryPlayerQueueFactory" "jm_getInstance" args))
(defn- SelectSound/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/SelectSound" "jm_getInstance" args))
(defn- PrimaryThreadPool/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/thread/PrimaryThreadPool" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(import ./BasicMenuInputProcessor :as BasicMenuInputProcessor)
(defn- CommandRunnable/jnew_2 [& args] (JR/call jfile "./CommandRunnable" "jnew_2" args))

#In general allow scrolling of the menu and selection the center item
# Java class CommandFormInputProcessor
(var jproto nil)
(var jnew_4 nil)
(var jm_processInput nil)
(var jm_processCommand nil)
(var jm_processInputList nil)
(var jm_processMotionInputs nil)
(var jm_processMotionInput nil)
(var jm_toString nil)

    
(set jnew_4 (fn jnew_4 [_gameKeyEventList _playerInputId _gameCanvas _form]
    (var this (JR/constructorTable @{:jclass "CommandFormInputProcessor" :jname "org.allbinary.game.displayable.canvas.CommandFormInputProcessor" :f_MOTION_GESTURE_SOURCE_ID 0 :f_CLICK_DELAY 0 :f_clickTimeHelper nil :f_DOUBLE_CLICK_DELAY 0 :f_doubleClickTimeHelper nil :f_isSingleKeyProcessing false :f_form nil :f_hasPressed false :f_PROCESS_COMMAND nil :f_NAME_LABEL nil} jproto))
        (JR/initReceiver this BasicMenuInputProcessor/jproto BasicMenuInputProcessor/jnew_3 _gameKeyEventList _playerInputId _gameCanvas)
    (put this :f_MOTION_GESTURE_SOURCE_ID ((GameKeyEventFactory/jm_getInstance) :f_MOTION_GESTURE_SOURCE_ID))
    (put this :f_CLICK_DELAY 150)
    (put this :f_clickTimeHelper (TimeDelayHelper/jnew_1 (this :f_CLICK_DELAY)))
    (put this :f_DOUBLE_CLICK_DELAY 1200)
    (put this :f_doubleClickTimeHelper (TimeDelayHelper/jnew_1 (this :f_DOUBLE_CLICK_DELAY)))
    (put this :f_isSingleKeyProcessing (JR/invoke (InputFeatureFactory/jm_getInstance) :jm_isSingleKeyProcessing))
    
    (put this :f_hasPressed false)
    (put this :f_PROCESS_COMMAND "processCommand")
    (put this :f_NAME_LABEL " ScrollSelectionForm: ")
        (set (this :f_form) _form)
    this))
    
(set jm_processInput (fn jm_processInput [this _key]
        (if (or (or (or (= _key (Canvas/jstatic_LEFT)) (= _key (Canvas/jstatic_RIGHT))) (= _key (Canvas/jstatic_UP))) (= _key (Canvas/jstatic_DOWN)))
            (do
            (JR/invoke (PrimaryPlayerQueueFactory/jm_getInstance) :jm_add (SelectSound/jm_getInstance))
            (JR/invoke (this :f_form) :jm_processInputKey _key)
            (break 1))
            (if (= _key (Canvas/jstatic_FIRE))
            (do
            (JR/invoke (PrimaryPlayerQueueFactory/jm_getInstance) :jm_add (SelectSound/jm_getInstance))
            (break (JR/invoke this :jm_processCommand)))))
        (break 0)))
    
(set jm_processCommand (fn jm_processCommand [this]
        (var _commandCurrentSelectionForm (this :f_form))
        (var _command (JR/invoke _commandCurrentSelectionForm :jm_getSelectedCommand))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _command :jm_toString) this (this :f_PROCESS_COMMAND))
        (var _features (Features/jm_getInstance))
        (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
        (if (and (and (SWTUtil/jstatic_isSWT) (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL))) (not= _command ((GameCommandsFactory/jm_getInstance) :f_EXIT_COMMAND)))
            (do
            (JR/invoke (CommandRunnable/jnew_2 this _command) :jm_run))
            (do
            (JR/invoke (PrimaryThreadPool/jm_getInstance) :jm_runTask (CommandRunnable/jnew_2 this _command))))
        (if (= _command ((GameCommandsFactory/jm_getInstance) :f_QUIT_COMMAND))
            (do
            (break (JR/i32 (- 1))))
            (do
            (break 1)))))
    
(set jm_processInputList (fn jm_processInputList [this]
    (label jreturn
        (try
            (do
            (var _motionInputsIndex (JR/invoke this :jm_processMotionInputs))
            (var _list (JR/invoke this :jm_getGameKeyEventList))
            (var _size (JR/invoke _list :jm_size))
            (var _key 0)
            (var _gameKeyEvent nil)
            (do
                (var _index 0)
                (var jbreak false)
                (while (and (not jbreak) (< _index _size))
                    (label jcontinue
                (set _gameKeyEvent ((_list :f_objectArray) _index))
                (set _key (JR/invoke _gameKeyEvent :jm_getKey))
                (if (not= (JR/invoke _gameKeyEvent :jm_getSourceId) (this :f_MOTION_GESTURE_SOURCE_ID))
                    (do
                    (if (= (JR/invoke this :jm_processInput _key) 1)
                        (do
                        (do (set jbreak true) (return jcontinue)))))))
                    (unless jbreak (set _index (JR/i32 (+ _index 1))))))
            (JR/invoke this :jm_clear)
            (if (or (> _size 0) (>= _motionInputsIndex 0))
                (do
                (return jreturn 1))
                (do
                (return jreturn (JR/i32 (- 1))))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_gameInputStrings) :f_PROCESS_INPUT) _e)
            (return jreturn (JR/i32 (- 1)))))))))
    
(set jm_processMotionInputs (fn jm_processMotionInputs [this]
        (var _lastIndex (JR/i32 (- (JR/invoke (this :f_motionGestureEventList) :jm_size) 1)))
        (if (>= _lastIndex 0)
            (do
            (var _motionGestureEvent (((this :f_motionGestureEventList) :f_objectArray) _lastIndex))
            (JR/invoke this :jm_processMotionInput _motionGestureEvent)))
        (JR/invoke (this :f_motionGestureEventList) :jm_clear)
        _lastIndex))
    
(set jm_processMotionInput (fn jm_processMotionInput [this _motionGestureEvent]
        (var _touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance))
        (var _motionGestureInput (JR/invoke _motionGestureEvent :jm_getMotionGesture))
        (if (= _motionGestureInput (_touchMotionGestureFactory :f_RELEASED))
            (do
            (var _point (JR/invoke _motionGestureEvent :jm_getCurrentPoint))
            (if (JR/invoke (this :f_form) :jm_isInForm _point)
                (do
                (var _index (JR/invoke (this :f_form) :jm_getSelectedIndexForPoint _point))
                (if (not= _index (JR/i32 (- 1)))
                    (do
                    (JR/invoke (PrimaryPlayerQueueFactory/jm_getInstance) :jm_add (SelectSound/jm_getInstance))
                    (if (= _index (JR/invoke (this :f_form) :jm_getSelectedIndex))
                        (do
                        (if (JR/invoke (this :f_clickTimeHelper) :jm_isTimeTNT)
                            (do
                            (JR/invoke this :jm_processCommand))))
                        (do
                        (JR/invoke (this :f_form) :jm_setSelectedIndex _index))))
                    (do
                    nil))))
            (if (this :f_hasPressed)
                (do
                (if (not (JR/invoke (this :f_doubleClickTimeHelper) :jm_isTimeTNT))
                    (do
                    (JR/invoke (this :f_logUtil) :jm_putF "Double Press" this ((this :f_gameInputStrings) :f_PROCESS_MOTION_INPUT))
                    (JR/invoke this :jm_processCommand)))
                (set ((this :f_doubleClickTimeHelper) :f_delay) (this :f_DOUBLE_CLICK_DELAY))
                (JR/invoke (this :f_doubleClickTimeHelper) :jm_setStartTimeTNT)))
            (set (this :f_hasPressed) false))
            (if (= _motionGestureInput (_touchMotionGestureFactory :f_PRESSED))
            (do
            (set ((this :f_doubleClickTimeHelper) :f_delay) 0)
            (set (this :f_hasPressed) true))))))
    
(set jm_toString (fn jm_toString [this]
        (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (JR/invokeFrom BasicMenuInputProcessor/jproto this :jm_toString)) :jm_append (this :f_NAME_LABEL)) :jm_append (JR/invoke (this :f_form) :jm_toString)) :jm_toString)))

(set jproto (table/setproto @{:java-type "CommandFormInputProcessor" :java-interfaces [] :jm_processInput jm_processInput :jm_processInput_1 jm_processInput :jm_processCommand jm_processCommand :jm_processCommand_0 jm_processCommand :jm_processInputList jm_processInputList :jm_processInputList_0 jm_processInputList :jm_processMotionInputs jm_processMotionInputs :jm_processMotionInputs_0 jm_processMotionInputs :jm_processMotionInput jm_processMotionInput :types_jm_processMotionInput_1 ["Any" "MotionGestureEvent" ]  :jm_processMotionInput_1 jm_processMotionInput :jm_toString jm_toString :jm_toString_0 jm_toString} BasicMenuInputProcessor/jproto))


