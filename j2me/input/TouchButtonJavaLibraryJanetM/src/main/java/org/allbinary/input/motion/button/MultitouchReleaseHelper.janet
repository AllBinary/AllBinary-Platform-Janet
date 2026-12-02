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
(import ./ReleaseHelper :as ReleaseHelper)
(defn- CancelTouchButtonInputFactory/jm_getInstance [& args] (JR/call jfile "./CancelTouchButtonInputFactory" "jm_getInstance" args))

# Java class MultitouchReleaseHelper
(var jproto nil)
(var jnew_1 nil)
(var jm_release nil)

    
(set jnew_1 (fn jnew_1 [_touchButtonRecognizer]
    (var this (JR/constructorTable @{:jclass "MultitouchReleaseHelper" :jname "org.allbinary.input.motion.button.MultitouchReleaseHelper"} jproto))
        (JR/initReceiver this ReleaseHelper/jproto ReleaseHelper/jnew_1 _touchButtonRecognizer)
    this))
    
(set jm_release (fn jm_release [this _touchButtonInput _deviceId]
        (var _cancelTouchButtonInput (JR/invoke (CancelTouchButtonInputFactory/jm_getInstance) :jm_getCancel _touchButtonInput))
        (var _nextTouchButtonInput nil)
        (var _gameKeyEvent nil)
        (do
            (var _index (JR/i32 (- (JR/invoke ((this :f_touchButtonRecognizer) :f_currentlyPressedTouchButtonSingleton) :jm_size) 1)))
            (while (>= _index 0)
                (do
            (set _nextTouchButtonInput (JR/invoke ((this :f_touchButtonRecognizer) :f_currentlyPressedTouchButtonSingleton) :jm_get _index))
            (if (= _cancelTouchButtonInput _nextTouchButtonInput)
                (do
                (set _gameKeyEvent (JR/invoke _nextTouchButtonInput :jm_getGameKeyEvent))
                (JR/invoke ((this :f_touchButtonRecognizer) :f_upGameKeyEventHandler) :jm_fireEvent _gameKeyEvent)
                (JR/invoke (JR/invoke ((this :f_touchButtonRecognizer) :f_upGameKeyEventHandler) :jm_getInstanceForDevice _deviceId) :jm_fireEvent _gameKeyEvent)
                (JR/invoke ((this :f_touchButtonRecognizer) :f_currentlyPressedTouchButtonSingleton) :jm_removeAt _index))))
                (do (set _index (JR/i32 (- _index 1))))))))

(set jproto (table/setproto @{:java-type "MultitouchReleaseHelper" :java-interfaces [] :jm_release jm_release :types_jm_release_2 ["Any" "TouchButtonInput" "INT" ]  :jm_release_2 jm_release} ReleaseHelper/jproto))


