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
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(defn- GameConfigurationSingleton/jm_getInstance [& args] (JR/call jfile "./GameConfigurationSingleton" "jm_getInstance" args))
(defn- GameConfigurationCentral/jm_getInstance [& args] (JR/call jfile "./GameConfigurationCentral" "jm_getInstance" args))

# Java class GameConfigurationUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_change nil)
(var jm_update nil)
(var jm_setDefault nil)
(var jm_updateChallange nil)
(var jm_updateCompetitionValue nil)
(var jm_getCompetitionValue nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GameConfigurationUtil" :jname "org.allbinary.game.configuration.GameConfigurationUtil" :f_logUtil nil :f_commonStrings nil :f_GAUGE_UPDATE nil :f_FROM nil :f_TO nil :f_COMPETITION_VALUE 0} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_GAUGE_UPDATE "Gauge Update: ")
    (put this :f_FROM " from: ")
    (put this :f_TO " to: ")
    (put this :f_COMPETITION_VALUE 1)
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_change (fn jm_change [this _gameOptionsForm _gauge]
        (JR/invoke this :jm_update _gauge)
        (var _gameConfigurationSingleton (GameConfigurationSingleton/jm_getInstance))
        (var _gameConfiguration (JR/invoke _gameConfigurationSingleton :jm_getInstanceByName (JR/invoke _gauge :jm_getLabel)))
        (JR/invoke this :jm_updateChallange _gameOptionsForm _gameConfiguration)))
    
(set jm_update (fn jm_update [this _gauge]
        (var _gameConfigurationSingleton (GameConfigurationSingleton/jm_getInstance))
        (var _gameConfiguration (JR/invoke _gameConfigurationSingleton :jm_getInstanceByName (JR/invoke _gauge :jm_getLabel)))
        (var _smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
        (var _value (JR/invoke _smallIntegerSingletonFactory :jm_getAt (JR/add (JR/invoke _gauge :jm_getValue) (JR/invoke (JR/invoke _gameConfiguration :jm_getMinValue) :jm_intValue) true)))
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append (this :f_GAUGE_UPDATE))
        (JR/invoke _stringBuffer :jm_append (JR/invoke _gameConfiguration :jm_getName))
        (JR/invoke _stringBuffer :jm_append (this :f_FROM))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke _gameConfiguration :jm_getValue) :jm_intValue))
        (JR/invoke _stringBuffer :jm_append (this :f_TO))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke _value :jm_intValue))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this ((this :f_commonStrings) :f_UPDATE))
        (JR/invoke _gameConfiguration :jm_setValue _value)))
    
(set jm_setDefault (fn jm_setDefault [this _gauge]
        (var _gameConfigurationSingleton (GameConfigurationSingleton/jm_getInstance))
        (var _gameConfiguration (JR/invoke _gameConfigurationSingleton :jm_getInstanceByName (JR/invoke _gauge :jm_getLabel)))
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append "Gauge Default: ")
        (JR/invoke _stringBuffer :jm_append (JR/invoke _gameConfiguration :jm_getName))
        (JR/invoke _stringBuffer :jm_append (this :f_TO))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke _gameConfiguration :jm_getDefaultValue) :jm_intValue))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this "setDefault")
        (JR/invoke _gauge :jm_setValue (JR/i32 (- (JR/invoke (JR/invoke _gameConfiguration :jm_getDefaultValue) :jm_intValue) (JR/invoke (JR/invoke _gameConfiguration :jm_getMinValue) :jm_intValue))))
        (JR/invoke _gameConfiguration :jm_setValue (JR/invoke _gameConfiguration :jm_getDefaultValue))))
    
(set jm_updateChallange (fn jm_updateChallange [this _gameOptionsForm _gameConfiguration]
        (var _gameConfigurationSingleton (GameConfigurationSingleton/jm_getInstance))
        (var _gameConfigurationCentral (GameConfigurationCentral/jm_getInstance))
        (if (= _gameConfiguration (_gameConfigurationCentral :f_CHALLENGE_LEVEL))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this "updateChallange")
            (JR/invoke (_gameConfigurationCentral :f_COLLIDE_DAMAGE) :jm_setValue (JR/invoke _gameConfiguration :jm_getValue))
            (JR/invoke (_gameConfigurationCentral :f_ATTACK_CHALLENGE_LEVEL) :jm_setValue (JR/invoke _gameConfiguration :jm_getValue))
            (JR/invoke (_gameConfigurationCentral :f_DURABILITY_CHALLENGE_LEVEL) :jm_setValue (JR/invoke _gameConfiguration :jm_getValue))
            (JR/invoke (_gameConfigurationCentral :f_SPEED_CHALLENGE_LEVEL) :jm_setValue (JR/invoke _gameConfiguration :jm_getValue))
            (var _size (JR/invoke _gameOptionsForm :jm_size))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (var _item (JR/invoke _gameOptionsForm :jm_get _index))
                (if (JR/instanceOf _item "GameConfigurationGauge")
                    (do
                    (var _gauge _item)
                    (var _name (JR/invoke _item :jm_getLabel))
                    (var _nextGameConfiguration (JR/invoke _gameConfigurationSingleton :jm_getInstanceByName _name))
                    (if (= _nextGameConfiguration (_gameConfigurationCentral :f_COLLIDE_DAMAGE))
                        (do
                        (JR/invoke _gauge :jm_setValue (JR/i32 (- (JR/invoke (JR/invoke (_gameConfigurationCentral :f_COLLIDE_DAMAGE) :jm_getValue) :jm_intValue) (JR/invoke (JR/invoke _gameConfiguration :jm_getMinValue) :jm_intValue)))))
                        (if (= _nextGameConfiguration (_gameConfigurationCentral :f_DURABILITY_CHALLENGE_LEVEL))
                        (do
                        (JR/invoke _gauge :jm_setValue (JR/i32 (- (JR/invoke (JR/invoke (_gameConfigurationCentral :f_DURABILITY_CHALLENGE_LEVEL) :jm_getValue) :jm_intValue) (JR/invoke (JR/invoke _gameConfiguration :jm_getMinValue) :jm_intValue)))))
                        (if (= _nextGameConfiguration (_gameConfigurationCentral :f_ATTACK_CHALLENGE_LEVEL))
                        (do
                        (JR/invoke _gauge :jm_setValue (JR/i32 (- (JR/invoke (JR/invoke (_gameConfigurationCentral :f_ATTACK_CHALLENGE_LEVEL) :jm_getValue) :jm_intValue) (JR/invoke (JR/invoke _gameConfiguration :jm_getMinValue) :jm_intValue)))))
                        (if (= _nextGameConfiguration (_gameConfigurationCentral :f_SPEED_CHALLENGE_LEVEL))
                        (do
                        (JR/invoke _gauge :jm_setValue (JR/i32 (- (JR/invoke (JR/invoke (_gameConfigurationCentral :f_SPEED_CHALLENGE_LEVEL) :jm_getValue) :jm_intValue) (JR/invoke (JR/invoke _gameConfiguration :jm_getMinValue) :jm_intValue))))))))))))
                    (do (set _index (JR/i32 (+ _index 1))))))))))
    
(set jm_updateCompetitionValue (fn jm_updateCompetitionValue [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this "updateCompetitionValue")
        (var _gameConfigurationCentral (GameConfigurationCentral/jm_getInstance))
        (set (this :f_COMPETITION_VALUE) (JR/add (JR/add (JR/add (JR/invoke (JR/invoke (_gameConfigurationCentral :f_COLLIDE_DAMAGE) :jm_getValue) :jm_intValue) (JR/invoke (JR/invoke (_gameConfigurationCentral :f_ATTACK_CHALLENGE_LEVEL) :jm_getValue) :jm_intValue) true) (JR/invoke (JR/invoke (_gameConfigurationCentral :f_DURABILITY_CHALLENGE_LEVEL) :jm_getValue) :jm_intValue) true) (JR/invoke (JR/invoke (_gameConfigurationCentral :f_SPEED_CHALLENGE_LEVEL) :jm_getValue) :jm_intValue) true))
        (set (this :f_COMPETITION_VALUE) (brshift (this :f_COMPETITION_VALUE) 2))))
    
(set jm_getCompetitionValue (fn jm_getCompetitionValue [this]
        (this :f_COMPETITION_VALUE)))

(set jproto @{:java-type "GameConfigurationUtil" :java-interfaces [] :jm_change jm_change :types_jm_change_2 ["Any" "GameOptionsForm" "GameConfigurationGauge" ]  :jm_change_2 jm_change :jm_update jm_update :types_jm_update_1 ["Any" "GameConfigurationGauge" ]  :jm_update_1 jm_update :jm_setDefault jm_setDefault :types_jm_setDefault_1 ["Any" "GameConfigurationGauge" ]  :jm_setDefault_1 jm_setDefault :jm_updateChallange jm_updateChallange :types_jm_updateChallange_2 ["Any" "GameOptionsForm" "GameConfiguration" ]  :jm_updateChallange_2 jm_updateChallange :jm_updateCompetitionValue jm_updateCompetitionValue :jm_updateCompetitionValue_0 jm_updateCompetitionValue :jm_getCompetitionValue jm_getCompetitionValue :jm_getCompetitionValue_0 jm_getCompetitionValue})


