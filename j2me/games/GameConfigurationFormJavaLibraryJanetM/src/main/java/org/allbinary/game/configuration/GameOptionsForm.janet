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
(defn- Choice/jstatic_MULTIPLE [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Choice" "jstatic_MULTIPLE" args))
(defn- TextField/jnew_4 [& args] (JR/call jfile "../../../../javax/microedition/lcdui/TextField" "jnew_4" args))
(defn- TextField/jstatic_ANY [& args] (JR/call jfile "../../../../javax/microedition/lcdui/TextField" "jstatic_ANY" args))
(defn- MIDPUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/MIDPUtil" "jm_getInstance" args))
(defn- GameCommandsFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/commands/GameCommandsFactory" "jm_getInstance" args))
(defn- GameFeatureChoiceGroups/jm_getMultipleInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GameFeatureChoiceGroups" "jm_getMultipleInstance" args))
(defn- GameFeatureChoiceGroups/jm_getExclusiveInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GameFeatureChoiceGroups" "jm_getExclusiveInstance" args))
(defn- GameFeatureFormUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GameFeatureFormUtil" "jm_getInstance" args))
(defn- GameFeatureItemCommandListener/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GameFeatureItemCommandListener" "jnew_1" args))
(defn- GameFeatureItemStateListener/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GameFeatureItemStateListener" "jnew_1" args))
(defn- SensorFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/SensorFeatureFactory" "jm_getInstance" args))
(defn- GameConfigurationPersistanceSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/persistance/GameConfigurationPersistanceSingleton" "jm_getInstance" args))
(defn- MyCommandsFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory" "jm_getInstance" args))
(import ../../../../org/allbinary/graphics/displayable/screen/CommandForm :as CommandForm)
(defn- OrientationData/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/input/gyro/OrientationData" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- HashtableUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/util/HashtableUtil" "jm_getInstance" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(defn- GameConfigurationTextInput/jm_getHashtable [& args] (JR/call jfile "./GameConfigurationTextInput" "jm_getHashtable" args))
(defn- GameConfigurationTextInput/jm_update [& args] (JR/call jfile "./GameConfigurationTextInput" "jm_update" args))
(defn- GameConfigurationSingleton/jm_getInstance [& args] (JR/call jfile "./GameConfigurationSingleton" "jm_getInstance" args))
(defn- GameConfigurationGauge/jnew_1 [& args] (JR/call jfile "./GameConfigurationGauge" "jnew_1" args))
(defn- GameConfigurationUtil/jm_getInstance [& args] (JR/call jfile "./GameConfigurationUtil" "jm_getInstance" args))
(defn- GameConfigurationCentral/jm_getInstance [& args] (JR/call jfile "./GameConfigurationCentral" "jm_getInstance" args))

# Java class GameOptionsForm
(var jproto nil)
(var jnew_4 nil)
(var jm_closeClientInformation nil)
(var jm_addTextFieldsIfSimulated nil)
(var jm_addTextFields nil)
(var jm_addConfiguration nil)
(var jm_initCommands nil)
(var jm_save nil)

    
(set jnew_4 (fn jnew_4 [_commandListener _title _backgrounBasicColor _foregroundBasicColor]
    (var this (JR/constructorTable @{:jclass "GameOptionsForm" :jname "org.allbinary.game.configuration.GameOptionsForm" :f_meUtil nil} jproto))
        (JR/initReceiver this CommandForm/jproto CommandForm/jnew_4 _commandListener _title _backgrounBasicColor _foregroundBasicColor)
    (put this :f_meUtil (MIDPUtil/jm_getInstance))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (JR/invoke this :jm_addConfiguration)
        (var _gameFeatureFormUtil (GameFeatureFormUtil/jm_getInstance))
        (JR/invoke _gameFeatureFormUtil :jm_addChoiceGroup this (JR/invoke (GameFeatureChoiceGroups/jm_getExclusiveInstance) :jm_get) (Choice/jstatic_EXCLUSIVE))
        (JR/invoke _gameFeatureFormUtil :jm_addChoiceGroup this (JR/invoke (GameFeatureChoiceGroups/jm_getMultipleInstance) :jm_get) (Choice/jstatic_MULTIPLE))
        (JR/invoke this :jm_initCommands _commandListener)
        (JR/invoke this :jm_setItemStateListener (GameFeatureItemStateListener/jnew_1 this))
        (JR/invoke this :jm_addTextFieldsIfSimulated)
    this))
    
(set jm_closeClientInformation (fn jm_closeClientInformation [this _abeClientInformation]
        (JR/invokeFrom CommandForm/jproto this :jm_close)
        (JR/invoke this :jm_save _abeClientInformation)))
    
(set jm_addTextFieldsIfSimulated (fn jm_addTextFieldsIfSimulated [this]
        (var _key ((OrientationData/jm_getInstance) :f_ORIENTATION_SENSOR_INPUT))
        (var _hashtable (JR/invoke (GameFeatureChoiceGroups/jm_getExclusiveInstance) :jm_get))
        (if (not (nil? _hashtable))
            (do
            (var _listCanBeNull (JR/invoke _hashtable :jm_get _key))
            (if (not (nil? _listCanBeNull))
                (do
                (var _list _listCanBeNull)
                (if (JR/invoke _list :jm_contains ((SensorFeatureFactory/jm_getInstance) :f_SIMULATED_ORIENTATION_SENSORS))
                    (do
                    (JR/invoke this :jm_addTextFields)))))))))
    
(set jm_addTextFields (fn jm_addTextFields [this]
        (var _hashtable (GameConfigurationTextInput/jm_getHashtable))
        (var _size (JR/invoke _hashtable :jm_size))
        (var _objectArray (JR/invoke (HashtableUtil/jm_getInstance) :jm_getKeysAsArray _hashtable))
        (var _gameConfigurationTextInput nil)
        (var _textField nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _gameConfigurationTextInput (JR/invoke _hashtable :jm_get (_objectArray _index)))
            (set _textField (TextField/jnew_4 (JR/invoke _gameConfigurationTextInput :jm_getLabel) (JR/invoke _gameConfigurationTextInput :jm_getText) 30 (TextField/jstatic_ANY)))
            (JR/invoke (this :f_meUtil) :jm_appendItem this _textField))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_addConfiguration (fn jm_addConfiguration [this]
        (var _METHOD_NAME "addConfiguration")
        (var _NAME "Name: ")
        (var _list (JR/invoke (GameConfigurationSingleton/jm_getInstance) :jm_getOptionsBasicArrayList))
        (var _GAUGE_CHANGE ((MyCommandsFactory/jm_getInstance) :f_GAUGE_CHANGE))
        (var _stringMaker (StringMaker/jnew_0))
        (var _size (JR/invoke _list :jm_size))
        (var _gameConfiguration nil)
        (var _gauge nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _gameConfiguration ((_list :f_objectArray) _index))
            (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append _NAME) :jm_append (JR/invoke _gameConfiguration :jm_toString)) :jm_toString) this _METHOD_NAME)
            (set _gauge (GameConfigurationGauge/jnew_1 _gameConfiguration))
            (JR/invoke _gauge :jm_setDefaultCommand _GAUGE_CHANGE)
            (JR/invoke _gauge :jm_setItemCommandListener (GameFeatureItemCommandListener/jnew_1 this))
            (JR/invoke (this :f_meUtil) :jm_appendItem this _gauge))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_initCommands (fn jm_initCommands [this _cmdListener]
        (var _gameCommandsFactory (GameCommandsFactory/jm_getInstance))
        (JR/invoke this :jm_removeAllCommands)
        (JR/invoke this :jm_addCommand (_gameCommandsFactory :f_CLOSE_OPTIONS))
        (JR/invoke this :jm_addCommand (_gameCommandsFactory :f_DEFAULT_OPTIONS))
        (JR/invoke this :jm_setCommandListener _cmdListener)))
    
(set jm_save (fn jm_save [this _abeClientInformation]
        (var _size (JR/invoke this :jm_size))
        (var _item nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _item (JR/invoke this :jm_get _index))
            (if (JR/instanceOf _item "GameConfigurationGauge")
                (do
                (JR/invoke (GameConfigurationUtil/jm_getInstance) :jm_update _item))
                (if (JR/instanceOf _item "TextField")
                (do
                (GameConfigurationTextInput/jm_update _item)))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke (GameConfigurationUtil/jm_getInstance) :jm_updateCompetitionValue)
        (var _hashtable (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable))
        (var _SCALE ((GameConfigurationCentral/jm_getInstance) :f_SCALE))
        (JR/invoke _hashtable :jm_put (JR/invoke _SCALE :jm_getName) (JR/str (JR/invoke (JR/invoke _SCALE :jm_getValue) :jm_intValue)))
        (var _keyValuePersistance (GameConfigurationPersistanceSingleton/jm_getInstance))
        (JR/invoke _keyValuePersistance :jm_clear)
        (JR/invoke _keyValuePersistance :jm_loadAll _abeClientInformation)
        (var _list (JR/invoke _keyValuePersistance :jm_getIds))
        (JR/invoke _keyValuePersistance :jm_save _abeClientInformation _hashtable)
        (var _size2 (JR/invoke _list :jm_size))
        (var _integer nil)
        (do
            (var _index 0)
            (while (< _index _size2)
                (do
            (set _integer ((_list :f_objectArray) _index))
            (JR/invoke _keyValuePersistance :jm_delete _abeClientInformation (JR/invoke _integer :jm_intValue)))
                (do (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GameOptionsForm" :java-interfaces [] :jm_closeClientInformation jm_closeClientInformation :types_jm_closeClientInformation_1 ["Any" "AbeClientInformationInterface" ]  :jm_closeClientInformation_1 jm_closeClientInformation :jm_addTextFieldsIfSimulated jm_addTextFieldsIfSimulated :jm_addTextFieldsIfSimulated_0 jm_addTextFieldsIfSimulated :jm_addTextFields jm_addTextFields :jm_addTextFields_0 jm_addTextFields :jm_addConfiguration jm_addConfiguration :jm_addConfiguration_0 jm_addConfiguration :jm_initCommands jm_initCommands :types_jm_initCommands_1 ["Any" "CommandListener" ]  :jm_initCommands_1 jm_initCommands :jm_save jm_save :types_jm_save_1 ["Any" "AbeClientInformationInterface" ]  :jm_save_1 jm_save} CommandForm/jproto))


