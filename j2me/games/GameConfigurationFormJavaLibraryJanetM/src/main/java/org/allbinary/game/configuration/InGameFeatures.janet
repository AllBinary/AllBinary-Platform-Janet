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
# package org.allbinary.game.configuration

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GameFeatureChoiceGroups/jm_getExclusiveInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GameFeatureChoiceGroups" "jm_getExclusiveInstance" args))
(defn- InGameFeatureChoiceGroups/jm_getExclusiveInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/InGameFeatureChoiceGroups" "jm_getExclusiveInstance" args))
(defn- SensorFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/SensorFeatureFactory" "jm_getInstance" args))
(defn- TouchFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/TouchFeatureFactory" "jm_getInstance" args))
(import ../../../../org/allbinary/init/Init :as Init)
(defn- OrientationData/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/input/gyro/OrientationData" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))

# Java class InGameFeatures
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_addToInGameMenu nil)
(var jm_isAny nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "InGameFeatures" :jname "org.allbinary.game.configuration.InGameFeatures"} jproto))
    (JR/initReceiver this Init/jproto Init/jnew_0)
    this))

    
(set jm_init (fn jm_init [this]
        (var _LABEL "Screen Buttons")
        (var _orientationData (OrientationData/jm_getInstance))
        (var _exclusiveOrientationSensorVector (JR/invoke (JR/invoke (GameFeatureChoiceGroups/jm_getExclusiveInstance) :jm_get) :jm_get (_orientationData :f_ORIENTATION_SENSOR_INPUT)))
        (var _inGameFeatureChoiceGroups (InGameFeatureChoiceGroups/jm_getExclusiveInstance))
        (if (not (nil? _exclusiveOrientationSensorVector))
            (do
            (var _inGameExclusiveOrientationSensorVectorCanBeNull (JR/invoke (JR/invoke _inGameFeatureChoiceGroups :jm_get) :jm_get (_orientationData :f_ORIENTATION_SENSOR_INPUT)))
            (if (nil? _inGameExclusiveOrientationSensorVectorCanBeNull)
                (do
                (JR/invoke this :jm_addToInGameMenu))
                (do
                (var _inGameExclusiveOrientationSensorVector _inGameExclusiveOrientationSensorVectorCanBeNull)
                (if (= (JR/invoke _inGameExclusiveOrientationSensorVector :jm_size) 0)
                    (do
                    (JR/invoke this :jm_addToInGameMenu)))))))
        (var _features (Features/jm_getInstance))
        (if (or (or (JR/invoke _features :jm_isFeature ((TouchFeatureFactory/jm_getInstance) :f_SHOW_SCREEN_BUTTONS)) (JR/invoke _features :jm_isFeature ((TouchFeatureFactory/jm_getInstance) :f_AUTO_HIDE_SHOW_SCREEN_BUTTONS))) (JR/invoke _features :jm_isFeature ((TouchFeatureFactory/jm_getInstance) :f_HIDE_SCREEN_BUTTONS)))
            (do
            (var _exclusiveScreenButtonsVector (BasicArrayListD/jnew_0))
            (var _touchFeatureFactory (TouchFeatureFactory/jm_getInstance))
            (JR/invoke _exclusiveScreenButtonsVector :jm_add (_touchFeatureFactory :f_AUTO_HIDE_SHOW_SCREEN_BUTTONS))
            (JR/invoke _exclusiveScreenButtonsVector :jm_add (_touchFeatureFactory :f_SHOW_SCREEN_BUTTONS))
            (JR/invoke _exclusiveScreenButtonsVector :jm_add (_touchFeatureFactory :f_HIDE_SCREEN_BUTTONS))
            (JR/invoke _inGameFeatureChoiceGroups :jm_add _LABEL _exclusiveScreenButtonsVector)))))
    
(set jm_addToInGameMenu (fn jm_addToInGameMenu [this]
        (var _orientationData (OrientationData/jm_getInstance))
        (var _inGameExclusiveOrientationSensorVector (BasicArrayListD/jnew_0))
        (JR/invoke _inGameExclusiveOrientationSensorVector :jm_add ((SensorFeatureFactory/jm_getInstance) :f_ORIENTATION_SENSORS))
        (JR/invoke _inGameExclusiveOrientationSensorVector :jm_add ((SensorFeatureFactory/jm_getInstance) :f_NO_ORIENTATION))
        (JR/invoke (InGameFeatureChoiceGroups/jm_getExclusiveInstance) :jm_add (_orientationData :f_ORIENTATION_SENSOR_INPUT) _inGameExclusiveOrientationSensorVector)))
    
(set jm_isAny (fn jm_isAny [this]
        (var _features (Features/jm_getInstance))
        (var _touchFeatureFactory (TouchFeatureFactory/jm_getInstance))
        (if (or (or (JR/invoke _features :jm_isFeature (_touchFeatureFactory :f_SHOW_SCREEN_BUTTONS)) (JR/invoke _features :jm_isFeature (_touchFeatureFactory :f_AUTO_HIDE_SHOW_SCREEN_BUTTONS))) (JR/invoke _features :jm_isFeature (_touchFeatureFactory :f_HIDE_SCREEN_BUTTONS)))
            (do
            (break true)))
        (var _exclusiveOrientationSensorVector (JR/invoke (JR/invoke (GameFeatureChoiceGroups/jm_getExclusiveInstance) :jm_get) :jm_get ((OrientationData/jm_getInstance) :f_ORIENTATION_SENSOR_INPUT)))
        (if (not (nil? _exclusiveOrientationSensorVector))
            (do
            (break true)))
        (break false)))

(set jproto (table/setproto @{:java-type "InGameFeatures" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init :jm_addToInGameMenu jm_addToInGameMenu :jm_addToInGameMenu_0 jm_addToInGameMenu :jm_isAny jm_isAny :jm_isAny_0 jm_isAny} Init/jproto))


