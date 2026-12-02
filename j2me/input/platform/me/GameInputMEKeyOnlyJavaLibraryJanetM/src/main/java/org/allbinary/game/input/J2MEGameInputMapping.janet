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
# package org.allbinary.game.input

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GamePersistanceStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/persistance/GamePersistanceStrings" "jm_getInstance" args))
(import ../../../../org/allbinary/game/input/mapping/PersistentInputMapping :as PersistentInputMapping)
(defn- J2MEKeyFactory/jm_getInstance [& args] (JR/call jfile "./J2MEKeyFactory" "jm_getInstance" args))
(defn- GameKeyFactory/jm_getInstance [& args] (JR/call jfile "./GameKeyFactory" "jm_getInstance" args))

# Java class J2MEGameInputMapping
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_isDelete nil)
(var jm_isSystemInput nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "J2MEGameInputMapping" :jname "org.allbinary.game.input.J2MEGameInputMapping"} jproto))
        (JR/initReceiver this PersistentInputMapping/jproto PersistentInputMapping/jnew_1 ((GamePersistanceStrings/jm_getInstance) :f_SAVED_INPUT_CONFIGURATION_RECORD_ID))
    this))
    
(set jm_init (fn jm_init [this _abeClientInformation]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_INIT))
        (JR/invoke (J2MEKeyFactory/jm_getInstance) :jm_init)
        (JR/invokeFrom PersistentInputMapping/jproto this :jm_init _abeClientInformation)
        (if (or (= (JR/invoke this :jm_getTotalMapped) 0) (JR/invoke this :jm_isDefaultNew))
            (do
            (JR/invoke (JR/invoke this :jm_getInputMapping) :jm_addMapping (JR/invoke this :jm_getDefault))
            (JR/invoke this :jm_save _abeClientInformation)))))
    
(set jm_isDelete (fn jm_isDelete [this _input]
        (if (= _input ((GameKeyFactory/jm_getInstance) :f_GAME_D))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_isSystemInput (fn jm_isSystemInput [this _input]
        false))

(set jproto (table/setproto @{:java-type "J2MEGameInputMapping" :java-interfaces [] :jm_init jm_init :types_jm_init_1 ["Any" "AbeClientInformationInterface" ]  :jm_init_1 jm_init :jm_isDelete jm_isDelete :types_jm_isDelete_1 ["Any" "Input" ]  :jm_isDelete_1 jm_isDelete :jm_isSystemInput jm_isSystemInput :types_jm_isSystemInput_1 ["Any" "Input" ]  :jm_isSystemInput_1 jm_isSystemInput} PersistentInputMapping/jproto))


