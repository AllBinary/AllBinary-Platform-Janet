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
(defn- GameKeyFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/GameKeyFactory" "jm_getInstance" args))
(import ../../../../../org/allbinary/game/input/InputProcessor :as InputProcessor)
(defn- PlatformInputMappingFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/PlatformInputMappingFactory" "jm_getInstance" args))
(defn- DownGameKeyEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/event/DownGameKeyEventHandler" "jm_getInstance" args))
(defn- DownKeyEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/event/DownKeyEventHandler" "jm_getInstance" args))
(defn- GameKeyEventFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/event/GameKeyEventFactory" "jm_getInstance" args))
(defn- UpGameKeyEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/event/UpGameKeyEventHandler" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(import ../../../../../java/lang/Integer :as Integer)

# Java class GameCanvasInputProcessor
(var jproto nil)
(var jnew_1 nil)
(var jm_keyPressedByDevice nil)
(var jm_keyReleasedByDevice nil)
(var jm_removeGameKeyEvent nil)

    
(set jnew_1 (fn jnew_1 [_allBinaryGameCanvas]
    (var this (JR/constructorTable @{:jclass "GameCanvasInputProcessor" :jname "org.allbinary.game.displayable.canvas.GameCanvasInputProcessor" :f_logUtil nil :f_allBinaryGameCanvas nil :f_downGameKeyEventHandler nil :f_upGameKeyEventHandler nil :f_downKeyEventHandler nil :f_smallIntegerSingletonFactory nil :f_inputToGameKeyMapping nil :f_NONE nil :f_gameKeyEventFactory nil} jproto))
    (JR/initReceiver this InputProcessor/jproto InputProcessor/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    (put this :f_downGameKeyEventHandler (DownGameKeyEventHandler/jm_getInstance))
    (put this :f_upGameKeyEventHandler (UpGameKeyEventHandler/jm_getInstance))
    (put this :f_downKeyEventHandler (DownKeyEventHandler/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_inputToGameKeyMapping (JR/invoke (JR/invoke (PlatformInputMappingFactory/jm_getInstance) :jm_getPersistentInputMappingInstance) :jm_getInputMapping))
    (put this :f_NONE ((GameKeyFactory/jm_getInstance) :f_NONE))
    (put this :f_gameKeyEventFactory (GameKeyEventFactory/jm_getInstance))
        (set (this :f_allBinaryGameCanvas) _allBinaryGameCanvas)
        (JR/invoke (this :f_inputToGameKeyMapping) :jm_init (this :f_allBinaryGameCanvas))
    this))
    
(set jm_keyPressedByDevice (fn jm_keyPressedByDevice [this _keyCode _deviceId]
        (try
            (do
            (var _gameKey (JR/invoke (this :f_inputToGameKeyMapping) :jm_getInstanceForCanvas (this :f_allBinaryGameCanvas) _keyCode))
            (if (not= _gameKey (this :f_NONE))
                (do
                (var _gameKeyEvent (JR/invoke (this :f_gameKeyEventFactory) :jm_getInstanceForInput (this :f_allBinaryGameCanvas) _gameKey))
                (JR/invoke (this :f_downGameKeyEventHandler) :jm_fireEvent _gameKeyEvent)
                (JR/invoke (JR/invoke (this :f_downGameKeyEventHandler) :jm_getInstanceForDevice _deviceId) :jm_fireEvent _gameKeyEvent))
                (do
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_gameInputStrings) :f_NO_KEY)) :jm_appendint _keyCode) :jm_toString) this ((this :f_gameInputStrings) :f_ADD_KEY_EVENT))))
            (var _keyCodeAsInteger (JR/invoke (this :f_smallIntegerSingletonFactory) :jm_getAtNoThrow _keyCode))
            (JR/invoke (this :f_downKeyEventHandler) :jm_fireEventI _keyCodeAsInteger)
            (JR/invoke (JR/invoke (this :f_downKeyEventHandler) :jm_getInstanceForDevice _deviceId) :jm_fireEventI _keyCodeAsInteger))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put "Key Event Error" this ((this :f_gameInputStrings) :f_ADD_KEY_EVENT) _e))))))
    
(set jm_keyReleasedByDevice (fn jm_keyReleasedByDevice [this _canvas _keyCode _deviceId]
        (JR/invoke this :jm_removeGameKeyEvent _canvas _keyCode _deviceId false)))
    
(set jm_removeGameKeyEvent (fn jm_removeGameKeyEvent [this _canvas _keyCode _deviceId _repeated]
        (try
            (do
            (var _gameKey (JR/invoke (this :f_inputToGameKeyMapping) :jm_getInstanceForCanvas _canvas _keyCode))
            (if (not= _gameKey (this :f_NONE))
                (do
                (var _gameKeyEventSourceInterface _canvas)
                (var _gameKeyEvent (JR/invoke (this :f_gameKeyEventFactory) :jm_getInstanceForInput _gameKeyEventSourceInterface _gameKey))
                (JR/invoke (this :f_upGameKeyEventHandler) :jm_fireEvent _gameKeyEvent)
                (JR/invoke (JR/invoke (this :f_upGameKeyEventHandler) :jm_getInstanceForDevice _deviceId) :jm_fireEvent _gameKeyEvent))
                (do
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_gameInputStrings) :f_NO_KEY)) :jm_appendint _keyCode) :jm_toString) this ((this :f_gameInputStrings) :f_REMOVE_KEY_EVENT)))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put "Key Event Error" this ((this :f_gameInputStrings) :f_REMOVE_KEY_EVENT) _e))))))

(set jproto (table/setproto @{:java-type "GameCanvasInputProcessor" :java-interfaces [] :jm_keyPressedByDevice jm_keyPressedByDevice :jm_keyPressedByDevice_2 jm_keyPressedByDevice :jm_keyReleasedByDevice jm_keyReleasedByDevice :types_jm_keyReleasedByDevice_3 ["Any" "Canvas" "INT" "INT" ]  :jm_keyReleasedByDevice_3 jm_keyReleasedByDevice :jm_removeGameKeyEvent jm_removeGameKeyEvent :types_jm_removeGameKeyEvent_4 ["Any" "Canvas" "INT" "INT" "BOOLEAN" ]  :jm_removeGameKeyEvent_4 jm_removeGameKeyEvent} InputProcessor/jproto))


