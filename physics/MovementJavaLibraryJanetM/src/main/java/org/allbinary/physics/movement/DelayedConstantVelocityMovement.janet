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
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(import ./BasicConstantVelocityMovement :as BasicConstantVelocityMovement)

# Java class DelayedConstantVelocityMovement
(var jproto nil)
(var jnew_2 nil)
(var jm_init nil)
(var jm_process nil)

    
(set jnew_2 (fn jnew_2 [_basicDecimal _velocityProperties]
    (var this (JR/constructorTable @{:jclass "DelayedConstantVelocityMovement" :jname "org.allbinary.physics.movement.DelayedConstantVelocityMovement" :f_timeDelayHelper nil} jproto))
        (JR/initReceiver this BasicConstantVelocityMovement/jproto BasicConstantVelocityMovement/jnew_2 _basicDecimal _velocityProperties)
    (put this :f_timeDelayHelper (TimeDelayHelper/jnew_1 60))
    this))
    
(set jm_init (fn jm_init [this _speedBasicDecimal _angle _otherAngle]
    nil))
    
(set jm_process (fn jm_process [this _layer]
        (if (JR/invoke (this :f_timeDelayHelper) :jm_isTime ((GameTickTimeDelayHelperFactory/jm_getInstance) :f_startTime))
            (do
            (JR/invokeFrom BasicConstantVelocityMovement/jproto this :jm_process _layer)))))

(set jproto (table/setproto @{:java-type "DelayedConstantVelocityMovement" :java-interfaces [] :jm_init jm_init :types_jm_init_3 ["Any" "BasicDecimal" "INT" "INT" ]  :jm_init_3 jm_init :jm_process jm_process :types_jm_process_1 ["Any" "AllBinaryGameLayer" ]  :jm_process_1 jm_process} BasicConstantVelocityMovement/jproto))


