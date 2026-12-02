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
(defn- BasicTouchInputFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/input/motion/button/BasicTouchInputFactory" "jm_getInstance" args))
(defn- TouchMotionGestureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" "jm_getInstance" args))
(defn- TrackballMotionGestureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/TrackballMotionGestureFactory" "jm_getInstance" args))
(defn- PCKeyFactory/jm_getInstance [& args] (JR/call jfile "./PCKeyFactory" "jm_getInstance" args))

# Java class PCGameInputMapping
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_isDelete nil)
(var jm_isSystemInput nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "PCGameInputMapping" :jname "org.allbinary.game.input.PCGameInputMapping"} jproto))
        (JR/initReceiver this PersistentInputMapping/jproto PersistentInputMapping/jnew_1 ((GamePersistanceStrings/jm_getInstance) :f_SAVED_INPUT_CONFIGURATION_RECORD_ID))
    this))
    
(set jm_init (fn jm_init [this _abeClientInformation]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_INIT))
        (PCKeyFactory/jm_getInstance)
        (TouchMotionGestureFactory/jm_getInstance)
        (TrackballMotionGestureFactory/jm_getInstance)
        (BasicTouchInputFactory/jm_getInstance)
        (JR/invokeFrom PersistentInputMapping/jproto this :jm_init _abeClientInformation)
        (if (or (= (JR/invoke this :jm_getTotalMapped) 0) (JR/invoke this :jm_isDefaultNew))
            (do
            (JR/invoke (JR/invoke this :jm_getInputMapping) :jm_addMapping (JR/invoke this :jm_getDefault))
            (JR/invoke this :jm_save _abeClientInformation)))))
    
(set jm_isDelete (fn jm_isDelete [this _input]
        (if (= _input ((PCKeyFactory/jm_getInstance) :f_DEL))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_isSystemInput (fn jm_isSystemInput [this _input]
        false))

(set jproto (table/setproto @{:java-type "PCGameInputMapping" :java-interfaces [] :jm_init jm_init :types_jm_init_1 ["Any" "AbeClientInformationInterface" ]  :jm_init_1 jm_init :jm_isDelete jm_isDelete :types_jm_isDelete_1 ["Any" "Input" ]  :jm_isDelete_1 jm_isDelete :jm_isSystemInput jm_isSystemInput :types_jm_isSystemInput_1 ["Any" "Input" ]  :jm_isSystemInput_1 jm_isSystemInput} PersistentInputMapping/jproto))


