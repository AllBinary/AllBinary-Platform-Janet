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
# package org.allbinary.graphics.displayable

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../javax/microedition/lcdui/Canvas :as Canvas)
(defn- NullCommandListener/jstatic_NULL_COMMAND_LISTENER [& args] (JR/call jfile "../../../../javax/microedition/lcdui/NullCommandListener" "jstatic_NULL_COMMAND_LISTENER" args))
(defn- MyCommandsFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory" "jm_getInstance" args))
(defn- TouchJ2ME/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/input/TouchJ2ME" "jnew_0" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(defn- CanvasStrings/jm_getInstance [& args] (JR/call jfile "./CanvasStrings" "jm_getInstance" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "./DisplayInfoSingleton" "jm_getInstance" args))

# Java class MyCanvas
(var jproto nil)
(var jnew_2 nil)
(var jm_getWidth nil)
(var jm_getHeight nil)
(var jm_setFullScreenMode nil)
(var jm_sizeChanged nil)
(var jm_getCommandStack nil)
(var jm_isCommand nil)
(var jm_addCommand nil)
(var jm_removeCommand nil)
(var jm_removeAllCommands nil)
(var jm_setCommandListener nil)
(var jm_getCustomCommandListener nil)
(var jm_isPaused nil)
(var jm_removePauseCommand nil)
(var jm_pause nil)
(var jm_unPause nil)
(var jm_process nil)
(var jm_paint nil)
(var jm_draw nil)
(var jm_hasChild nil)
(var jm_destroy nil)
(var jm_setPaused nil)
(var jm_keyPressedByDevice nil)
(var jm_keyRepeatedByDevice nil)
(var jm_keyReleasedByDevice nil)
(var jm_pointerDragged nil)
(var jm_pointerPressed nil)
(var jm_pointerReleased nil)
(var jm_nextSong nil)

    
(set jnew_2 (fn jnew_2 [_name _childNameList]
    (var this (JR/constructorTable @{:jclass "MyCanvas" :jname "org.allbinary.graphics.displayable.MyCanvas" :f_logUtil nil :f_commonStrings nil :f_canvasStrings nil :f_stringUtil nil :f_displayInfo nil :f_name nil :f_childNameList nil :f_commandStack nil :f_commandListener nil :f_paused false :f_touchME nil} jproto))
    (JR/initReceiver this Canvas/jproto Canvas/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_canvasStrings (CanvasStrings/jm_getInstance))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_displayInfo (DisplayInfoSingleton/jm_getInstance))
    
    
    
    (put this :f_commandListener (NullCommandListener/jstatic_NULL_COMMAND_LISTENER))
    
    (put this :f_touchME (TouchJ2ME/jnew_0))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_CONSTRUCTOR) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (JR/invoke (this :f_displayInfo) :jm_update this ((this :f_canvasStrings) :f_CONSTRUCTOR))
        (set (this :f_name) _name)
        (set (this :f_childNameList) _childNameList)
        (set (this :f_commandStack) (JR/invoke (StdUtil/jm_getInstance) :jm_createStack))
    this))
    
(set jm_getWidth (fn jm_getWidth [this]
        (JR/invokeFrom Canvas/jproto this :jm_getWidth)))
    
(set jm_getHeight (fn jm_getHeight [this]
        (JR/invokeFrom Canvas/jproto this :jm_getHeight)))
    
(set jm_setFullScreenMode (fn jm_setFullScreenMode [this _mode]
        (JR/invokeFrom Canvas/jproto this :jm_setFullScreenMode _mode)
        (JR/invoke (this :f_displayInfo) :jm_update this ((this :f_canvasStrings) :f_SET_FULL_SCREEN_MODE))))
    
(set jm_sizeChanged (fn jm_sizeChanged [this _w _h]
        (JR/invoke (this :f_displayInfo) :jm_update this ((this :f_canvasStrings) :f_SIZE_CHANGED))))
    
(set jm_getCommandStack (fn jm_getCommandStack [this]
        (this :f_commandStack)))
    
(set jm_isCommand (fn jm_isCommand [this _command]
        (JR/invoke (this :f_commandStack) :jm_contains _command)))
    
(set jm_addCommand (fn jm_addCommand [this _command]
        (if (not (JR/invoke (this :f_commandStack) :jm_contains _command))
            (do
            (JR/invoke (this :f_commandStack) :jm_push _command)
            (JR/invokeFrom Canvas/jproto this :jm_addCommand _command)))))
    
(set jm_removeCommand (fn jm_removeCommand [this _command]
        (JR/invoke (this :f_commandStack) :jm_removeElement _command)
        (JR/invokeFrom Canvas/jproto this :jm_removeCommand _command)))
    
(set jm_removeAllCommands (fn jm_removeAllCommands [this]
        (var _size (JR/invoke (this :f_commandStack) :jm_size))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invokeFrom Canvas/jproto this :jm_removeCommand (JR/invoke (this :f_commandStack) :jm_pop)))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_setCommandListener (fn jm_setCommandListener [this _l]
        (JR/invokeFrom Canvas/jproto this :jm_setCommandListener _l)
        (set (this :f_commandListener) _l)))
    
(set jm_getCustomCommandListener (fn jm_getCustomCommandListener [this]
        (this :f_commandListener)))
    
(set jm_isPaused (fn jm_isPaused [this]
        (this :f_paused)))
    
(set jm_removePauseCommand (fn jm_removePauseCommand [this]
        (JR/invoke this :jm_removeCommand ((MyCommandsFactory/jm_getInstance) :f_PAUSE_COMMAND))))
    
(set jm_pause (fn jm_pause [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_canvasStrings) :f_PAUSE))
        (JR/invoke this :jm_removePauseCommand)
        (JR/invoke this :jm_addCommand ((MyCommandsFactory/jm_getInstance) :f_RESUME_COMMAND))
        (JR/invoke this :jm_setPaused true)))
    
(set jm_unPause (fn jm_unPause [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_canvasStrings) :f_UN_PAUSE))
        (JR/invoke this :jm_removeCommand ((MyCommandsFactory/jm_getInstance) :f_RESUME_COMMAND))
        (JR/invoke this :jm_addCommand ((MyCommandsFactory/jm_getInstance) :f_PAUSE_COMMAND))
        (JR/invoke this :jm_setPaused false)))
    
(set jm_process (fn jm_process [this]
        (JR/invoke (this :f_displayInfo) :jm_process)))
    
(set jm_paint (fn jm_paint [this _graphics]
    nil))
    
(set jm_draw (fn jm_draw [this _graphics]
    nil))
    
(set jm_hasChild (fn jm_hasChild [this _displayable]
        (JR/invoke (this :f_childNameList) :jm_contains (_displayable :f_name))))
    
(set jm_destroy (fn jm_destroy [this]
        (JR/invoke (this :f_logUtil) :jm_putF "Destroyed MyCanvas" this "destroy")))
    
(set jm_setPaused (fn jm_setPaused [this _isPaused]
        (set (this :f_paused) _isPaused)))
    
(set jm_keyPressedByDevice (fn jm_keyPressedByDevice [this _keyCode _deviceId]
    nil))
    
(set jm_keyRepeatedByDevice (fn jm_keyRepeatedByDevice [this _keyCode _deviceId]
    nil))
    
(set jm_keyReleasedByDevice (fn jm_keyReleasedByDevice [this _keyCode _deviceId]
    nil))
    
(set jm_pointerDragged (fn jm_pointerDragged [this _x _y]
        (JR/invoke (this :f_touchME) :jm_pointerDragged _x _y)))
    
(set jm_pointerPressed (fn jm_pointerPressed [this _x _y]
        (JR/invoke (this :f_touchME) :jm_pointerPressed _x _y)))
    
(set jm_pointerReleased (fn jm_pointerReleased [this _x _y]
        (JR/invoke (this :f_touchME) :jm_pointerReleased _x _y)))
    
(set jm_nextSong (fn jm_nextSong [this _nextSongSound _leftVolume _rightVolume]
    nil))

(set jproto (table/setproto @{:java-type "MyCanvas" :java-interfaces ["DisplayableInterface" "MyCommandInterface" ] :jm_getWidth jm_getWidth :jm_getWidth_0 jm_getWidth :jm_getHeight jm_getHeight :jm_getHeight_0 jm_getHeight :jm_setFullScreenMode jm_setFullScreenMode :jm_setFullScreenMode_1 jm_setFullScreenMode :jm_sizeChanged jm_sizeChanged :jm_sizeChanged_2 jm_sizeChanged :jm_getCommandStack jm_getCommandStack :jm_getCommandStack_0 jm_getCommandStack :jm_isCommand jm_isCommand :types_jm_isCommand_1 ["Any" "Command" ]  :jm_isCommand_1 jm_isCommand :jm_addCommand jm_addCommand :types_jm_addCommand_1 ["Any" "Command" ]  :jm_addCommand_1 jm_addCommand :jm_removeCommand jm_removeCommand :types_jm_removeCommand_1 ["Any" "Command" ]  :jm_removeCommand_1 jm_removeCommand :jm_removeAllCommands jm_removeAllCommands :jm_removeAllCommands_0 jm_removeAllCommands :jm_setCommandListener jm_setCommandListener :types_jm_setCommandListener_1 ["Any" "CommandListener" ]  :jm_setCommandListener_1 jm_setCommandListener :jm_getCustomCommandListener jm_getCustomCommandListener :jm_getCustomCommandListener_0 jm_getCustomCommandListener :jm_isPaused jm_isPaused :jm_isPaused_0 jm_isPaused :jm_removePauseCommand jm_removePauseCommand :jm_removePauseCommand_0 jm_removePauseCommand :jm_pause jm_pause :jm_pause_0 jm_pause :jm_unPause jm_unPause :jm_unPause_0 jm_unPause :jm_process jm_process :jm_process_0 jm_process :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_draw jm_draw :types_jm_draw_1 ["Any" "Graphics" ]  :jm_draw_1 jm_draw :jm_hasChild jm_hasChild :types_jm_hasChild_1 ["Any" "MyCanvas" ]  :jm_hasChild_1 jm_hasChild :jm_destroy jm_destroy :jm_destroy_0 jm_destroy :jm_setPaused jm_setPaused :jm_setPaused_1 jm_setPaused :jm_keyPressedByDevice jm_keyPressedByDevice :jm_keyPressedByDevice_2 jm_keyPressedByDevice :jm_keyRepeatedByDevice jm_keyRepeatedByDevice :jm_keyRepeatedByDevice_2 jm_keyRepeatedByDevice :jm_keyReleasedByDevice jm_keyReleasedByDevice :jm_keyReleasedByDevice_2 jm_keyReleasedByDevice :jm_pointerDragged jm_pointerDragged :jm_pointerDragged_2 jm_pointerDragged :jm_pointerPressed jm_pointerPressed :jm_pointerPressed_2 jm_pointerPressed :jm_pointerReleased jm_pointerReleased :jm_pointerReleased_2 jm_pointerReleased :jm_nextSong jm_nextSong :types_jm_nextSong_3 ["Any" "Sound" "INT" "INT" ]  :jm_nextSong_3 jm_nextSong} Canvas/jproto))


