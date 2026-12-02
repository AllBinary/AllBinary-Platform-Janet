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
# package org.allbinary.game.configuration

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Choice/jstatic_EXCLUSIVE [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Choice" "jstatic_EXCLUSIVE" args))
(defn- ChoiceGroup/jnew_4 [& args] (JR/call jfile "../../../../javax/microedition/lcdui/ChoiceGroup" "jnew_4" args))
(defn- NullImage/jstatic_NULL_IMAGE_ARRAY [& args] (JR/call jfile "../../../../javax/microedition/lcdui/NullImage" "jstatic_NULL_IMAGE_ARRAY" args))
(defn- NullImage/jstatic_NULL_IMAGE [& args] (JR/call jfile "../../../../javax/microedition/lcdui/NullImage" "jstatic_NULL_IMAGE" args))
(defn- MIDPUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/MIDPUtil" "jm_getInstance" args))
(defn- GameCommandsFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/commands/GameCommandsFactory" "jm_getInstance" args))
(defn- GameDifficultyFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/persistance/GameDifficultyFactory" "jm_getInstance" args))
(import ../../../../org/allbinary/graphics/displayable/screen/CommandForm :as CommandForm)
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)

# Java class GameDifficultyOptions
(var jproto nil)
(var jnew_5 nil)
(var jm_open nil)
(var jm_close nil)
(var jm_save nil)
(var jm_initCommands nil)
(var jm_update nil)
(var jm_add nil)
(var jm_getChoiceGroup nil)
(var jm_setSelectedId nil)
(var jm_getSelectedId nil)
(var jm_getSelectedText nil)

    
(set jnew_5 (fn jnew_5 [_commandListener _title _list _backgrounBasicColor _foregroundBasicColor]
    (var this (JR/constructorTable @{:jclass "GameDifficultyOptions" :jname "org.allbinary.game.configuration.GameDifficultyOptions" :f_meUtil nil :f_list nil} jproto))
        (JR/initReceiver this CommandForm/jproto CommandForm/jnew_4 _commandListener _title _backgrounBasicColor _foregroundBasicColor)
    (put this :f_meUtil (MIDPUtil/jm_getInstance))
    
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (set (this :f_list) _list)
        (JR/invoke this :jm_update)
        (JR/invoke this :jm_initCommands _commandListener)
        (var _gameDifficultyFactory (GameDifficultyFactory/jm_getInstance))
        (JR/invoke this :jm_setSelectedId (JR/invoke _gameDifficultyFactory :jm_getLevel))
    this))
    
(set jm_open (fn jm_open [this]
        (JR/invokeFrom CommandForm/jproto this :jm_open)))
    
(set jm_close (fn jm_close [this]
        (JR/invokeFrom CommandForm/jproto this :jm_close)
        (JR/invoke this :jm_save)))
    
(set jm_save (fn jm_save [this]
        (var _gameDifficultyFactory (GameDifficultyFactory/jm_getInstance))
        (JR/invoke _gameDifficultyFactory :jm_setLevel (JR/invoke this :jm_getSelectedId))))
    
(set jm_initCommands (fn jm_initCommands [this _cmdListener]
        (var _gameCommandsFactory (GameCommandsFactory/jm_getInstance))
        (JR/invoke this :jm_removeAllCommands)
        (JR/invoke this :jm_addCommand (_gameCommandsFactory :f_CLOSE_AND_SHOW_GAME_CANVAS))
        (JR/invoke this :jm_setCommandListener _cmdListener)))
    
(set jm_update (fn jm_update [this]
        (JR/invoke this :jm_deleteAll)
        (JR/invoke this :jm_add (this :f_list) "Difficulty" (Choice/jstatic_EXCLUSIVE))
        (JR/invokeFrom CommandForm/jproto this :jm_update)))
    
(set jm_add (fn jm_add [this _list _name _option]
        (var _choiceGroup (JR/invoke this :jm_getChoiceGroup _list _name _option))
        (if (> (JR/invoke _list :jm_size) 0)
            (do
            (JR/invoke _choiceGroup :jm_setSelectedIndex 0 true)))
        (JR/invoke (this :f_meUtil) :jm_appendItem this _choiceGroup)))
    
(set jm_getChoiceGroup (fn jm_getChoiceGroup [this _list _name _option]
        (var _METHOD_NAME "addChoiceGroup")
        (var _NAME "Adding Choice: ")
        (var _choiceGroup (ChoiceGroup/jnew_4 _name _option (JR/invoke (StringUtil/jm_getInstance) :jm_getArrayInstance) (NullImage/jstatic_NULL_IMAGE_ARRAY)))
        (var _size (JR/invoke _list :jm_size))
        (var _anyType nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _anyType ((_list :f_objectArray) _index))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append _NAME) :jm_append (JR/toString _anyType)) :jm_toString) this _METHOD_NAME)
            (JR/invoke _choiceGroup :jm_append (JR/toString _anyType) (NullImage/jstatic_NULL_IMAGE)))
                (do (set _index (JR/i32 (+ _index 1))))))
        _choiceGroup))
    
(set jm_setSelectedId (fn jm_setSelectedId [this _id]
        (var _choiceGroup (JR/invoke this :jm_get 0))
        (JR/invoke _choiceGroup :jm_setSelectedIndex _id true)))
    
(set jm_getSelectedId (fn jm_getSelectedId [this]
        (var _choiceGroup (JR/invoke this :jm_get 0))
        (JR/invoke _choiceGroup :jm_getSelectedIndex)))
    
(set jm_getSelectedText (fn jm_getSelectedText [this]
        (var _choiceGroup (JR/invoke this :jm_get 0))
        (var _value (JR/invoke (JR/invoke _choiceGroup :jm_getString (JR/invoke _choiceGroup :jm_getSelectedIndex)) :jm_intValue))
        _value))

(set jproto (table/setproto @{:java-type "GameDifficultyOptions" :java-interfaces [] :jm_open jm_open :jm_open_0 jm_open :jm_close jm_close :jm_close_0 jm_close :jm_save jm_save :jm_save_0 jm_save :jm_initCommands jm_initCommands :types_jm_initCommands_1 ["Any" "CommandListener" ]  :jm_initCommands_1 jm_initCommands :jm_update jm_update :jm_update_0 jm_update :jm_add jm_add :types_jm_add_3 ["Any" "BasicArrayList" "String" "INT" ]  :jm_add_3 jm_add :jm_getChoiceGroup jm_getChoiceGroup :types_jm_getChoiceGroup_3 ["Any" "BasicArrayList" "String" "INT" ]  :jm_getChoiceGroup_3 jm_getChoiceGroup :jm_setSelectedId jm_setSelectedId :jm_setSelectedId_1 jm_setSelectedId :jm_getSelectedId jm_getSelectedId :jm_getSelectedId_0 jm_getSelectedId :jm_getSelectedText jm_getSelectedText :jm_getSelectedText_0 jm_getSelectedText} CommandForm/jproto))


