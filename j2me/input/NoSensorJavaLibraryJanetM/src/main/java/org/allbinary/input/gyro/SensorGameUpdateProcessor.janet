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
# package org.allbinary.input.gyro

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NoAllBinarySensor/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/input/NoAllBinarySensor" "jm_getInstance" args))

# Java class SensorGameUpdateProcessor
(var jproto nil)
(var jnew_0 nil)
(var jm_setInputSensor nil)
(var jm_getInputSensor nil)
(var jm_process nil)
(var jm_sendNotifications nil)
(var jm_isAnySensor nil)
(var jm_setNoSensors nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "SensorGameUpdateProcessor" :jname "org.allbinary.input.gyro.SensorGameUpdateProcessor" :f_inputSensor nil} jproto))
    (put this :f_inputSensor (NoAllBinarySensor/jm_getInstance))
    this))

    
(set jm_setInputSensor (fn jm_setInputSensor [this _inputSensor]
        (set (this :f_inputSensor) _inputSensor)))
    
(set jm_getInputSensor (fn jm_getInputSensor [this]
        (this :f_inputSensor)))
    
(set jm_process (fn jm_process [this _anyType]
    nil))
    
(set jm_sendNotifications (fn jm_sendNotifications [this _anyType]
    nil))
    
(set jm_isAnySensor (fn jm_isAnySensor [this]
        (if (= (this :f_inputSensor) (NoAllBinarySensor/jm_getInstance))
            (do
            (break false))
            (do
            (break true)))))
    
(set jm_setNoSensors (fn jm_setNoSensors [this]
        (JR/invoke this :jm_setInputSensor (NoAllBinarySensor/jm_getInstance))))

(set jproto @{:java-type "SensorGameUpdateProcessor" :java-interfaces [] :jm_setInputSensor jm_setInputSensor :types_jm_setInputSensor_1 ["Any" "AllBinarySensor" ]  :jm_setInputSensor_1 jm_setInputSensor :jm_getInputSensor jm_getInputSensor :jm_getInputSensor_0 jm_getInputSensor :jm_process jm_process :types_jm_process_1 ["Any" "Any" ]  :jm_process_1 jm_process :jm_sendNotifications jm_sendNotifications :types_jm_sendNotifications_1 ["Any" "Any" ]  :jm_sendNotifications_1 jm_sendNotifications :jm_isAnySensor jm_isAnySensor :jm_isAnySensor_0 jm_isAnySensor :jm_setNoSensors jm_setNoSensors :jm_setNoSensors_0 jm_setNoSensors})


