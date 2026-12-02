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
(defn- Command/jnew_4 [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Command" "jnew_4" args))
(defn- Command/jstatic_SCREEN [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Command" "jstatic_SCREEN" args))
(defn- GameCommandsFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/commands/GameCommandsFactory" "jm_getInstance" args))
(defn- GameKeyFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/GameKeyFactory" "jm_getInstance" args))
(defn- InputFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/InputFactory" "jm_getInstance" args))
(defn- PlatformInputMappingFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/PlatformInputMappingFactory" "jm_getInstance" args))
(defn- ColorFillPaintableFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/paint/ColorFillPaintableFactory" "jm_getInstance" args))
(defn- ProcessPaintable/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/graphics/paint/ProcessPaintable" "jnew_0" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ../../../../../java/lang/Integer :as Integer)
(import ./GameCommandCanvas :as GameCommandCanvas)
(defn- GameInputMappingInstructionsCanvas/jstatic_DISPLAY [& args] (JR/call jfile "./GameInputMappingInstructionsCanvas" "jstatic_DISPLAY" args))

# Java class GameInputMappingCanvas
(var jproto nil)
(var jcell_NAME :jnone)
(var jstatic_NAME nil)
(var jsetstatic_NAME nil)
(var jcell_DISPLAY :jnone)
(var jstatic_DISPLAY nil)
(var jsetstatic_DISPLAY nil)
(var jcell_DEFAULT :jnone)
(var jstatic_DEFAULT nil)
(var jsetstatic_DEFAULT nil)
(var jnew_4 nil)
(var jm_close nil)
(var jm_initCommands nil)
(var jm_keyPressed nil)
(var jm_keyReleased nil)
(var jm_keyRepeated nil)
(var jm_keyPressedByDevice nil)
(var jm_addGameKey nil)
(var jm_processInputMapping nil)
(var jm_setSelectedAction nil)
(var jm_gameActionCrud nil)
(var jm_addNewMapping nil)
(var jm_deleteCurrentMapping nil)
(var jm_setDefault nil)
(var jm_update nil)
(var jm_paint nil)

(set jstatic_NAME (fn jstatic_NAME []
  (when (= jcell_NAME :jnone) (set jcell_NAME "GameInputMappingCanvas"))
  jcell_NAME))
(set jsetstatic_NAME (fn jsetstatic_NAME [value] (set jcell_NAME value)))

(set jstatic_DISPLAY (fn jstatic_DISPLAY []
  (when (= jcell_DISPLAY :jnone) (set jcell_DISPLAY (Command/jnew_4 "Controls" ((StringUtil/jm_getInstance) :f_EMPTY_STRING) (Command/jstatic_SCREEN) 2)))
  jcell_DISPLAY))
(set jsetstatic_DISPLAY (fn jsetstatic_DISPLAY [value] (set jcell_DISPLAY value)))

(set jstatic_DEFAULT (fn jstatic_DEFAULT []
  (when (= jcell_DEFAULT :jnone) (set jcell_DEFAULT (Command/jnew_4 "Default" ((StringUtil/jm_getInstance) :f_EMPTY_STRING) (Command/jstatic_SCREEN) 2)))
  jcell_DEFAULT))
(set jsetstatic_DEFAULT (fn jsetstatic_DEFAULT [value] (set jcell_DEFAULT value)))

    
(set jnew_4 (fn jnew_4 [_abeClientInformation _commandListener _allBinaryGameLayerManager _helpPaintable]
    (var this (JR/constructorTable @{:jclass "GameInputMappingCanvas" :jname "org.allbinary.game.displayable.canvas.GameInputMappingCanvas" :f_paintable nil :f_helpPaintable nil :f_colorFillPaintable nil :f_inputMapping nil :f_NONE nil :f_abeClientInformation nil :f_selectedGameKey nil :f_selectedInput nil :f_inputFactory nil} jproto))
        (JR/initReceiver this GameCommandCanvas/jproto GameCommandCanvas/jnew_4 _commandListener (jstatic_NAME) (JR/invoke _allBinaryGameLayerManager :jm_getBackgroundBasicColor) (JR/invoke _allBinaryGameLayerManager :jm_getForegroundBasicColor))
    
    
    
    
    (put this :f_NONE ((GameKeyFactory/jm_getInstance) :f_NONE))
    
    (put this :f_selectedGameKey (this :f_NONE))
    (put this :f_selectedInput (this :f_NONE))
    (put this :f_inputFactory (InputFactory/jm_getInstance))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (if (nil? _helpPaintable)
            (do
            (error (JR/newException "Exception" "Help Paintable Exception"))))
        (set (this :f_abeClientInformation) _abeClientInformation)
        (set (this :f_helpPaintable) _helpPaintable)
        (set (this :f_inputMapping) (JR/invoke (PlatformInputMappingFactory/jm_getInstance) :jm_getPersistentInputMappingInstance))
        (set (this :f_paintable) (ProcessPaintable/jnew_0))
        (set (this :f_colorFillPaintable) (JR/invoke (ColorFillPaintableFactory/jm_getInstance) :jm_getInstance (JR/invoke _allBinaryGameLayerManager :jm_getBackgroundBasicColor) false))
    this))
    
(set jm_close (fn jm_close [this]
        (JR/invokeFrom GameCommandCanvas/jproto this :jm_close)
        (JR/invoke (this :f_paintable) :jm_process)
        (set (this :f_selectedGameKey) (this :f_NONE))
        (set (this :f_selectedInput) (this :f_NONE))
        (JR/invoke this :jm_update)))
    
(set jm_initCommands (fn jm_initCommands [this _cmdListener]
        (JR/invoke this :jm_removeAllCommands)
        (JR/invoke this :jm_addCommand ((GameCommandsFactory/jm_getInstance) :f_CLOSE_AND_SHOW_GAME_CANVAS))
        (JR/invoke this :jm_addCommand (jstatic_DEFAULT))
        (JR/invoke this :jm_addCommand (GameInputMappingInstructionsCanvas/jstatic_DISPLAY))
        (JR/invoke this :jm_setCommandListener _cmdListener)))
    
(set jm_keyPressed (fn jm_keyPressed [this _keyCode]
        (JR/invoke this :jm_keyPressedByDevice _keyCode 0)))
    
(set jm_keyReleased (fn jm_keyReleased [this _keyCode]
        (JR/invoke this :jm_keyReleasedByDevice _keyCode 0)))
    
(set jm_keyRepeated (fn jm_keyRepeated [this _keyCode]
        (JR/invoke this :jm_keyRepeatedByDevice _keyCode 0)))
    
(set jm_keyPressedByDevice (fn jm_keyPressedByDevice [this _keyCode _deviceId]
        (JR/invoke this :jm_addGameKey _keyCode false)
        (JR/invokeFrom GameCommandCanvas/jproto this :jm_keyPressedByDevice _keyCode 0)))
    
(set jm_addGameKey (fn jm_addGameKey [this _keyCode _repeated]
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Raw Device Key Code: ") :jm_append (Integer/jm_toHexString _keyCode)) :jm_toString) this ((this :f_gameInputStrings) :f_ADD_KEY_EVENT))
            (var _gameKey (JR/invoke (this :f_inputToGameKeyMapping) :jm_getInstanceForCanvas this _keyCode))
            (var _input (JR/invoke (this :f_inputFactory) :jm_getInstanceById _keyCode))
            (JR/invoke this :jm_processInputMapping _gameKey _input))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put "Key Event Error" this ((this :f_gameInputStrings) :f_ADD_KEY_EVENT) _e))))))
    
(set jm_processInputMapping (fn jm_processInputMapping [this _gameKey _input]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append "Start Passed GameKey: ")
        (JR/invoke _stringBuffer :jm_append (JR/toString (this :f_stringUtil)))
        (JR/invoke _stringBuffer :jm_append " Input: ")
        (JR/invoke _stringBuffer :jm_append (JR/toString (this :f_stringUtil)))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this ((this :f_commonStrings) :f_PROCESS))
        (if (not= (this :f_selectedGameKey) (this :f_NONE))
            (do
            (JR/invoke this :jm_gameActionCrud _gameKey _input))
            (do
            (JR/invoke this :jm_setSelectedAction _gameKey)))))
    
(set jm_setSelectedAction (fn jm_setSelectedAction [this _gameKey]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Selected GameKey: ") :jm_append (JR/toString (this :f_stringUtil))) :jm_toString) this "setSelectedAction")
        (set (this :f_selectedGameKey) _gameKey)
        (set (this :f_selectedInput) (this :f_NONE))
        (JR/invoke (this :f_helpPaintable) :jm_update (this :f_selectedGameKey) (this :f_selectedInput))
        (JR/invoke (this :f_repaintBehavior) :jm_onChangeRepaint this)))
    
(set jm_gameActionCrud (fn jm_gameActionCrud [this _gameKey _input]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append "Start GameKey: ")
        (JR/invoke _stringBuffer :jm_append (JR/toString (this :f_stringUtil)))
        (JR/invoke _stringBuffer :jm_append " Input: ")
        (JR/invoke _stringBuffer :jm_append (JR/toString (this :f_stringUtil)))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this "gameActionCrud")
        (if (= (this :f_selectedInput) (this :f_NONE))
            (do
            (var _list (JR/invoke (JR/invoke (this :f_inputMapping) :jm_getInputMapping) :jm_getMappedInput (this :f_selectedGameKey)))
            (var _isInputAlreadyMappedToSelectedAction (JR/invoke _list :jm_contains _input))
            (if _isInputAlreadyMappedToSelectedAction
                (do
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Already Mapped Input: ") :jm_append (JR/toString (this :f_stringUtil))) :jm_toString) this "gameActionCrud")
                (set (this :f_selectedInput) _input)
                (JR/invoke (this :f_helpPaintable) :jm_update (this :f_selectedGameKey) (this :f_selectedInput))
                (JR/invoke (this :f_repaintBehavior) :jm_onChangeRepaint this))
                (do
                (JR/invoke this :jm_addNewMapping _gameKey _input))))
            (if (JR/invoke (this :f_inputMapping) :jm_isDelete _input)
            (do
            (JR/invoke this :jm_deleteCurrentMapping))
            (do
            (JR/invoke this :jm_setSelectedAction _gameKey))))))
    
(set jm_addNewMapping (fn jm_addNewMapping [this _gameKey _input]
        (var _METHOD_NAME "addNewMapping")
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this _METHOD_NAME)
        (var _isInputAlreadyMapped (JR/invoke (JR/invoke (this :f_inputMapping) :jm_getInputMapping) :jm_isMapped _input))
        (if (and (not _isInputAlreadyMapped) (not (JR/invoke (this :f_inputMapping) :jm_isSystemInput _input)))
            (do
            (var _stringBuffer (StringMaker/jnew_0))
            (JR/invoke _stringBuffer :jm_append "Add Key Mapping : GameKey: ")
            (JR/invoke _stringBuffer :jm_append (JR/toString (this :f_stringUtil)))
            (JR/invoke _stringBuffer :jm_append " Input: ")
            (JR/invoke _stringBuffer :jm_append (JR/toString (this :f_stringUtil)))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this _METHOD_NAME)
            (JR/invoke (JR/invoke (this :f_inputMapping) :jm_getInputMapping) :jm_add (this :f_selectedGameKey) _input)
            (set (this :f_selectedInput) _input)
            (JR/invoke this :jm_update))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF "Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to" this _METHOD_NAME)
            (JR/invoke this :jm_setSelectedAction _gameKey)))))
    
(set jm_deleteCurrentMapping (fn jm_deleteCurrentMapping [this]
        (var _METHOD_NAME "deleteCurrentMapping")
        (var _list (JR/invoke (JR/invoke (this :f_inputMapping) :jm_getInputMapping) :jm_getMappedInput (this :f_selectedGameKey)))
        (if (> (JR/invoke _list :jm_size) 1)
            (do
            (var _stringBuffer (StringMaker/jnew_0))
            (JR/invoke _stringBuffer :jm_append "Start GameKey: ")
            (JR/invoke _stringBuffer :jm_append "Remove Key Mapping: GameKey: ")
            (JR/invoke _stringBuffer :jm_append (JR/toString (this :f_stringUtil)))
            (JR/invoke _stringBuffer :jm_append " Input: ")
            (JR/invoke _stringBuffer :jm_append (JR/toString (this :f_stringUtil)))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this _METHOD_NAME)
            (JR/invoke (JR/invoke (this :f_inputMapping) :jm_getInputMapping) :jm_remove (this :f_selectedGameKey) (this :f_selectedInput))
            (set (this :f_selectedInput) (this :f_NONE))
            (JR/invoke this :jm_update))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF "Can't Remove Last Key Mapping" this _METHOD_NAME)))))
    
(set jm_setDefault (fn jm_setDefault [this]
        (JR/invoke (this :f_inputMapping) :jm_setDefault (this :f_abeClientInformation))
        (JR/invoke (this :f_helpPaintable) :jm_update (this :f_NONE) (this :f_NONE))
        (JR/invoke (this :f_repaintBehavior) :jm_onChangeRepaint this)))
    
(set jm_update (fn jm_update [this]
        (JR/invoke (this :f_inputMapping) :jm_update (this :f_abeClientInformation))
        (JR/invoke (this :f_helpPaintable) :jm_update (this :f_selectedGameKey) (this :f_selectedInput))
        (JR/invoke (this :f_repaintBehavior) :jm_onChangeRepaint this)))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_colorFillPaintable) :jm_paint _graphics)
        (JR/invoke (this :f_helpPaintable) :jm_paint _graphics)
        (JR/invoke (this :f_paintable) :jm_paint _graphics)
        (JR/invokeFrom GameCommandCanvas/jproto this :jm_paint _graphics)))

(set jproto (table/setproto @{:java-type "GameInputMappingCanvas" :java-interfaces ["InputMappingInterface" ] :jm_close jm_close :jm_close_0 jm_close :jm_initCommands jm_initCommands :types_jm_initCommands_1 ["Any" "CommandListener" ]  :jm_initCommands_1 jm_initCommands :jm_keyPressed jm_keyPressed :jm_keyPressed_1 jm_keyPressed :jm_keyReleased jm_keyReleased :jm_keyReleased_1 jm_keyReleased :jm_keyRepeated jm_keyRepeated :jm_keyRepeated_1 jm_keyRepeated :jm_keyPressedByDevice jm_keyPressedByDevice :jm_keyPressedByDevice_2 jm_keyPressedByDevice :jm_addGameKey jm_addGameKey :jm_addGameKey_2 jm_addGameKey :jm_processInputMapping jm_processInputMapping :types_jm_processInputMapping_2 ["Any" "GameKey" "Input" ]  :jm_processInputMapping_2 jm_processInputMapping :jm_setSelectedAction jm_setSelectedAction :types_jm_setSelectedAction_1 ["Any" "GameKey" ]  :jm_setSelectedAction_1 jm_setSelectedAction :jm_gameActionCrud jm_gameActionCrud :types_jm_gameActionCrud_2 ["Any" "GameKey" "Input" ]  :jm_gameActionCrud_2 jm_gameActionCrud :jm_addNewMapping jm_addNewMapping :types_jm_addNewMapping_2 ["Any" "GameKey" "Input" ]  :jm_addNewMapping_2 jm_addNewMapping :jm_deleteCurrentMapping jm_deleteCurrentMapping :jm_deleteCurrentMapping_0 jm_deleteCurrentMapping :jm_setDefault jm_setDefault :jm_setDefault_0 jm_setDefault :jm_update jm_update :jm_update_0 jm_update :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint} GameCommandCanvas/jproto))


