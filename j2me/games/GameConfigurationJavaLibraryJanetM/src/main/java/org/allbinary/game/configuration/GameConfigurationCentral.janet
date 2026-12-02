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
(defn- GameConfigurationPersistanceSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/persistance/GameConfigurationPersistanceSingleton" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(defn- GameConfiguration/jnew_4 [& args] (JR/call jfile "./GameConfiguration" "jnew_4" args))

# Java class GameConfigurationCentral
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_load nil)
(var jm_setGameControlFidelity nil)
(var jm_getGameControlFidelity nil)
(var jm_toString nil)

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_SINGLETON) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_SINGLETON (jnew_0))))
        (jstatic_SINGLETON)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GameConfigurationCentral" :jname "org.allbinary.game.configuration.GameConfigurationCentral" :f_logUtil nil :f_SCALE nil :f_ORIENTATION nil :f_SENSOR_UPDATE_RATE nil :f_VIBRATION nil :f_CHALLENGE_LEVEL nil :f_COLLIDE_DAMAGE nil :f_DURABILITY_CHALLENGE_LEVEL nil :f_SPEED_CHALLENGE_LEVEL nil :f_ATTACK_CHALLENGE_LEVEL nil :f_CONTROL_LEVEL nil :f_PLAYER_INPUT_WAIT nil :f_SPEED nil :f_SOUND_VOLUME nil :f_MAX_GAME_OBJECTS nil :f_MAX_LAYERS nil :f_gameControlFidelity 0} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (put this :f_gameControlFidelity 36)
        (var _smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
        (set (this :f_SCALE) (GameConfiguration/jnew_4 "Scale" (JR/invoke _smallIntegerSingletonFactory :jm_getAt 2) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 2) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 3)))
        (set (this :f_ORIENTATION) (GameConfiguration/jnew_4 "Orientation" (JR/invoke _smallIntegerSingletonFactory :jm_getAt 0) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 0) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 8)))
        (set (this :f_SENSOR_UPDATE_RATE) (GameConfiguration/jnew_4 "Sensor Update Rate" (JR/invoke _smallIntegerSingletonFactory :jm_getAt 0) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 0) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 3)))
        (set (this :f_VIBRATION) (GameConfiguration/jnew_4 "Vibration" (JR/invoke _smallIntegerSingletonFactory :jm_getAt 0) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 0) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 3)))
        (set (this :f_CHALLENGE_LEVEL) (GameConfiguration/jnew_4 "Global Challenge Level" (JR/invoke _smallIntegerSingletonFactory :jm_getAt 3) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 1) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 10)))
        (set (this :f_COLLIDE_DAMAGE) (GameConfiguration/jnew_4 "Collide Damage Challenge Level" (JR/invoke _smallIntegerSingletonFactory :jm_getAt 3) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 1) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 10)))
        (set (this :f_DURABILITY_CHALLENGE_LEVEL) (GameConfiguration/jnew_4 "Enemy Durability Challenge Level" (JR/invoke _smallIntegerSingletonFactory :jm_getAt 3) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 1) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 10)))
        (set (this :f_SPEED_CHALLENGE_LEVEL) (GameConfiguration/jnew_4 "Enemy Speed Challenge Level" (JR/invoke _smallIntegerSingletonFactory :jm_getAt 3) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 1) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 10)))
        (set (this :f_ATTACK_CHALLENGE_LEVEL) (GameConfiguration/jnew_4 "Enemy Attack Challenge Level" (JR/invoke _smallIntegerSingletonFactory :jm_getAt 3) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 1) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 10)))
        (set (this :f_CONTROL_LEVEL) (GameConfiguration/jnew_4 "Control Fidelity" (JR/invoke _smallIntegerSingletonFactory :jm_getAt 5) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 1) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 10)))
        (set (this :f_PLAYER_INPUT_WAIT) (GameConfiguration/jnew_4 "Input Wait" (JR/invoke _smallIntegerSingletonFactory :jm_getAt 5) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 1) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 10)))
        (set (this :f_SPEED) (GameConfiguration/jnew_4 "Game Speed (Device Specific)" (JR/invoke _smallIntegerSingletonFactory :jm_getAt 5) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 1) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 10)))
        (set (this :f_SOUND_VOLUME) (GameConfiguration/jnew_4 "Sound Volume" (JR/invoke _smallIntegerSingletonFactory :jm_getAt 6) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 0) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 10)))
        (set (this :f_MAX_GAME_OBJECTS) (GameConfiguration/jnew_4 "Max Game Objects" (JR/invoke _smallIntegerSingletonFactory :jm_getAt 20) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 1) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 50)))
        (set (this :f_MAX_LAYERS) (GameConfiguration/jnew_4 "Max Layers" (JR/invoke _smallIntegerSingletonFactory :jm_getAt 20) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 1) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 50)))
    this))
    
(set jm_load (fn jm_load [this _abeClientInformation]
        (var _commonStrings (CommonStrings/jm_getInstance))
        (try
            (do
            (var _smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
            (var _keyValuePersistance (GameConfigurationPersistanceSingleton/jm_getInstance))
            (JR/invoke _keyValuePersistance :jm_clear)
            (JR/invoke _keyValuePersistance :jm_loadAll _abeClientInformation)
            (var _list (JR/invoke _keyValuePersistance :jm_getIds))
            (if (> (JR/invoke _list :jm_size) 0)
                (do
                (var _hashtable (JR/invoke _keyValuePersistance :jm_get 0))
                (var _anyType (JR/invoke (this :f_SCALE) :jm_getName))
                (var _value (JR/invoke _hashtable :jm_get _anyType))
                (JR/invoke (this :f_SCALE) :jm_setValue (JR/invoke _smallIntegerSingletonFactory :jm_getAt (JR/invoke _value :jm_intValue))))
                (do
                (JR/invoke (this :f_logUtil) :jm_putF "No Game Configuration To Load" this (_commonStrings :f_LOAD)))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_LOAD) _e))))))
    
(set jm_setGameControlFidelity (fn jm_setGameControlFidelity [this _gameControlFidelity]
        (set (this :f_gameControlFidelity) _gameControlFidelity)))
    
(set jm_getGameControlFidelity (fn jm_getGameControlFidelity [this]
        (this :f_gameControlFidelity)))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (var _commonStrings (CommonSeps/jm_getInstance))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_COMMA_SEP))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_SCALE) :jm_getName))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_EQUALS))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke (this :f_SCALE) :jm_getValue) :jm_intValue))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_COMMA_SEP))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_ORIENTATION) :jm_getName))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_EQUALS))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke (this :f_ORIENTATION) :jm_getValue) :jm_intValue))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_COMMA_SEP))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_SENSOR_UPDATE_RATE) :jm_getName))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_EQUALS))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke (this :f_SENSOR_UPDATE_RATE) :jm_getValue) :jm_intValue))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_COMMA_SEP))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_VIBRATION) :jm_getName))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_EQUALS))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke (this :f_VIBRATION) :jm_getValue) :jm_intValue))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_COMMA_SEP))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_CHALLENGE_LEVEL) :jm_getName))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_EQUALS))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke (this :f_CHALLENGE_LEVEL) :jm_getValue) :jm_intValue))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_COMMA_SEP))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_COLLIDE_DAMAGE) :jm_getName))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_EQUALS))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke (this :f_COLLIDE_DAMAGE) :jm_getValue) :jm_intValue))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_COMMA_SEP))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_DURABILITY_CHALLENGE_LEVEL) :jm_getName))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_EQUALS))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke (this :f_DURABILITY_CHALLENGE_LEVEL) :jm_getValue) :jm_intValue))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_COMMA_SEP))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_SPEED_CHALLENGE_LEVEL) :jm_getName))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_EQUALS))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke (this :f_SPEED_CHALLENGE_LEVEL) :jm_getValue) :jm_intValue))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_COMMA_SEP))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_ATTACK_CHALLENGE_LEVEL) :jm_getName))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_EQUALS))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke (this :f_ATTACK_CHALLENGE_LEVEL) :jm_getValue) :jm_intValue))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_COMMA_SEP))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_CONTROL_LEVEL) :jm_getName))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_EQUALS))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke (this :f_CONTROL_LEVEL) :jm_getValue) :jm_intValue))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_COMMA_SEP))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_SPEED) :jm_getName))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_EQUALS))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke (this :f_SPEED) :jm_getValue) :jm_intValue))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_COMMA_SEP))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_MAX_GAME_OBJECTS) :jm_getName))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_EQUALS))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke (this :f_MAX_GAME_OBJECTS) :jm_getValue) :jm_intValue))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_COMMA_SEP))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_MAX_LAYERS) :jm_getName))
        (JR/invoke _stringBuffer :jm_append (_commonStrings :f_EQUALS))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke (this :f_MAX_LAYERS) :jm_getValue) :jm_intValue))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto @{:java-type "GameConfigurationCentral" :java-interfaces [] :jm_load jm_load :types_jm_load_1 ["Any" "AbeClientInformationInterface" ]  :jm_load_1 jm_load :jm_setGameControlFidelity jm_setGameControlFidelity :jm_setGameControlFidelity_1 jm_setGameControlFidelity :jm_getGameControlFidelity jm_getGameControlFidelity :jm_getGameControlFidelity_0 jm_getGameControlFidelity :jm_toString jm_toString :jm_toString_0 jm_toString})


