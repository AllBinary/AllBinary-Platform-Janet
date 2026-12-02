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
(import ../../../../org/allbinary/canvas/Processor :as Processor)

# Java class GyroSensorUpdateProcessor
(var jproto nil)
(var jnew_0 nil)
(var jm_process nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GyroSensorUpdateProcessor" :jname "org.allbinary.input.gyro.GyroSensorUpdateProcessor"} jproto))
    (JR/initReceiver this Processor/jproto Processor/jnew_0)
    this))

    
(set jm_process (fn jm_process [this]
    nil))

(set jproto (table/setproto @{:java-type "GyroSensorUpdateProcessor" :java-interfaces [] :jm_process jm_process :jm_process_0 jm_process} Processor/jproto))


