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
# package org.allbinary.game.layer.building

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- DamageFloaters/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/game/combat/damage/DamageFloaters" "jnew_0" args))
(defn- DamageFloaters/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/combat/damage/DamageFloaters" "jm_getInstance" args))
(defn- PtsDamageFloaters/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/game/combat/damage/PtsDamageFloaters" "jnew_1" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GameFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" "jm_getInstance" args))
(defn- BasicHudFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/graphics/hud/BasicHudFactory" "jm_getInstance" args))
(defn- HealthBar/jnew_4 [& args] (JR/call jfile "../../../../../org/allbinary/game/health/HealthBar" "jnew_4" args))
(defn- HealthBarTwodAnimation/jnew_2 [& args] (JR/call jfile "../../../../../org/allbinary/game/health/HealthBarTwodAnimation" "jnew_2" args))
(defn- TrackingEvent/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/game/tracking/TrackingEvent" "jnew_1" args))
(defn- NullPaintable/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/paint/NullPaintable" "jm_getInstance" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))

# Java class BuildingPropertiesFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getEfficiencyPerLevel nil)
(var jm_getDamageFloaters nil)
(var jm_getHealthBar nil)
(var jm_getHashtable nil)
(var jm_getTrackingEvent nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "BuildingPropertiesFactory" :f_damageFloatersPaintableInterface nil} jproto))
    (put this :f_damageFloatersPaintableInterface (NullPaintable/jm_getInstance))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_getEfficiencyPerLevel (fn jm_getEfficiencyPerLevel [this _buildingLayer]
    (label jreturn
        (return jreturn (JR/i32 (+ (JR/idiv 10000 (:jm_getMaxLevel _buildingLayer)) (% 10000 (:jm_getMaxLevel _buildingLayer))))))))
    
(set jm_getDamageFloaters (fn jm_getDamageFloaters [this _buildingLayer]
    (label jreturn
        (var _damageFloaters (DamageFloaters/jm_getInstance))
        (if (:jm_isFeature (Features/jm_getInstance) ((GameFeatureFactory/jm_getInstance) :f_DAMAGE_FLOATERS))
            (do
            (set _damageFloaters (PtsDamageFloaters/jnew_1 _buildingLayer))
            (set (this :f_damageFloatersPaintableInterface) _damageFloaters))
            (do
            (set _damageFloaters (DamageFloaters/jnew_0))))
        (return jreturn _damageFloaters))))
    
(set jm_getHealthBar (fn jm_getHealthBar [this _buildingLayer]
    (label jreturn
        (var _healthBar (NullPaintable/jm_getInstance))
        (if (:jm_isFeature (Features/jm_getInstance) ((GameFeatureFactory/jm_getInstance) :f_HEALTH_BARS))
            (do
            (set _healthBar (HealthBar/jnew_4 _buildingLayer (:jm_getHealthInterface _buildingLayer) (HealthBarTwodAnimation/jnew_2 _buildingLayer ((BasicHudFactory/jm_getInstance) :f_BOTTOMLEFT)) (JR/i32 (- 1))))))
        (return jreturn _healthBar))))
    
(set jm_getHashtable (fn jm_getHashtable [this]
    (label jreturn
        (return jreturn (:jm_createHashtable (StdUtil/jm_getInstance))))))
    
(set jm_getTrackingEvent (fn jm_getTrackingEvent [this _buildingLayer]
    (label jreturn
        (return jreturn (TrackingEvent/jnew_1 _buildingLayer)))))

(set jproto @{:jm_getEfficiencyPerLevel jm_getEfficiencyPerLevel :jm_getDamageFloaters jm_getDamageFloaters :jm_getHealthBar jm_getHealthBar :jm_getHashtable jm_getHashtable :jm_getTrackingEvent jm_getTrackingEvent})


