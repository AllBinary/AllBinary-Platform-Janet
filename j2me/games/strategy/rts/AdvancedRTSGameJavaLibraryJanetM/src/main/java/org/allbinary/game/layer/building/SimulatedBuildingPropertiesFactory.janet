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
(defn- DamageFloaters/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/combat/damage/DamageFloaters" "jm_getInstance" args))
(defn- TrackingEvent/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/game/tracking/TrackingEvent" "jnew_1" args))
(defn- TrackingEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/tracking/TrackingEventHandler" "jm_getInstance" args))
(defn- NullPaintable/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/paint/NullPaintable" "jm_getInstance" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(import ./BuildingPropertiesFactory :as BuildingPropertiesFactory)

# Java class SimulatedBuildingPropertiesFactory
(var jproto nil)
(var jcell_instanceC :jnone)
(var jstatic_instanceC nil)
(var jsetstatic_instanceC nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getEfficiencyPerLevel nil)
(var jm_getDamageFloaters nil)
(var jm_getHealthBar nil)
(var jm_getHashtable nil)
(var jm_getTrackingEvent nil)

(set jstatic_instanceC (fn jstatic_instanceC []
  (when (= jcell_instanceC :jnone) (set jcell_instanceC (jnew_0)))
  jcell_instanceC))
(set jsetstatic_instanceC (fn jsetstatic_instanceC [value] (set jcell_instanceC value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "SimulatedBuildingPropertiesFactory"} jproto))
    (JR/superInit this (BuildingPropertiesFactory/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instanceC)))))
    
(set jm_getEfficiencyPerLevel (fn jm_getEfficiencyPerLevel [this _buildingLayer]
    (label jreturn
        (return jreturn 0))))
    
(set jm_getDamageFloaters (fn jm_getDamageFloaters [this _buildingLayer]
    (label jreturn
        (var _damageFloaters (DamageFloaters/jm_getInstance))
        (set (this :f_damageFloatersPaintableInterface) _damageFloaters)
        (return jreturn _damageFloaters))))
    
(set jm_getHealthBar (fn jm_getHealthBar [this _buildingLayer]
    (label jreturn
        (return jreturn (NullPaintable/jm_getInstance)))))
    
(set jm_getHashtable (fn jm_getHashtable [this]
    (label jreturn
        (return jreturn ((StdUtil/jm_getInstance) :f_NULL_TABLE)))))
    
(set jm_getTrackingEvent (fn jm_getTrackingEvent [this _buildingLayer]
    (label jreturn
        (return jreturn (TrackingEvent/jnew_1 (TrackingEventHandler/jm_getInstance))))))

(set jproto (table/setproto @{:jm_getEfficiencyPerLevel jm_getEfficiencyPerLevel :jm_getDamageFloaters jm_getDamageFloaters :jm_getHealthBar jm_getHealthBar :jm_getHashtable jm_getHashtable :jm_getTrackingEvent jm_getTrackingEvent} BuildingPropertiesFactory/jproto))


