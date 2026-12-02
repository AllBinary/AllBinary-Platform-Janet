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
(defn- GameFeatureEvent/jnew_2 [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/event/GameFeatureEvent" "jnew_2" args))
(defn- GameFeatureEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/event/GameFeatureEventHandler" "jm_getInstance" args))
(defn- BooleanFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/java/bool/BooleanFactory" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Boolean :as Boolean)
(defn- GameConfigurationSingleton/jm_getInstance [& args] (JR/call jfile "./GameConfigurationSingleton" "jm_getInstance" args))

# Java class GameConfiguration
(var jproto nil)
(var jcell_MIN_VALUE :jnone)
(var jstatic_MIN_VALUE nil)
(var jsetstatic_MIN_VALUE nil)
(var jnew_4 nil)
(var jm_setValue nil)
(var jm_getValue nil)
(var jm_setMaxValue nil)
(var jm_getMaxValue nil)
(var jm_setMinValue nil)
(var jm_getMinValue nil)
(var jm_setName nil)
(var jm_getName nil)
(var jm_setDefaultValue nil)
(var jm_getDefaultValue nil)
(var jm_setDefault nil)
(var jm_toString nil)
(var jm_setModifiable nil)
(var jm_isModifiable nil)

(set jstatic_MIN_VALUE (fn jstatic_MIN_VALUE []
  (when (= jcell_MIN_VALUE :jnone) (set jcell_MIN_VALUE (Integer/jstatic_MIN_VALUE)))
  jcell_MIN_VALUE))
(set jsetstatic_MIN_VALUE (fn jsetstatic_MIN_VALUE [value] (set jcell_MIN_VALUE value)))

    
(set jnew_4 (fn jnew_4 [_name _defaultValue _minValue _maxValue]
    (var this (JR/constructorTable @{:jclass "GameConfiguration" :jname "org.allbinary.game.configuration.GameConfiguration" :f_name nil :f_defaultValue nil :f_value nil :f_minValue nil :f_maxValue nil :f_modifiable nil} jproto))
    (put this :f_name ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_defaultValue (JR/invoke (SmallIntegerSingletonFactory/jm_getInstance) :jm_getAt 0))
    (put this :f_value (jstatic_MIN_VALUE))
    (put this :f_minValue (this :f_defaultValue))
    (put this :f_maxValue (this :f_defaultValue))
    (put this :f_modifiable ((BooleanFactory/jm_getInstance) :f_TRUE))
        (JR/invoke this :jm_setName _name)
        (JR/invoke this :jm_setDefaultValue _defaultValue)
        (set (this :f_value) (JR/invoke this :jm_getDefaultValue))
        (JR/invoke this :jm_setMinValue _minValue)
        (JR/invoke this :jm_setMaxValue _maxValue)
        (JR/invoke (JR/invoke (GameConfigurationSingleton/jm_getInstance) :jm_getHashtable) :jm_put (JR/invoke this :jm_getName) this)
    this))
    
(set jm_setValue (fn jm_setValue [this _value]
        (if (not= (this :f_value) _value)
            (do
            (var _oldValue (this :f_value))
            (set (this :f_value) _value)
            (JR/invoke (GameFeatureEventHandler/jm_getInstance) :jm_fireEvent (GameFeatureEvent/jnew_2 this (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (this :f_name)) :jm_append " value: from: ") :jm_appendint (JR/invoke _oldValue :jm_intValue)) :jm_append " to ") :jm_appendint (JR/invoke (this :f_value) :jm_intValue)) :jm_toString)))))))
    
(set jm_getValue (fn jm_getValue [this]
        (this :f_value)))
    
(set jm_setMaxValue (fn jm_setMaxValue [this _maxValue]
        (set (this :f_maxValue) _maxValue)))
    
(set jm_getMaxValue (fn jm_getMaxValue [this]
        (this :f_maxValue)))
    
(set jm_setMinValue (fn jm_setMinValue [this _minValue]
        (set (this :f_minValue) _minValue)))
    
(set jm_getMinValue (fn jm_getMinValue [this]
        (this :f_minValue)))
    
(set jm_setName (fn jm_setName [this _name]
        (set (this :f_name) _name)))
    
(set jm_getName (fn jm_getName [this]
        (this :f_name)))
    
(set jm_setDefaultValue (fn jm_setDefaultValue [this _defaultValue]
        (set (this :f_defaultValue) _defaultValue)))
    
(set jm_getDefaultValue (fn jm_getDefaultValue [this]
        (this :f_defaultValue)))
    
(set jm_setDefault (fn jm_setDefault [this]
        (JR/invoke this :jm_setValue (JR/invoke this :jm_getDefaultValue))))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append "Name: ")
        (JR/invoke _stringBuffer :jm_append (this :f_name))
        (JR/invoke _stringBuffer :jm_append " Min: ")
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke this :jm_getMinValue) :jm_intValue))
        (JR/invoke _stringBuffer :jm_append " Max: ")
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke this :jm_getMaxValue) :jm_intValue))
        (JR/invoke _stringBuffer :jm_append " Value: ")
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke this :jm_getValue) :jm_intValue))
        (JR/invoke _stringBuffer :jm_append " Default: ")
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke this :jm_getDefaultValue) :jm_intValue))
        (JR/invoke _stringBuffer :jm_append " Modifiable: ")
        (JR/invoke _stringBuffer :jm_appendboolean (JR/invoke (JR/invoke this :jm_isModifiable) :jm_booleanValue))
        (JR/invoke _stringBuffer :jm_toString)))
    
(set jm_setModifiable (fn jm_setModifiable [this _modifiable]
        (set (this :f_modifiable) _modifiable)))
    
(set jm_isModifiable (fn jm_isModifiable [this]
        (this :f_modifiable)))

(set jproto @{:java-type "GameConfiguration" :java-interfaces [] :jm_setValue jm_setValue :types_jm_setValue_1 ["Any" "Integer" ]  :jm_setValue_1 jm_setValue :jm_getValue jm_getValue :jm_getValue_0 jm_getValue :jm_setMaxValue jm_setMaxValue :types_jm_setMaxValue_1 ["Any" "Integer" ]  :jm_setMaxValue_1 jm_setMaxValue :jm_getMaxValue jm_getMaxValue :jm_getMaxValue_0 jm_getMaxValue :jm_setMinValue jm_setMinValue :types_jm_setMinValue_1 ["Any" "Integer" ]  :jm_setMinValue_1 jm_setMinValue :jm_getMinValue jm_getMinValue :jm_getMinValue_0 jm_getMinValue :jm_setName jm_setName :types_jm_setName_1 ["Any" "String" ]  :jm_setName_1 jm_setName :jm_getName jm_getName :jm_getName_0 jm_getName :jm_setDefaultValue jm_setDefaultValue :types_jm_setDefaultValue_1 ["Any" "Integer" ]  :jm_setDefaultValue_1 jm_setDefaultValue :jm_getDefaultValue jm_getDefaultValue :jm_getDefaultValue_0 jm_getDefaultValue :jm_setDefault jm_setDefault :jm_setDefault_0 jm_setDefault :jm_toString jm_toString :jm_toString_0 jm_toString :jm_setModifiable jm_setModifiable :types_jm_setModifiable_1 ["Any" "Boolean" ]  :jm_setModifiable_1 jm_setModifiable :jm_isModifiable jm_isModifiable :jm_isModifiable_0 jm_isModifiable})


