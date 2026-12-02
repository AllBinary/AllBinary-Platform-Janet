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

# Java class AllBinarySensorListener
(var jproto nil)
(var jnew_0 nil)
(var jm_onSensorChange nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "AllBinarySensorListener" :jname "org.allbinary.input.AllBinarySensorListener"} jproto))
    this))

    
(set jm_onSensorChange (fn jm_onSensorChange [this]
    (error (JR/newException "AbstractMethodError" "onSensorChange"))))

(set jproto @{:java-type "AllBinarySensorListener" :java-interfaces [] :jm_onSensorChange jm_onSensorChange :jm_onSensorChange_0 jm_onSensorChange})


