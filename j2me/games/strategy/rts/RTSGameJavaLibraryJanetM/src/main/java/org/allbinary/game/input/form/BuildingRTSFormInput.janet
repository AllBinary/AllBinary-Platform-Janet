# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
(defn- RTSGameStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/RTSGameStrings" "jm_getInstance" args))
(defn- BuildingSound/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/BuildingSound" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- BooleanFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/java/bool/BooleanFactory" "jm_getInstance" args))
(defn- LockedFeatureNotificationUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/system/security/licensing/LockedFeatureNotificationUtil" "jm_getInstance" args))
(defn- LockedUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/system/security/licensing/LockedUtil" "jm_getInstance" args))
(defn- GameNotificationEvent/jnew_5 [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent" "jnew_5" args))
(defn- GameNotificationEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" "jm_getInstance" args))
(defn- CollidableDestroyableDamageableLayer/jm_getNullInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" "jm_getNullInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- ErrorSound/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/ErrorSound" "jm_getInstance" args))
(defn- SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION" args))
(defn- DropCellPositionHistory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" "jm_getInstance" args))
(import ./RTSFormInput :as RTSFormInput)

# Java class BuildingRTSFormInput
(var jproto nil)
(var jnew_2 nil)
(var jm_setAllBinaryGameLayerManager nil)
(var jm_processGameSpecific nil)
(var jm_isPositionBlocked nil)
(var jm_isDemoLocked nil)
(var jm_buildFromMotionInput nil)
(var jm_attemptBuild nil)
(var jm_isBuildAttemptValid nil)
(var jm_add nil)
(var jm_isSurroundingCellsOffMap nil)

    
(set jnew_2 (fn jnew_2 [_groupInterface _isUnitProducer]
    (var this (table/setproto @{:jclass "BuildingRTSFormInput" :f_isUnitProducer false :f_buildOnPathGameNotificationEvent nil :f_spotTakenGameNotificationEvent nil :f_selectBuildSpotGameNotificationEvent nil :f_roadCollisionGameNotificationEvent nil :f_noMoneyGameNotificationEvent nil :f_buildingCollisionGameNotificationEvent nil :f_structureToCloseCollisionGameNotificationEvent nil :f_buildingGameNotificationEvent nil :f_mapEdgeGameNotificationEvent nil :f_dropCellPositionHistory nil} jproto))
    
    
    
    
    
    
    
    
    
    
    (put this :f_dropCellPositionHistory (DropCellPositionHistory/jm_getInstance))
        (JR/superInit this (RTSFormInput/jnew_1 _groupInterface))
        (set (this :f_isUnitProducer) _isUnitProducer)
        (var _smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
        (var _basicColorFactory (BasicColorFactory/jm_getInstance))
        (set (this :f_buildOnPathGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_BUILD_ON_PATH) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_PINK) ((BooleanFactory/jm_getInstance) :f_FALSE)))
        (set (this :f_spotTakenGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_SPOT_TAKEN) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_PINK) ((BooleanFactory/jm_getInstance) :f_FALSE)))
        (set (this :f_selectBuildSpotGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_SELECT_BUILD_SPOT) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_PINK) ((BooleanFactory/jm_getInstance) :f_FALSE)))
        (set (this :f_roadCollisionGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_ROAD_COLLISION) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_PINK) ((BooleanFactory/jm_getInstance) :f_FALSE)))
        (set (this :f_noMoneyGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_NO_MONEY) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_PINK) ((BooleanFactory/jm_getInstance) :f_FALSE)))
        (set (this :f_buildingCollisionGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_BUILDING_COLLISION) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_PINK) ((BooleanFactory/jm_getInstance) :f_FALSE)))
        (set (this :f_structureToCloseCollisionGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_STRUCTURE_TO_CLOSE) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_PINK) ((BooleanFactory/jm_getInstance) :f_FALSE)))
        (set (this :f_buildingGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_BUILDING) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_PINK) ((BooleanFactory/jm_getInstance) :f_FALSE)))
        (set (this :f_mapEdgeGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_MAP_EDGE) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_PINK) ((BooleanFactory/jm_getInstance) :f_FALSE)))
    this))
    
(set jm_setAllBinaryGameLayerManager (fn jm_setAllBinaryGameLayerManager [this _allBinaryGameLayerManager]
        ((get RTSFormInput/jproto :jm_setAllBinaryGameLayerManager) this _allBinaryGameLayerManager)
        (var _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (:jm_setBasicColorP (this :f_buildOnPathGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))
        (:jm_setBasicColorP (this :f_spotTakenGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))
        (:jm_setBasicColorP (this :f_selectBuildSpotGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))
        (:jm_setBasicColorP (this :f_roadCollisionGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))
        (:jm_setBasicColorP (this :f_noMoneyGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))
        (:jm_setBasicColorP (this :f_buildingCollisionGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))
        (:jm_setBasicColorP (this :f_structureToCloseCollisionGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))
        (:jm_setBasicColorP (this :f_buildingGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))
        (:jm_setBasicColorP (this :f_mapEdgeGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))))
    
(set jm_processGameSpecific (fn jm_processGameSpecific [this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _itemIndex]
        ((get RTSFormInput/jproto :jm_process) this _layerManager)
        (:jm_buildFromMotionInput this _rtsPlayerLayerInterface _layerManager _item _itemIndex)))
    
(set jm_isPositionBlocked (fn jm_isPositionBlocked [this]
    (label jreturn
        (return jreturn (:jm_isCellPositionWithDrop (this :f_dropCellPositionHistory) (:jm_getSelectedGeographicCellPosition this))))))
    
(set jm_isDemoLocked (fn jm_isDemoLocked [this _item]
    (label jreturn
        (var _factoryItem _item)
        (var _layerInterfaceFactoryInterface (:jm_getLayerInterfaceFactoryInterface _factoryItem))
        (if (and (:jm_isLocked (LockedUtil/jm_getInstance)) (:jm_isDemoLocked _layerInterfaceFactoryInterface))
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))
    
(set jm_buildFromMotionInput (fn jm_buildFromMotionInput [this _rtsPlayerLayerInterface _layerManager _item _itemIndex]
    (label jreturn
        (var _commonStrings (CommonStrings/jm_getInstance))
        (JR/className (this :f_logUtil))
        (if (nil? _layerManager)
            (do
            (error (JR/newException "RuntimeException"))))
        (var _geographicMapCompositeInterface _layerManager)
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (if (:jm_isDemoLocked this _item)
            (do
            (:jm_add _rtsPlayerLayerInterface (ErrorSound/jm_getInstance))
            (:jm_fireWithColor (LockedFeatureNotificationUtil/jm_getInstance) (:jm_getForegroundBasicColor _geographicMapInterface))
            (return jreturn)))
        (var _geographicMapCellPosition (:jm_getSelectedGeographicCellPosition this))
        (if (not= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (if (not (:jm_isPositionBlocked this))
                (do
                (var _geographicMapCellType (:jm_getCellTypeAt _geographicMapInterface _geographicMapCellPosition))
                (var _raceTrackGeographicMapCellTypeFactory (:jm_getGeographicMapCellTypeFactory _geographicMapInterface))
                (if (not (:jm_isPath _raceTrackGeographicMapCellTypeFactory _geographicMapCellType))
                    (do
                    (if (= ((this :f_newUnconstructedRTSLayerInterfaceArray) _itemIndex) (CollidableDestroyableDamageableLayer/jm_getNullInstance))
                        (do
                        (set ((this :f_newUnconstructedRTSLayerInterfaceArray) _itemIndex) (:jm_getInstance this _layerManager _item _geographicMapCellPosition)))
                        (do
                        (var _positionedLayer ((this :f_newUnconstructedRTSLayerInterfaceArray) _itemIndex))
                        (var _cellPoint (:jm_getPoint _geographicMapCellPosition))
                        (:jm_setPosition _positionedLayer (:jm_getX _cellPoint) (:jm_getY _cellPoint) (:jm_getZ _cellPoint))
                        (JR/className (_positionedLayer :f_geographicMapCellPositionAreaBase))))
                    (var _rtsLayer ((this :f_newUnconstructedRTSLayerInterfaceArray) _itemIndex))
                    (:jm_attemptBuild this _rtsPlayerLayerInterface _layerManager _rtsLayer _itemIndex))
                    (do
                    (:jm_add _rtsPlayerLayerInterface (ErrorSound/jm_getInstance))
                    (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
                        (do
                        (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_buildOnPathGameNotificationEvent)))))))
                (do
                (:jm_add _rtsPlayerLayerInterface (ErrorSound/jm_getInstance))
                (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
                    (do
                    (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_spotTakenGameNotificationEvent)))))))
            (do
            (:jm_add _rtsPlayerLayerInterface (ErrorSound/jm_getInstance))
            (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
                (do
                (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_selectBuildSpotGameNotificationEvent)))))))))
    
(set jm_attemptBuild (fn jm_attemptBuild [this _rtsPlayerLayerInterface _layerManager _layerInterface _itemIndex]
    (label jreturn
        (JR/className (this :f_logUtil))
        (var _geographicMapCellPositionArea (_layerInterface :f_geographicMapCellPositionAreaBase))
        (var _occupyList (:jm_getOccupyingGeographicMapCellPositionList _geographicMapCellPositionArea))
        (if (not (:jm_isBuildAttemptValid this _rtsPlayerLayerInterface _layerInterface))
            (do
            (return jreturn false)))
        (var _geographicMapCellType nil)
        (do
            (var _index (JR/i32 (- (:jm_size _occupyList) 1)))
            (while (>= _index 0)
                (do
            (var _geographicMapCompositeInterface _layerManager)
            (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
            (set _geographicMapCellType (:jm_getCellTypeAt _geographicMapInterface (:jm_get _occupyList _index)))
            (var _raceTrackGeographicMapCellTypeFactory (:jm_getGeographicMapCellTypeFactory _geographicMapInterface))
            (if (:jm_isPath _raceTrackGeographicMapCellTypeFactory _geographicMapCellType)
                (do
                (:jm_add _rtsPlayerLayerInterface (ErrorSound/jm_getInstance))
                (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
                    (do
                    (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_roadCollisionGameNotificationEvent))))
                (return jreturn false))))
                (do (set _index (JR/i32 (- _index 1))))))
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
            (:jm_add this _rtsPlayerLayerInterface _layerManager _layerInterface)
            (return jreturn true))
            (do
            (:jm_add _rtsPlayerLayerInterface (ErrorSound/jm_getInstance))
            (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
                (do
                (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_noMoneyGameNotificationEvent))))
            (return jreturn false))))))
    
(set jm_isBuildAttemptValid (fn jm_isBuildAttemptValid [this _rtsPlayerLayerInterface _layerInterface]
    (label jreturn
        (var _geographicMapCellPositionArea (_layerInterface :f_geographicMapCellPositionAreaBase))
        (var _occupyList (:jm_getOccupyingGeographicMapCellPositionList _geographicMapCellPositionArea))
        (if (:jm_anyCellPositionWithDrop (this :f_dropCellPositionHistory) _occupyList)
            (do
            (:jm_add _rtsPlayerLayerInterface (ErrorSound/jm_getInstance))
            (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
                (do
                (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_buildingCollisionGameNotificationEvent))))
            (return jreturn false)))
        (if (and (this :f_isUnitProducer) (:jm_anyCellPositionWithDrop (this :f_dropCellPositionHistory) (:jm_getSurroundingGeographicMapCellPositionList _geographicMapCellPositionArea)))
            (do
            (:jm_add _rtsPlayerLayerInterface (ErrorSound/jm_getInstance))
            (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
                (do
                (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_structureToCloseCollisionGameNotificationEvent))))
            (return jreturn false))
            (do
            (if (:jm_isSurroundingCellsOffMap this _layerInterface)
                (do
                (:jm_add _rtsPlayerLayerInterface (ErrorSound/jm_getInstance))
                (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
                    (do
                    (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_mapEdgeGameNotificationEvent))))
                (return jreturn false)))))
        (return jreturn true))))
    
(set jm_add (fn jm_add [this _rtsPlayerLayerInterface _layerManager _layerInterface]
        (var _geographicMapCellPositionArea (_layerInterface :f_geographicMapCellPositionAreaBase))
        (var _occupyList (:jm_getOccupyingGeographicMapCellPositionList _geographicMapCellPositionArea))
        (:jm_addAll (this :f_dropCellPositionHistory) _occupyList _layerInterface)
        (var _rtsPlayerGameInput (:jm_getPlayerGameInput _rtsPlayerLayerInterface))
        (:jm_setSelectedRTSLayer _rtsPlayerGameInput _layerInterface (:jm_getSelectedGeographicCellPosition this))
        (:jm_append _layerManager _layerInterface)
        (:jm_add _rtsPlayerLayerInterface (BuildingSound/jm_getInstance))
        (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
            (do
            (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_buildingGameNotificationEvent))))))
    
(set jm_isSurroundingCellsOffMap (fn jm_isSurroundingCellsOffMap [this _layerInterface]
    (label jreturn
        (var _geographicMapCellPositionArea (_layerInterface :f_geographicMapCellPositionAreaBase))
        (var _occupyList (:jm_getOccupyingGeographicMapCellPositionList _geographicMapCellPositionArea))
        (var _surroundList (:jm_getSurroundingGeographicMapCellPositionList _geographicMapCellPositionArea))
        (var _occupySize (:jm_size _occupyList))
        (var _surroundSize (:jm_size _surroundList))
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer "occupySize: ")
        (:jm_appendint _stringBuffer _occupySize)
        (:jm_append _stringBuffer " surroundSize: ")
        (:jm_appendint _stringBuffer _surroundSize)
        (:jm_append _stringBuffer " surroundList: ")
        (:jm_append _stringBuffer (:jm_toString_1 (StringUtil/jm_getInstance) _surroundList))
        (JR/className (this :f_logUtil))
        (var _isSurroundOffMap false)
        (if (and (= _occupySize 1) (not= _surroundSize 8))
            (do
            (set _isSurroundOffMap true))
            (if (and (= _occupySize 4) (not= _surroundSize 12))
            (do
            (set _isSurroundOffMap true))))
        (if (or (= _occupySize 0) _isSurroundOffMap)
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))

(set jproto (table/setproto @{:jm_setAllBinaryGameLayerManager jm_setAllBinaryGameLayerManager :jm_processGameSpecific jm_processGameSpecific :jm_isPositionBlocked jm_isPositionBlocked :jm_isDemoLocked jm_isDemoLocked :jm_buildFromMotionInput jm_buildFromMotionInput :jm_attemptBuild jm_attemptBuild :jm_isBuildAttemptValid jm_isBuildAttemptValid :jm_add jm_add :jm_isSurroundingCellsOffMap jm_isSurroundingCellsOffMap} RTSFormInput/jproto))


