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
# package org.allbinary.android.input.motion

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(defn- AnalogControllerConfigurationFactory/jm_getInstance [& args] (JR/call jfile "./AnalogControllerConfigurationFactory" "jm_getInstance" args))

# Java class AnalogControllerHelper
(var jproto nil)
(var jnew_1 nil)
(var jm_right nil)
(var jm_left nil)
(var jm_up nil)
(var jm_down nil)

    
(set jnew_1 (fn jnew_1 [_reduceTimeFactor]
    (var this (JR/constructorTable @{:jclass "AnalogControllerHelper" :jname "org.allbinary.android.input.motion.AnalogControllerHelper" :f_reduceTimeFactor 0 :f_SCALE_VALUE 0 :f_rightTimeElapsedHelper nil :f_leftTimeElapsedHelper nil :f_downTimeElapsedHelper nil :f_upTimeElapsedHelper nil} jproto))
    
    (put this :f_SCALE_VALUE ((AnalogControllerConfigurationFactory/jm_getInstance) :f_SCALE_VALUE))
    (put this :f_rightTimeElapsedHelper (TimeDelayHelper/jnew_1 0))
    (put this :f_leftTimeElapsedHelper (TimeDelayHelper/jnew_1 0))
    (put this :f_downTimeElapsedHelper (TimeDelayHelper/jnew_1 0))
    (put this :f_upTimeElapsedHelper (TimeDelayHelper/jnew_1 0))
        (set (this :f_reduceTimeFactor) _reduceTimeFactor)
    this))
    
(set jm_right (fn jm_right [this _collidableDestroyableDamageableLayer _xAnalogValue]
        (set ((this :f_rightTimeElapsedHelper) :f_delay) (brshift (JR/i32 (- (this :f_SCALE_VALUE) _xAnalogValue)) (this :f_reduceTimeFactor)))
        (if (JR/invoke (this :f_rightTimeElapsedHelper) :jm_isTimeTNT)
            (do
            (JR/invoke _collidableDestroyableDamageableLayer :jm_right)))))
    
(set jm_left (fn jm_left [this _collidableDestroyableDamageableLayer _xAnalogValue]
        (set ((this :f_leftTimeElapsedHelper) :f_delay) (brshift (JR/i32 (+ (this :f_SCALE_VALUE) _xAnalogValue)) (this :f_reduceTimeFactor)))
        (if (JR/invoke (this :f_leftTimeElapsedHelper) :jm_isTimeTNT)
            (do
            (JR/invoke _collidableDestroyableDamageableLayer :jm_left)))))
    
(set jm_up (fn jm_up [this _collidableDestroyableDamageableLayer _xAnalogValue]
        (set ((this :f_upTimeElapsedHelper) :f_delay) (brshift (JR/i32 (- (this :f_SCALE_VALUE) _xAnalogValue)) (this :f_reduceTimeFactor)))
        (if (JR/invoke (this :f_upTimeElapsedHelper) :jm_isTimeTNT)
            (do
            (JR/invoke _collidableDestroyableDamageableLayer :jm_up)))))
    
(set jm_down (fn jm_down [this _collidableDestroyableDamageableLayer _xAnalogValue]
        (set ((this :f_downTimeElapsedHelper) :f_delay) (brshift (JR/i32 (+ (this :f_SCALE_VALUE) _xAnalogValue)) (this :f_reduceTimeFactor)))
        (if (JR/invoke (this :f_downTimeElapsedHelper) :jm_isTimeTNT)
            (do
            (JR/invoke _collidableDestroyableDamageableLayer :jm_down)))))

(set jproto @{:java-type "AnalogControllerHelper" :java-interfaces [] :jm_right jm_right :types_jm_right_2 ["Any" "CollidableDestroyableDamageableLayer" "INT" ]  :jm_right_2 jm_right :jm_left jm_left :types_jm_left_2 ["Any" "CollidableDestroyableDamageableLayer" "INT" ]  :jm_left_2 jm_left :jm_up jm_up :types_jm_up_2 ["Any" "CollidableDestroyableDamageableLayer" "INT" ]  :jm_up_2 jm_up :jm_down jm_down :types_jm_down_2 ["Any" "CollidableDestroyableDamageableLayer" "INT" ]  :jm_down_2 jm_down})


