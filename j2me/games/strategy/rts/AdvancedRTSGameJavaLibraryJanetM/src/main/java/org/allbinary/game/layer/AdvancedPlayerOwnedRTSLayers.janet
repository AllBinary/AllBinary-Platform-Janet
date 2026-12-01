# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ./PlayerOwnedRTSLayers :as PlayerOwnedRTSLayers)

# Java class AdvancedPlayerOwnedRTSLayers
(var jproto nil)
(var jnew_0 nil)
(var jm_addUnit nil)
(var jm_addWaypoint nil)
(var jm_addBase nil)
(var jm_addGarrison nil)
(var jm_addHouse nil)
(var jm_addLab nil)
(var jm_addFactory nil)
(var jm_removeUnit nil)
(var jm_removeWaypoint nil)
(var jm_getUnitsList nil)
(var jm_getWaypointsList nil)
(var jm_getBaseList nil)
(var jm_getGarrisonList nil)
(var jm_getHouseList nil)
(var jm_getLabList nil)
(var jm_getFactoryList nil)
(var jm_getTotalBuildings nil)
(var jm_removeBuilding nil)
(var jm_toString nil)
(var jm_getBuildingList nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "AdvancedPlayerOwnedRTSLayers" :f_unitsList nil :f_waypointsList nil :f_buildingList nil :f_baseList nil :f_garrisonList nil :f_houseList nil :f_labList nil :f_factoryList nil} jproto))
    (put this :f_unitsList (BasicArrayListD/jnew_0))
    (put this :f_waypointsList (BasicArrayListD/jnew_0))
    (put this :f_buildingList (BasicArrayListD/jnew_0))
    (put this :f_baseList (BasicArrayListD/jnew_0))
    (put this :f_garrisonList (BasicArrayListD/jnew_0))
    (put this :f_houseList (BasicArrayListD/jnew_0))
    (put this :f_labList (BasicArrayListD/jnew_0))
    (put this :f_factoryList (BasicArrayListD/jnew_0))
    (JR/superInit this (PlayerOwnedRTSLayers/jnew_0))
    this))

    
(set jm_addUnit (fn jm_addUnit [this _rtsLayer]
        (:jm_add (this :f_unitsList) _rtsLayer)
        (JR/className (this :f_rtsLayerList))))
    
(set jm_addWaypoint (fn jm_addWaypoint [this _rtsLayer]
        (:jm_add (this :f_waypointsList) _rtsLayer)
        (JR/className (this :f_rtsLayerList))))
    
(set jm_addBase (fn jm_addBase [this _rtsLayer]
        (:jm_add (this :f_baseList) _rtsLayer)
        (:jm_add (this :f_buildingList) _rtsLayer)
        (JR/className (this :f_rtsLayerList))))
    
(set jm_addGarrison (fn jm_addGarrison [this _rtsLayer]
        (:jm_add (this :f_garrisonList) _rtsLayer)
        (:jm_add (this :f_buildingList) _rtsLayer)
        (JR/className (this :f_rtsLayerList))))
    
(set jm_addHouse (fn jm_addHouse [this _rtsLayer]
        (:jm_add (this :f_houseList) _rtsLayer)
        (:jm_add (this :f_buildingList) _rtsLayer)
        (JR/className (this :f_rtsLayerList))))
    
(set jm_addLab (fn jm_addLab [this _rtsLayer]
        (:jm_add (this :f_labList) _rtsLayer)
        (:jm_add (this :f_buildingList) _rtsLayer)
        (JR/className (this :f_rtsLayerList))))
    
(set jm_addFactory (fn jm_addFactory [this _rtsLayer]
        (:jm_add (this :f_factoryList) _rtsLayer)
        (:jm_add (this :f_buildingList) _rtsLayer)
        (JR/className (this :f_rtsLayerList))))
    
(set jm_removeUnit (fn jm_removeUnit [this _gameLayer]
        (:jm_remove (this :f_unitsList) _gameLayer)
        (JR/className (this :f_rtsLayerList))))
    
(set jm_removeWaypoint (fn jm_removeWaypoint [this _gameLayer]
        (:jm_remove (this :f_waypointsList) _gameLayer)
        (JR/className (this :f_rtsLayerList))))
    
(set jm_getUnitsList (fn jm_getUnitsList [this]
    (label jreturn
        (return jreturn (this :f_unitsList)))))
    
(set jm_getWaypointsList (fn jm_getWaypointsList [this]
    (label jreturn
        (return jreturn (this :f_waypointsList)))))
    
(set jm_getBaseList (fn jm_getBaseList [this]
    (label jreturn
        (return jreturn (this :f_baseList)))))
    
(set jm_getGarrisonList (fn jm_getGarrisonList [this]
    (label jreturn
        (return jreturn (this :f_garrisonList)))))
    
(set jm_getHouseList (fn jm_getHouseList [this]
    (label jreturn
        (return jreturn (this :f_houseList)))))
    
(set jm_getLabList (fn jm_getLabList [this]
    (label jreturn
        (return jreturn (this :f_labList)))))
    
(set jm_getFactoryList (fn jm_getFactoryList [this]
    (label jreturn
        (return jreturn (this :f_factoryList)))))
    
(set jm_getTotalBuildings (fn jm_getTotalBuildings [this]
    (label jreturn
        (return jreturn (JR/i32 (+ (JR/i32 (+ (JR/i32 (+ (JR/i32 (+ (:jm_size (this :f_baseList)) (:jm_size (this :f_garrisonList)))) (:jm_size (this :f_houseList)))) (:jm_size (this :f_labList)))) (:jm_size (this :f_factoryList))))))))
    
(set jm_removeBuilding (fn jm_removeBuilding [this _layerInterface]
        (:jm_add (this :f_buildingList) _layerInterface)
        (if (:jm_remove (:jm_getBaseList this) _layerInterface)
            (do
            (JR/className (this :f_rtsLayerList)))
            (if (:jm_remove (:jm_getFactoryList this) _layerInterface)
            (do
            (JR/className (this :f_rtsLayerList)))
            (if (:jm_remove (:jm_getGarrisonList this) _layerInterface)
            (do
            (JR/className (this :f_rtsLayerList)))
            (if (:jm_remove (:jm_getLabList this) _layerInterface)
            (do
            (JR/className (this :f_rtsLayerList)))
            (if (:jm_remove (:jm_getHouseList this) _layerInterface)
            (do
            (JR/className (this :f_rtsLayerList))))))))))
    
(set jm_toString (fn jm_toString [this]
    (label jreturn
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer ((get PlayerOwnedRTSLayers/jproto :jm_toString) this))
        (:jm_append _stringBuffer " Bases: ")
        (:jm_appendint _stringBuffer (:jm_size (:jm_getBaseList this)))
        (:jm_append _stringBuffer " Factory: ")
        (:jm_appendint _stringBuffer (:jm_size (:jm_getFactoryList this)))
        (:jm_append _stringBuffer " Garrison: ")
        (:jm_appendint _stringBuffer (:jm_size (:jm_getGarrisonList this)))
        (:jm_append _stringBuffer " Labs: ")
        (:jm_appendint _stringBuffer (:jm_size (:jm_getLabList this)))
        (:jm_append _stringBuffer " Houses: ")
        (:jm_appendint _stringBuffer (:jm_size (:jm_getHouseList this)))
        (:jm_append _stringBuffer " Waypoints: ")
        (:jm_appendint _stringBuffer (:jm_size (:jm_getWaypointsList this)))
        (:jm_append _stringBuffer " Units: ")
        (:jm_appendint _stringBuffer (:jm_size (:jm_getUnitsList this)))
        (return jreturn (:jm_toString _stringBuffer)))))
    
(set jm_getBuildingList (fn jm_getBuildingList [this]
    (label jreturn
        (return jreturn (this :f_buildingList)))))

(set jproto (table/setproto @{:jm_addUnit jm_addUnit :jm_addWaypoint jm_addWaypoint :jm_addBase jm_addBase :jm_addGarrison jm_addGarrison :jm_addHouse jm_addHouse :jm_addLab jm_addLab :jm_addFactory jm_addFactory :jm_removeUnit jm_removeUnit :jm_removeWaypoint jm_removeWaypoint :jm_getUnitsList jm_getUnitsList :jm_getWaypointsList jm_getWaypointsList :jm_getBaseList jm_getBaseList :jm_getGarrisonList jm_getGarrisonList :jm_getHouseList jm_getHouseList :jm_getLabList jm_getLabList :jm_getFactoryList jm_getFactoryList :jm_getTotalBuildings jm_getTotalBuildings :jm_removeBuilding jm_removeBuilding :jm_toString jm_toString :jm_getBuildingList jm_getBuildingList} PlayerOwnedRTSLayers/jproto))


