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
# package org.allbinary.game.input.form

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- RTSGameStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/RTSGameStrings" "jm_getInstance" args))
(defn- RTSLayerEvent/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/RTSLayerEvent" "jnew_1" args))
(defn- RTSLayerUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/RTSLayerUtil" "jm_getInstance" args))
(defn- WaypointCellPositionHistory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/waypoint/WaypointCellPositionHistory" "jm_getInstance" args))
(defn- WaypointEventHandlerFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/waypoint/event/WaypointEventHandlerFactory" "jm_getInstance" args))
(defn- BooleanFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/java/bool/BooleanFactory" "jm_getInstance" args))
(defn- NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/NullPathFindingLayer" "jstatic_NULL_PATH_FINDING_LAYER" args))
(defn- NullRTSLayer/jstatic_NULL_RTS_LAYER [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/NullRTSLayer" "jstatic_NULL_RTS_LAYER" args))
(defn- GameNotificationEvent/jnew_5 [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent" "jnew_5" args))
(defn- GameNotificationEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" "jm_getInstance" args))
(defn- CollidableDestroyableDamageableLayer/jm_getNullInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" "jm_getNullInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- Layer/jstatic_ID [& args] (JR/call jfile "../../../../../org/allbinary/layer/Layer" "jstatic_ID" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- ErrorSound/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/ErrorSound" "jm_getInstance" args))
(defn- DropCellPositionHistory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" "jm_getInstance" args))
(import ./RTSFormInput :as RTSFormInput)
(defn- PrimaryWaypointHelper/jm_getInstance [& args] (JR/call jfile "./PrimaryWaypointHelper" "jm_getInstance" args))

# Java class WaypointRTSFormInput
(var jproto nil)
(var jnew_2 nil)
(var jm_setAllBinaryGameLayerManager nil)
(var jm_processAtPoint nil)
(var jm_processCellPosition nil)
(var jm_processStickyGameSpecific nil)
(var jm_attemptBuild nil)
(var jm_addWayPoint nil)

    
(set jnew_2 (fn jnew_2 [_groupInterface _isPrimaryWaypointCreator]
    (var this (table/setproto @{:jclass "WaypointRTSFormInput" :f_WAYPOINT_EVENT nil :f_dragToSpotGameNotificationEvent nil :f_spotTakenGameNotificationEvent nil :f_buildingCollisionGameNotificationEvent nil :f_roadCollisionGameNotificationEvent nil :f_newWaypointGameNotificationEvent nil :f_noMoneyGameNotificationEvent nil :f_isPrimaryWaypointCreator false :f_stickyAssociatedRtsLayer nil} jproto))
    (put this :f_WAYPOINT_EVENT (RTSLayerEvent/jnew_1 (NullRTSLayer/jstatic_NULL_RTS_LAYER)))
    
    
    
    
    
    
    
    (put this :f_stickyAssociatedRtsLayer (NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER))
        (JR/superInit this (RTSFormInput/jnew_1 _groupInterface))
        (set (this :f_isPrimaryWaypointCreator) _isPrimaryWaypointCreator)
        (var _smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
        (var _basicColorFactory (BasicColorFactory/jm_getInstance))
        (set (this :f_dragToSpotGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_DRAG_TO_SPOT) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_WHITE) ((BooleanFactory/jm_getInstance) :f_FALSE)))
        (set (this :f_spotTakenGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_SPOT_TAKEN) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_WHITE) ((BooleanFactory/jm_getInstance) :f_FALSE)))
        (set (this :f_buildingCollisionGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_BUILDING_COLLISION) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_WHITE) ((BooleanFactory/jm_getInstance) :f_FALSE)))
        (set (this :f_roadCollisionGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_ROAD_COLLISION) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_WHITE) ((BooleanFactory/jm_getInstance) :f_FALSE)))
        (set (this :f_newWaypointGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_NEW_WAYPOINT) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_WHITE) ((BooleanFactory/jm_getInstance) :f_FALSE)))
        (set (this :f_noMoneyGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_NO_MONEY) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_WHITE) ((BooleanFactory/jm_getInstance) :f_FALSE)))
    this))
    
(set jm_setAllBinaryGameLayerManager (fn jm_setAllBinaryGameLayerManager [this _allBinaryGameLayerManager]
        ((get RTSFormInput/jproto :jm_setAllBinaryGameLayerManager) this _allBinaryGameLayerManager)
        (var _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (:jm_setBasicColorP (this :f_dragToSpotGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))
        (:jm_setBasicColorP (this :f_spotTakenGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))
        (:jm_setBasicColorP (this :f_buildingCollisionGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))
        (:jm_setBasicColorP (this :f_roadCollisionGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))
        (:jm_setBasicColorP (this :f_newWaypointGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))
        (:jm_setBasicColorP (this :f_noMoneyGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))))
    
(set jm_processAtPoint (fn jm_processAtPoint [this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point]
        ((get RTSFormInput/jproto :jm_process) this _layerManager)
        (if (or (:jm_isStickyItemSelected this) (= _associatedRtsLayer (CollidableDestroyableDamageableLayer/jm_getNullInstance)))
            (do
            (if (and (:jm_isStickyItemSelected this) (= _associatedRtsLayer (CollidableDestroyableDamageableLayer/jm_getNullInstance)))
                (do
                (var _geographicMapCompositeInterface _layerManager)
                (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
                (var _allBinaryTiledLayer (:jm_getAllBinaryTiledLayer _geographicMapInterface))
                (var _x (JR/i32 (+ (:jm_getX _point) (:jm_getXP _allBinaryTiledLayer))))
                (var _y (JR/i32 (+ (:jm_getY _point) (:jm_getYP _allBinaryTiledLayer))))
                (var _geographicMapCellPosition (:jm_getCellPositionAtXY _geographicMapInterface _x _y))
                (:jm_processCellPosition this _rtsPlayerLayerInterface _layerManager _geographicMapCellPosition))
                (do
                (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
                    (do
                    (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_dragToSpotGameNotificationEvent)))))))
            (do
            (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
                (do
                (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_spotTakenGameNotificationEvent))))))))
    
(set jm_processCellPosition (fn jm_processCellPosition [this _rtsPlayerLayerInterface _layerManager _geographicMapCellPosition]
        (var _itemIndex (:jm_getSelectedStickyItemIndex this))
        (if (= ((this :f_newUnconstructedRTSLayerInterfaceArray) _itemIndex) (CollidableDestroyableDamageableLayer/jm_getNullInstance))
            (do
            (set ((this :f_newUnconstructedRTSLayerInterfaceArray) _itemIndex) (:jm_getInstance this _layerManager (:jm_getSelectedStickyItem this) _geographicMapCellPosition)))
            (do
            (var _cellPoint (:jm_getPoint _geographicMapCellPosition))
            (var _rtsLayer ((this :f_newUnconstructedRTSLayerInterfaceArray) _itemIndex))
            (:jm_setPosition _rtsLayer (:jm_getX _cellPoint) (:jm_getY _cellPoint) (:jm_getZP _rtsLayer))
            (var _geographicMapCompositeInterface (_rtsLayer :f_allBinaryGameLayerManagerP))
            (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
            (JR/className (_rtsLayer :f_geographicMapCellPositionAreaBase))))
        (:jm_attemptBuild this _rtsPlayerLayerInterface _layerManager ((this :f_newUnconstructedRTSLayerInterfaceArray) _itemIndex) _itemIndex)))
    
(set jm_processStickyGameSpecific (fn jm_processStickyGameSpecific [this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index]
        (JR/className (this :f_logUtil))
        (:jm_setSelectedStickyItem this _item)
        (:jm_setSelectedStickyItemIndex this _index)
        (:jm_setStickyItemSelected this true)
        (set (this :f_stickyAssociatedRtsLayer) _associatedRtsLayer)
        (JR/className (:jm_getHashtable this))))
    
(set jm_attemptBuild (fn jm_attemptBuild [this _rtsPlayerLayerInterface _layerManager _layerInterface _itemIndex]
    (label jreturn
        (JR/className (this :f_logUtil))
        (if (nil? _layerInterface)
            (do
            (JR/className (this :f_logUtil))
            (return jreturn false)))
        (var _geographicMapCellPositionArea (_layerInterface :f_geographicMapCellPositionAreaBase))
        (var _list (:jm_getOccupyingGeographicMapCellPositionList _geographicMapCellPositionArea))
        (if (or (:jm_anyCellPositionWithDrop (DropCellPositionHistory/jm_getInstance) _list) (:jm_anyCellPositionWithDrop (WaypointCellPositionHistory/jm_getInstance) _list))
            (do
            (:jm_add _rtsPlayerLayerInterface (ErrorSound/jm_getInstance))
            (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
                (do
                (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_buildingCollisionGameNotificationEvent))))
            (return jreturn false)))
        (var _geographicMapCompositeInterface _layerManager)
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (var _raceTrackGeographicMapCellTypeFactory (:jm_getGeographicMapCellTypeFactory _geographicMapInterface))
        (var _geographicMapCellType nil)
        (do
            (var _index (:jm_size _list))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (set _geographicMapCellType (:jm_getCellTypeAt _geographicMapInterface (:jm_get _list _index)))
            (if (:jm_isPath _raceTrackGeographicMapCellTypeFactory _geographicMapCellType)
                (do
                (:jm_add _rtsPlayerLayerInterface (ErrorSound/jm_getInstance))
                (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
                    (do
                    (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_roadCollisionGameNotificationEvent))))
                (return jreturn false))))))
        (var _cost (:jm_getCost _layerInterface))
        (var _capital (:jm_getCapital _rtsPlayerLayerInterface))
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer "Trying to Build: ")
        (:jm_append _stringBuffer (:jm_getName _layerInterface))
        (:jm_append _stringBuffer " for: $")
        (:jm_appendint _stringBuffer _cost)
        (:jm_append _stringBuffer " with ")
        (:jm_appendint _stringBuffer (:jm_getTotalMoney _capital))
        (JR/className (this :f_logUtil))
        (if (<= _cost (:jm_getTotalMoney _capital))
            (do
            (:jm_construct _layerInterface _rtsPlayerLayerInterface)
            (set ((this :f_newUnconstructedRTSLayerInterfaceArray) _itemIndex) (CollidableDestroyableDamageableLayer/jm_getNullInstance))
            (:jm_removeMoney _capital _cost)
            (:jm_addList (WaypointCellPositionHistory/jm_getInstance) _list _layerInterface)
            (var _geographicMapCellPosition (:jm_getCellPositionAtXY _geographicMapInterface (:jm_getXP _layerInterface) (:jm_getYP _layerInterface)))
            (var _waypointLayer _layerInterface)
            (:jm_addWayPoint this _waypointLayer)
            (var _rtsPlayerGameInput (:jm_getPlayerGameInput _rtsPlayerLayerInterface))
            (:jm_setSelectedRTSLayer _rtsPlayerGameInput _layerInterface _geographicMapCellPosition)
            (var _advancedRTSPlayerLayerInterface _rtsPlayerLayerInterface)
            (JR/className (:jm_getAdvancedPlayerOwnedRTSLayers _advancedRTSPlayerLayerInterface))
            (:jm_append _layerManager _layerInterface)
            (var _waypointAvancedRTSGameLayer _waypointLayer)
            (:jm_add _rtsPlayerLayerInterface (JR/className (JR/className (:jm_getWaypointBehavior _waypointAvancedRTSGameLayer))))
            (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
                (do
                (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_newWaypointGameNotificationEvent))))
            (return jreturn true))
            (do
            (:jm_add _rtsPlayerLayerInterface (ErrorSound/jm_getInstance))
            (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
                (do
                (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_noMoneyGameNotificationEvent))))
            (return jreturn false))))))
    
(set jm_addWayPoint (fn jm_addWayPoint [this _layerInterface]
        (var _stickyAssociatedAdvandedRtsLayer (this :f_stickyAssociatedRtsLayer))
        (var _list (JR/className (:jm_getWaypointBehavior _stickyAssociatedAdvandedRtsLayer)))
        (:jm_destroyAndClear (RTSLayerUtil/jm_getInstance) _list)
        (:jm_add _list _layerInterface)
        (if (this :f_isPrimaryWaypointCreator)
            (do
            (:jm_setWaypointLayer (PrimaryWaypointHelper/jm_getInstance) _layerInterface)))
        (:jm_setRtsLayer (this :f_WAYPOINT_EVENT) _layerInterface)
        (:jm_fireEvent (WaypointEventHandlerFactory/jm_getInstance ((:jm_getGroupInterface _layerInterface) 0)) (this :f_WAYPOINT_EVENT))))

(set jproto (table/setproto @{:jm_setAllBinaryGameLayerManager jm_setAllBinaryGameLayerManager :jm_processAtPoint jm_processAtPoint :jm_processCellPosition jm_processCellPosition :jm_processStickyGameSpecific jm_processStickyGameSpecific :jm_attemptBuild jm_attemptBuild :jm_addWayPoint jm_addWayPoint} RTSFormInput/jproto))


