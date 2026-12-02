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
(defn- Canvas/jstatic_KEY_STAR [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Canvas" "jstatic_KEY_STAR" args))
(defn- GameInputStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/GameInputStrings" "jm_getInstance" args))
(defn- TouchMotionGestureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" "jm_getInstance" args))
(defn- RectangleCollisionUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/math/RectangleCollisionUtil" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(import ./BasicMenuInputProcessor :as BasicMenuInputProcessor)

# Java class PopupMenuInputProcessor
(var jproto nil)
(var jnew_4 nil)
(var jm_init nil)
(var jm_processInput nil)
(var jm_processInputList nil)
(var jm_processMotionInputs nil)
(var jm_processMotionInput nil)

    
(set jnew_4 (fn jnew_4 [_gameKeyEventList _playerInputId _gameCanvas _rectangle]
    (var this (JR/constructorTable @{:jclass "PopupMenuInputProcessor" :jname "org.allbinary.game.displayable.canvas.PopupMenuInputProcessor" :f_rectangleCollisionUtil nil :f_CLICK_DELAY 0 :f_clickTimeHelper nil :f_rectangle nil} jproto))
        (JR/initReceiver this BasicMenuInputProcessor/jproto BasicMenuInputProcessor/jnew_3 _gameKeyEventList _playerInputId _gameCanvas)
    (put this :f_rectangleCollisionUtil (RectangleCollisionUtil/jm_getInstance))
    (put this :f_CLICK_DELAY 120)
    (put this :f_clickTimeHelper (TimeDelayHelper/jnew_1 (this :f_CLICK_DELAY)))
    
        (set (this :f_rectangle) _rectangle)
    this))
    
(set jm_init (fn jm_init [this _rectangle]
        (set (this :f_rectangle) _rectangle)))
    
(set jm_processInput (fn jm_processInput [this _key]
        (if (= _key (Canvas/jstatic_KEY_STAR))
            (do
            (var _gameCanvas (JR/invoke this :jm_getCanvas))
            (JR/invoke _gameCanvas :jm_toggleMenu)
            (break 1)))
        (break 0)))
    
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
                (if (not (nil? _gameKeyEvent))
                    (do
                    (set _key (JR/invoke _gameKeyEvent :jm_getKey))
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
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((GameInputStrings/jm_getInstance) :f_PROCESS_INPUT) _e)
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
        (if (nil? _motionGestureEvent)
            (do
            (JR/invoke (this :f_logUtil) :jm_putF "Exception: Bug" this ((this :f_gameInputStrings) :f_PROCESS_MOTION_INPUT))
            (break)))
        (var _touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance))
        (var _motionGestureInput (JR/invoke _motionGestureEvent :jm_getMotionGesture))
        (if (= _motionGestureInput (_touchMotionGestureFactory :f_RELEASED))
            (do
            (var _point (JR/invoke _motionGestureEvent :jm_getCurrentPoint))
            (var _rectPoint (JR/invoke (this :f_rectangle) :jm_getPoint))
            (if (JR/invoke (this :f_rectangleCollisionUtil) :jm_isInside (JR/invoke _rectPoint :jm_getX) (JR/invoke _rectPoint :jm_getY) (JR/i32 (+ (JR/invoke (this :f_rectangle) :jm_getMaxX) 20)) (JR/invoke (this :f_rectangle) :jm_getMaxY) (JR/invoke _point :jm_getX) (JR/invoke _point :jm_getY))
                (do
                (if (JR/invoke (this :f_clickTimeHelper) :jm_isTimeTNT)
                    (do
                    (var _gameCanvas (JR/invoke this :jm_getCanvas))
                    (JR/invoke _gameCanvas :jm_toggleMenu)))))))))

(set jproto (table/setproto @{:java-type "PopupMenuInputProcessor" :java-interfaces [] :jm_init jm_init :types_jm_init_1 ["Any" "Rectangle" ]  :jm_init_1 jm_init :jm_processInput jm_processInput :jm_processInput_1 jm_processInput :jm_processInputList jm_processInputList :jm_processInputList_0 jm_processInputList :jm_processMotionInputs jm_processMotionInputs :jm_processMotionInputs_0 jm_processMotionInputs :jm_processMotionInput jm_processMotionInput :types_jm_processMotionInput_1 ["Any" "MotionGestureEvent" ]  :jm_processMotionInput_1 jm_processMotionInput} BasicMenuInputProcessor/jproto))


