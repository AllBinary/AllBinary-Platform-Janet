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
# package org.allbinary.input

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AccelerometerSensorFactory/jm_init [& args] (JR/call jfile "../../../org/allbinary/input/accelerometer/AccelerometerSensorFactory" "jm_init" args))
(defn- GyroSensorFactory/jm_init [& args] (JR/call jfile "../../../org/allbinary/input/gyro/GyroSensorFactory" "jm_init" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))

# Java class AllBinarySensorManager
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)
(var jm_getSensorNamesList nil)
(var jm_shutdown nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "AllBinarySensorManager" :jname "org.allbinary.input.AllBinarySensorManager" :f_logUtil nil :f_commonStrings nil :f_ORIENTATION_SENSOR_INPUT nil :f_ORIENTATION_TYPE nil :f_list nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_ORIENTATION_SENSOR_INPUT "Orientation Sensor Input")
    (put this :f_ORIENTATION_TYPE "Orientation Type")
    (put this :f_list (BasicArrayListD/jnew_0))
        (try
            (do
            (GyroSensorFactory/jm_init)
            (AccelerometerSensorFactory/jm_init))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
    this))
    
(set jm_init (fn jm_init [this]
    nil))
    
(set jm_getSensorNamesList (fn jm_getSensorNamesList [this]
        (this :f_list)))
    
(set jm_shutdown (fn jm_shutdown [this]
    nil))

(set jproto @{:java-type "AllBinarySensorManager" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init :jm_getSensorNamesList jm_getSensorNamesList :jm_getSensorNamesList_0 jm_getSensorNamesList :jm_shutdown jm_shutdown :jm_shutdown_0 jm_shutdown})


