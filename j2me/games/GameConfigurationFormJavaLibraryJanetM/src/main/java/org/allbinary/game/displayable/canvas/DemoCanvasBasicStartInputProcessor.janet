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
(defn- NullCanvas/jstatic_NULL_CANVAS [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/NullCanvas" "jstatic_NULL_CANVAS" args))
(defn- GameCommandsFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/commands/GameCommandsFactory" "jm_getInstance" args))
(defn- GameInputStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/GameInputStrings" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ./BasicMenuInputProcessor :as BasicMenuInputProcessor)

# Java class DemoCanvasBasicStartInputProcessor
(var jproto nil)
(var jnew_2 nil)
(var jm_processInputList nil)

    
(set jnew_2 (fn jnew_2 [_gameKeyEventList _gameCanvas]
    (var this (JR/constructorTable @{:jclass "DemoCanvasBasicStartInputProcessor" :jname "org.allbinary.game.displayable.canvas.DemoCanvasBasicStartInputProcessor"} jproto))
        (JR/initReceiver this BasicMenuInputProcessor/jproto BasicMenuInputProcessor/jnew_3 _gameKeyEventList (JR/i32 (- 1)) _gameCanvas)
    this))
    
(set jm_processInputList (fn jm_processInputList [this]
        (var _list (JR/invoke this :jm_getGameKeyEventList))
        (var _size (JR/invoke _list :jm_size))
        (var _gameKeyEvent nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _gameKeyEvent ((_list :f_objectArray) _index))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Start GameKey: ") :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _gameKeyEvent)) :jm_toString) this ((GameInputStrings/jm_getInstance) :f_PROCESS_INPUT)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke (JR/invoke (JR/invoke this :jm_getCanvas) :jm_getCustomCommandListener) :jm_commandAction ((GameCommandsFactory/jm_getInstance) :f_START_COMMAND) (NullCanvas/jstatic_NULL_CANVAS))
        _size))

(set jproto (table/setproto @{:java-type "DemoCanvasBasicStartInputProcessor" :java-interfaces [] :jm_processInputList jm_processInputList :jm_processInputList_0 jm_processInputList} BasicMenuInputProcessor/jproto))


