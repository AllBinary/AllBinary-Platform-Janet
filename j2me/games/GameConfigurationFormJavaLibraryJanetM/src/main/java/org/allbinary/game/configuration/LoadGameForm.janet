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
(defn- Item/jstatic_PLAIN [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Item" "jstatic_PLAIN" args))
(defn- NullImage/jstatic_NULL_IMAGE_ARRAY [& args] (JR/call jfile "../../../../javax/microedition/lcdui/NullImage" "jstatic_NULL_IMAGE_ARRAY" args))
(defn- NullImage/jstatic_NULL_IMAGE [& args] (JR/call jfile "../../../../javax/microedition/lcdui/NullImage" "jstatic_NULL_IMAGE" args))
(defn- StringItem/jnew_3 [& args] (JR/call jfile "../../../../javax/microedition/lcdui/StringItem" "jnew_3" args))
(defn- MIDPUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/MIDPUtil" "jm_getInstance" args))
(defn- GameCommandsFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/commands/GameCommandsFactory" "jm_getInstance" args))
(defn- GamePersistanceSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/persistance/GamePersistanceSingleton" "jm_getInstance" args))
(import ../../../../org/allbinary/graphics/displayable/screen/CommandForm :as CommandForm)
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)

# Java class LoadGameForm
(var jproto nil)
(var jnew_4 nil)
(var jm_initCommands nil)
(var jm_update nil)
(var jm_add nil)
(var jm_getChoiceGroup nil)
(var jm_getSelectedId nil)
(var jm_getSelectedText nil)

    
(set jnew_4 (fn jnew_4 [_commandListener _title _backgrounBasicColor _foregroundBasicColor]
    (var this (JR/constructorTable @{:jclass "LoadGameForm" :jname "org.allbinary.game.configuration.LoadGameForm" :f_meUtil nil :f_areChoices false} jproto))
        (JR/initReceiver this CommandForm/jproto CommandForm/jnew_4 _commandListener _title _backgrounBasicColor _foregroundBasicColor)
    (put this :f_meUtil (MIDPUtil/jm_getInstance))
    
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (JR/invoke this :jm_update)
        (JR/invoke this :jm_initCommands _commandListener)
    this))
    
(set jm_initCommands (fn jm_initCommands [this _cmdListener]
        (var _gameCommandsFactory (GameCommandsFactory/jm_getInstance))
        (JR/invoke this :jm_removeAllCommands)
        (JR/invoke this :jm_addCommand (_gameCommandsFactory :f_LOAD_FILE))
        (JR/invoke this :jm_addCommand (_gameCommandsFactory :f_DELETE_FILE))
        (JR/invoke this :jm_addCommand (_gameCommandsFactory :f_CLOSE_AND_SHOW_GAME_CANVAS))
        (JR/invoke this :jm_setCommandListener _cmdListener)))
    
(set jm_update (fn jm_update [this]
        (var _list (JR/invoke (GamePersistanceSingleton/jm_getInstance) :jm_getIds))
        (JR/invoke this :jm_deleteAll)
        (if (> (JR/invoke _list :jm_size) 0)
            (do
            (JR/invoke this :jm_add _list "Select A Saved Game" (Choice/jstatic_EXCLUSIVE))
            (set (this :f_areChoices) true))
            (do
            (JR/invoke (this :f_meUtil) :jm_appendItem this (StringItem/jnew_3 "No Saved Games" ((StringUtil/jm_getInstance) :f_EMPTY_STRING) (Item/jstatic_PLAIN)))
            (set (this :f_areChoices) false)))
        (JR/invokeFrom CommandForm/jproto this :jm_update)))
    
(set jm_add (fn jm_add [this _list _name _option]
        (var _choiceGroup (JR/invoke this :jm_getChoiceGroup _list _name _option))
        (if (> (JR/invoke _list :jm_size) 0)
            (do
            (JR/invoke _choiceGroup :jm_setSelectedIndex 0 true)))
        (JR/invoke (this :f_meUtil) :jm_appendItem this _choiceGroup)))
    
(set jm_getChoiceGroup (fn jm_getChoiceGroup [this _list _name _option]
        (var _METHOD_NAME "getChoiceGroup")
        (var _ADDING_CHOICE "Adding Choice: ")
        (var _choiceGroup (ChoiceGroup/jnew_4 _name _option (JR/invoke (StringUtil/jm_getInstance) :jm_getArrayInstance) (NullImage/jstatic_NULL_IMAGE_ARRAY)))
        (var _size (JR/invoke _list :jm_size))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (var _anyType ((_list :f_objectArray) _index))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append _ADDING_CHOICE) :jm_append (JR/toString _anyType)) :jm_toString) this _METHOD_NAME)
            (JR/invoke _choiceGroup :jm_append (JR/toString _anyType) (NullImage/jstatic_NULL_IMAGE)))
                (do (set _index (JR/i32 (+ _index 1))))))
        _choiceGroup))
    
(set jm_getSelectedId (fn jm_getSelectedId [this]
        (if (this :f_areChoices)
            (do
            (var _choiceGroup (JR/invoke this :jm_get 0))
            (break (JR/invoke _choiceGroup :jm_getSelectedIndex)))
            (do
            (break (JR/i32 (- 1)))))))
    
(set jm_getSelectedText (fn jm_getSelectedText [this]
        (if (this :f_areChoices)
            (do
            (var _choiceGroup (JR/invoke this :jm_get 0))
            (var _value (JR/invoke (JR/invoke _choiceGroup :jm_getString (JR/invoke _choiceGroup :jm_getSelectedIndex)) :jm_intValue))
            (break _value))
            (do
            (break (JR/i32 (- 1)))))))

(set jproto (table/setproto @{:java-type "LoadGameForm" :java-interfaces [] :jm_initCommands jm_initCommands :types_jm_initCommands_1 ["Any" "CommandListener" ]  :jm_initCommands_1 jm_initCommands :jm_update jm_update :jm_update_0 jm_update :jm_add jm_add :types_jm_add_3 ["Any" "BasicArrayList" "String" "INT" ]  :jm_add_3 jm_add :jm_getChoiceGroup jm_getChoiceGroup :types_jm_getChoiceGroup_3 ["Any" "BasicArrayList" "String" "INT" ]  :jm_getChoiceGroup_3 jm_getChoiceGroup :jm_getSelectedId jm_getSelectedId :jm_getSelectedId_0 jm_getSelectedId :jm_getSelectedText jm_getSelectedText :jm_getSelectedText_0 jm_getSelectedText} CommandForm/jproto))


