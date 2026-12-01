# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NoShakeAnimationListener/jstatic_NO_SHAKE_ANIMATION_LISTENER [& args] (JR/call jfile "../../../../org/allbinary/animation/transition/shake/NoShakeAnimationListener" "jstatic_NO_SHAKE_ANIMATION_LISTENER" args))
(defn- ShakeAnimationListenerFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/transition/shake/ShakeAnimationListenerFactory" "jm_getInstance" args))
(defn- GameConfigurationCentral/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/GameConfigurationCentral" "jm_getInstance" args))
(defn- AllBinaryNoVibration/jstatic_NO_VIBRATION [& args] (JR/call jfile "../../../../org/allbinary/media/AllBinaryNoVibration" "jstatic_NO_VIBRATION" args))
(defn- AllBinaryVibration/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/media/AllBinaryVibration" "jm_getInstance" args))
(defn- WaypointBehaviorBase/jnew_0 [& args] (JR/call jfile "./WaypointBehaviorBase" "jnew_0" args))

# Java class AdvancedRTSProperties
(var jproto nil)
(var jnew_4 nil)
(var jm_createPropertiesSimulated nil)
(var jm_createProperties nil)

    
(set jm_createPropertiesSimulated (fn jm_createPropertiesSimulated []
    (label jreturn
        (return jreturn (jnew_4 (NoShakeAnimationListener/jstatic_NO_SHAKE_ANIMATION_LISTENER) (AllBinaryNoVibration/jstatic_NO_VIBRATION) 0 (WaypointBehaviorBase/jnew_0))))))
    
(set jm_createProperties (fn jm_createProperties []
    (label jreturn
        (return jreturn (jnew_4 (ShakeAnimationListenerFactory/jm_getInstance) (AllBinaryVibration/jm_getInstance) (JR/i32 (* (JR/className (JR/className ((GameConfigurationCentral/jm_getInstance) :f_VIBRATION))) 100)) (WaypointBehaviorBase/jnew_0))))))
    
(set jnew_4 (fn jnew_4 [_shakeListener _vibration _duration _waypointBehaviorBase]
    (var this (table/setproto @{:jclass "AdvancedRTSProperties" :f_shakeListener nil :f_vibration nil :f_duration 0 :f_waypointBehaviorBase nil} jproto))
    
    
    
    
        (set (this :f_shakeListener) _shakeListener)
        (set (this :f_vibration) _vibration)
        (set (this :f_duration) _duration)
        (set (this :f_waypointBehaviorBase) _waypointBehaviorBase)
    this))

(set jproto @{})


