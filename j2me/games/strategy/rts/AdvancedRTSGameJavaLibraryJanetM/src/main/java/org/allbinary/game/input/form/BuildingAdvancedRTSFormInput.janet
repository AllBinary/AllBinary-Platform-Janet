# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.input.form

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- RTSLayerEvent/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/RTSLayerEvent" "jnew_1" args))
(defn- BuildingEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/building/event/BuildingEventHandler" "jm_getInstance" args))
(defn- LocalPlayerBuildingEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/building/event/LocalPlayerBuildingEventHandler" "jm_getInstance" args))
(defn- WaypointCellPositionHistory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/waypoint/WaypointCellPositionHistory" "jm_getInstance" args))
(defn- BooleanFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/java/bool/BooleanFactory" "jm_getInstance" args))
(defn- NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/NullPathFindingLayer" "jstatic_NULL_PATH_FINDING_LAYER" args))
(defn- GameNotificationEvent/jnew_5 [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent" "jnew_5" args))
(defn- GameNotificationEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- ErrorSound/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/ErrorSound" "jm_getInstance" args))
(defn- DropCellPositionHistory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" "jm_getInstance" args))
(import ./BuildingRTSFormInput :as BuildingRTSFormInput)

# Java class BuildingAdvancedRTSFormInput
(var jproto nil)
(var jnew_2 nil)
(var jm_setAllBinaryGameLayerManager nil)
(var jm_isPositionBlocked nil)
(var jm_isBuildAttemptValid nil)
(var jm_add nil)

    
(set jnew_2 (fn jnew_2 [_groupInterface _isUnitProducer]
    (var this (table/setproto @{:jclass "BuildingAdvancedRTSFormInput" :f_atLeastOneHouseGameNotificationEvent nil :f_BUILD_BUILDING_RTS_LAYER_EVENT nil} jproto))
    
    (put this :f_BUILD_BUILDING_RTS_LAYER_EVENT (RTSLayerEvent/jnew_1 (NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER)))
        (JR/superInit this (BuildingRTSFormInput/jnew_2 _groupInterface _isUnitProducer))
        (var _basicColorFactory (BasicColorFactory/jm_getInstance))
        (set (this :f_atLeastOneHouseGameNotificationEvent) (GameNotificationEvent/jnew_5 this "Build At Least One House First" (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) 2) (_basicColorFactory :f_WHITE) ((BooleanFactory/jm_getInstance) :f_FALSE)))
    this))
    
(set jm_setAllBinaryGameLayerManager (fn jm_setAllBinaryGameLayerManager [this _allBinaryGameLayerManager]
        ((get BuildingRTSFormInput/jproto :jm_setAllBinaryGameLayerManager) this _allBinaryGameLayerManager)
        (var _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (:jm_setBasicColorP (this :f_atLeastOneHouseGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))))
    
(set jm_isPositionBlocked (fn jm_isPositionBlocked [this]
    (label jreturn
        (if (or (:jm_isCellPositionWithDrop (DropCellPositionHistory/jm_getInstance) (:jm_getSelectedGeographicCellPosition this)) (:jm_isCellPositionWithDrop (WaypointCellPositionHistory/jm_getInstance) (:jm_getSelectedGeographicCellPosition this)))
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))
    
(set jm_isBuildAttemptValid (fn jm_isBuildAttemptValid [this _rtsPlayerLayerInterface _layerInterface]
    (label jreturn
        (var _advancedRTSPlayerLayerInterface _rtsPlayerLayerInterface)
        (var _advancedPlayerOwnedRTSLayers (:jm_getAdvancedPlayerOwnedRTSLayers _advancedRTSPlayerLayerInterface))
        (var _totalHouses (JR/className (:jm_getHouseList _advancedPlayerOwnedRTSLayers)))
        (if (and (< _totalHouses 1) (< (JR/className (:jm_getName _layerInterface)) 0))
            (do
            (:jm_add _rtsPlayerLayerInterface (ErrorSound/jm_getInstance))
            (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
                (do
                (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_atLeastOneHouseGameNotificationEvent))))
            (return jreturn false)))
        (return jreturn ((get BuildingRTSFormInput/jproto :jm_isBuildAttemptValid) this _rtsPlayerLayerInterface _layerInterface)))))
    
(set jm_add (fn jm_add [this _rtsPlayerLayerInterface _layerManager _layerInterface]
        (:jm_setRtsLayer (this :f_BUILD_BUILDING_RTS_LAYER_EVENT) _layerInterface)
        (:jm_fireEvent (BuildingEventHandler/jm_getInstance) (this :f_BUILD_BUILDING_RTS_LAYER_EVENT))
        (if (:jm_isLocalPlayer _rtsPlayerLayerInterface)
            (do
            (:jm_fireEvent (LocalPlayerBuildingEventHandler/jm_getInstance) (this :f_BUILD_BUILDING_RTS_LAYER_EVENT))))
        ((get BuildingRTSFormInput/jproto :jm_add) this _rtsPlayerLayerInterface _layerManager _layerInterface)))

(set jproto (table/setproto @{:jm_setAllBinaryGameLayerManager jm_setAllBinaryGameLayerManager :jm_isPositionBlocked jm_isPositionBlocked :jm_isBuildAttemptValid jm_isBuildAttemptValid :jm_add jm_add} BuildingRTSFormInput/jproto))


