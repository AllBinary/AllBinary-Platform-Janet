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
# package org.allbinary.input.motion.button

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- DownGameKeyEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/event/DownGameKeyEventHandler" "jm_getInstance" args))
(defn- UpGameKeyEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/event/UpGameKeyEventHandler" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- RectangleCollisionUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/math/RectangleCollisionUtil" "jm_getInstance" args))
(defn- BasicTouchInputFactory/jm_getInstance [& args] (JR/call jfile "./BasicTouchInputFactory" "jm_getInstance" args))
(defn- CurrentlyPressedTouchButtonSingleton/jm_getInstance [& args] (JR/call jfile "./CurrentlyPressedTouchButtonSingleton" "jm_getInstance" args))
(defn- ReleaseHelper/jnew_1 [& args] (JR/call jfile "./ReleaseHelper" "jnew_1" args))
(defn- TouchScreenFactory/jm_getInstance [& args] (JR/call jfile "./TouchScreenFactory" "jm_getInstance" args))
(defn- MultitouchReleaseHelper/jnew_1 [& args] (JR/call jfile "./MultitouchReleaseHelper" "jnew_1" args))
(defn- TouchButtonFactory/jm_getInstance [& args] (JR/call jfile "./TouchButtonFactory" "jm_getInstance" args))

# Java class TouchButtonRecognizer
(var jproto nil)
(var jnew_0 nil)
(var jm_processRelease nil)
(var jm_releaseTouchButtonInput nil)
(var jm_pressTouchButtonInput nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "TouchButtonRecognizer" :jname "org.allbinary.input.motion.button.TouchButtonRecognizer" :f_logUtil nil :f_rectangleCollisionUtil nil :f_upGameKeyEventHandler nil :f_downGameKeyEventHandler nil :f_lastPressedTouchButtonInput nil :f_currentlyPressedTouchButtonSingleton nil :f_releaseHelper nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_rectangleCollisionUtil (RectangleCollisionUtil/jm_getInstance))
    (put this :f_upGameKeyEventHandler (UpGameKeyEventHandler/jm_getInstance))
    (put this :f_downGameKeyEventHandler (DownGameKeyEventHandler/jm_getInstance))
    (put this :f_lastPressedTouchButtonInput ((BasicTouchInputFactory/jm_getInstance) :f_NONE))
    (put this :f_currentlyPressedTouchButtonSingleton (CurrentlyPressedTouchButtonSingleton/jm_getInstance))
    
        (if (JR/invoke (TouchScreenFactory/jm_getInstance) :jm_isMultiTouch)
            (do
            (set (this :f_releaseHelper) (MultitouchReleaseHelper/jnew_1 this)))
            (do
            (set (this :f_releaseHelper) (ReleaseHelper/jnew_1 this))))
    this))
    
(set jm_processRelease (fn jm_processRelease [this _touchButtonInput _deviceId]
        (JR/invoke (this :f_releaseHelper) :jm_release _touchButtonInput _deviceId)
        (var _gameKeyEvent (JR/invoke _touchButtonInput :jm_getGameKeyEvent))
        (JR/invoke (this :f_upGameKeyEventHandler) :jm_fireEvent _gameKeyEvent)
        (JR/invoke (JR/invoke (this :f_upGameKeyEventHandler) :jm_getInstanceForDevice _deviceId) :jm_fireEvent _gameKeyEvent)
        (JR/invoke (this :f_currentlyPressedTouchButtonSingleton) :jm_remove _touchButtonInput)))
    
(set jm_releaseTouchButtonInput (fn jm_releaseTouchButtonInput [this _x _y _deviceId]
    (label jreturn
        (var _touchButtonInput (this :f_lastPressedTouchButtonInput))
        (if (JR/invoke (this :f_currentlyPressedTouchButtonSingleton) :jm_contains _touchButtonInput)
            (do
            (set (this :f_lastPressedTouchButtonInput) ((BasicTouchInputFactory/jm_getInstance) :f_NONE))
            (JR/invoke this :jm_processRelease _touchButtonInput _deviceId)
            (return jreturn true))
            (do
            (var _list (JR/invoke (TouchButtonFactory/jm_getInstance) :jm_getList))
            (var _rectangle nil)
            (var _point nil)
            (var _touchButton nil)
            (do
                (var _index (JR/i32 (- (JR/invoke _list :jm_size) 1)))
                (while (>= _index 0)
                    (do
                (set _touchButton ((_list :f_objectArray) _index))
                (set _rectangle (JR/invoke _touchButton :jm_getRectangle))
                (set _point (JR/invoke _rectangle :jm_getPoint))
                (if (JR/invoke (this :f_rectangleCollisionUtil) :jm_isInside (JR/invoke _point :jm_getX) (JR/invoke _point :jm_getY) (JR/invoke _rectangle :jm_getMaxX) (JR/invoke _rectangle :jm_getMaxY) _x _y)
                    (do
                    (set _touchButtonInput (JR/invoke _touchButton :jm_getTouchButtonInput))
                    (JR/invoke this :jm_processRelease _touchButtonInput _deviceId)
                    (return jreturn true))))
                    (do (set _index (JR/i32 (- _index 1))))))))
        (return jreturn false))))
    
(set jm_pressTouchButtonInput (fn jm_pressTouchButtonInput [this _x _y _deviceId]
    (label jreturn
        (var _list (JR/invoke (TouchButtonFactory/jm_getInstance) :jm_getList))
        (var _rectangle nil)
        (var _point nil)
        (var _touchButton nil)
        (var _touchButtonInput nil)
        (var _gameKeyEvent nil)
        (do
            (var _index (JR/i32 (- (JR/invoke _list :jm_size) 1)))
            (while (>= _index 0)
                (do
            (set _touchButton ((_list :f_objectArray) _index))
            (set _rectangle (JR/invoke _touchButton :jm_getRectangle))
            (set _point (JR/invoke _rectangle :jm_getPoint))
            (if (JR/invoke (this :f_rectangleCollisionUtil) :jm_isInside (JR/invoke _point :jm_getX) (JR/invoke _point :jm_getY) (JR/invoke _rectangle :jm_getMaxX) (JR/invoke _rectangle :jm_getMaxY) _x _y)
                (do
                (set _touchButtonInput (JR/invoke _touchButton :jm_getTouchButtonInput))
                (if (not (JR/invoke (this :f_currentlyPressedTouchButtonSingleton) :jm_contains _touchButtonInput))
                    (do
                    (JR/invoke (this :f_releaseHelper) :jm_release _touchButtonInput _deviceId)
                    (set (this :f_lastPressedTouchButtonInput) _touchButtonInput)
                    (JR/invoke (this :f_currentlyPressedTouchButtonSingleton) :jm_add _touchButtonInput)
                    (set _gameKeyEvent (JR/invoke _touchButtonInput :jm_getGameKeyEvent))
                    (JR/invoke (this :f_downGameKeyEventHandler) :jm_fireEvent _gameKeyEvent)
                    (JR/invoke (JR/invoke (this :f_downGameKeyEventHandler) :jm_getInstanceForDevice _deviceId) :jm_fireEvent _gameKeyEvent)))
                (return jreturn true))))
                (do (set _index (JR/i32 (- _index 1))))))
        (return jreturn false))))

(set jproto @{:java-type "TouchButtonRecognizer" :java-interfaces [] :jm_processRelease jm_processRelease :types_jm_processRelease_2 ["Any" "TouchButtonInput" "INT" ]  :jm_processRelease_2 jm_processRelease :jm_releaseTouchButtonInput jm_releaseTouchButtonInput :jm_releaseTouchButtonInput_3 jm_releaseTouchButtonInput :jm_pressTouchButtonInput jm_pressTouchButtonInput :jm_pressTouchButtonInput_3 jm_pressTouchButtonInput})


