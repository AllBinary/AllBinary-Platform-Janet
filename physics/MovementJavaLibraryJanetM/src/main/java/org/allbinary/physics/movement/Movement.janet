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
# package org.allbinary.physics.movement

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class Movement
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_process nil)
(var jm_stop nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Movement" :jname "org.allbinary.physics.movement.Movement"} jproto))
    this))
    
(set jm_init (fn jm_init [this _speedBasicDecimal _angle _otherAngle]
    nil))
    
(set jm_process (fn jm_process [this _layer]
    nil))
    
(set jm_stop (fn jm_stop [this]
    nil))

(set jproto @{:java-type "Movement" :java-interfaces ["MovementInterface" ] :jm_init jm_init :types_jm_init_3 ["Any" "BasicDecimal" "INT" "INT" ]  :jm_init_3 jm_init :jm_process jm_process :types_jm_process_1 ["Any" "AllBinaryGameLayer" ]  :jm_process_1 jm_process :jm_stop jm_stop :jm_stop_0 jm_stop})


