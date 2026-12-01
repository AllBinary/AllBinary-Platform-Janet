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
# package org.allbinary.game.layer.building

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ExplosionBasicSound/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/ag/weapon/media/audio/ExplosionBasicSound" "jm_getInstance" args))
(defn- NullAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../../org/allbinary/animation/NullAnimationFactory" "jm_getFactoryInstance" args))
(defn- NullIndexedAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../../org/allbinary/animation/NullIndexedAnimationFactory" "jm_getFactoryInstance" args))
(defn- GroupFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/identification/GroupFactory" "jm_getInstance" args))
(defn- NullRTSFormInputFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/form/NullRTSFormInputFactory" "jm_getInstance" args))
(defn- VisibleCellPositionsSingleton/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/form/VisibleCellPositionsSingleton" "jm_getInstance" args))
(import ../../../../../org/allbinary/game/layer/AdvancedRTSGameLayer :as AdvancedRTSGameLayer)
(defn- AdvancedRTSProperties/jm_createPropertiesSimulated [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/AdvancedRTSProperties" "jm_createPropertiesSimulated" args))
(defn- CollidableRTSBehavior/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/CollidableRTSBehavior" "jnew_1" args))
(defn- RTSLayerUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/RTSLayerUtil" "jm_getInstance" args))
(defn- Waypoint/jnew_2 [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/waypoint/Waypoint" "jnew_2" args))
(defn- TileLayerPositionIntoViewPosition/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/game/view/TileLayerPositionIntoViewPosition" "jnew_0" args))
(defn- RectangleFactory/jstatic_SINGLETON [& args] (JR/call jfile "../../../../../org/allbinary/graphics/RectangleFactory" "jstatic_SINGLETON" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- DirectionFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/direction/DirectionFactory" "jm_getInstance" args))
(defn- Health/jstatic_NULL_HEALTH [& args] (JR/call jfile "../../../../../org/allbinary/game/health/Health" "jstatic_NULL_HEALTH" args))
(defn- NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/NullPathFindingLayer" "jstatic_NULL_PATH_FINDING_LAYER" args))
(defn- TrackingEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/tracking/TrackingEventHandler" "jm_getInstance" args))
(defn- SecondaryPlayerQueueFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory" "jm_getInstance" args))
(defn- SelectSound/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/SelectSound" "jm_getInstance" args))
(defn- GeographicMapDirectionUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapDirectionUtil" "jm_getInstance" args))
(defn- DropCellPositionHistory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(defn- BasicArrayListS/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListS" "jnew_1" args))
(defn- RemoteInfo/jstatic_REMOTE_INFO [& args] (JR/call jfile "../../../../../org/allbinary/game/multiplayer/layer/RemoteInfo" "jstatic_REMOTE_INFO" args))
(defn- SimulatedBuildingPropertiesFactory/jm_getInstance [& args] (JR/call jfile "./SimulatedBuildingPropertiesFactory" "jm_getInstance" args))
(defn- BuildingInfoHudPaintable/jm_getInstance [& args] (JR/call jfile "./BuildingInfoHudPaintable" "jm_getInstance" args))

# Java class BuildingLayer
(var jproto nil)
(var jnew_17 nil)
(var jm_createSimulated nil)
(var jm_initVisibility nil)
(var jm_construct nil)
(var jm_onMovement nil)
(var jm_processBuiltTick nil)
(var jm_calculateEfficiency nil)
(var jm_getCost nil)
(var jm_getDowngradeCost nil)
(var jm_getUpgradeCost nil)
(var jm_downgrade nil)
(var jm_upgrade nil)
(var jm_getBuildingLevelCost nil)
(var jm_setBuildingLevelCost nil)
(var jm_getProductivity nil)
(var jm_setProductivity nil)
(var jm_getEfficiency nil)
(var jm_setEfficiency nil)
(var jm_generateMoveOutOfBuildAreaPaths nil)
(var jm_getMoveOutOfBuildAreaPath nil)
(var jm_getEndGeographicMapCellPositionList nil)
(var jm_shouldHandleStartSameAsEnd nil)
(var jm_paint nil)
(var jm_damage nil)
(var jm_getDamage nil)
(var jm_addVisibility nil)
(var jm_removeVisibility nil)
(var jm_setDestroyed nil)
(var jm_createHudPaintable nil)
(var jm_getHudPaintable nil)
(var jm_getType nil)
(var jm_getStaticType nil)
(var jm_getRotationAnimationInterface nil)
(var jm_setFrame nil)

    
(set jm_createSimulated (fn jm_createSimulated []
    (label jreturn
        (var _nullAnimationInterfaceFactoryInterface (NullAnimationFactory/jm_getFactoryInstance))
        (var _nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory/jm_getFactoryInstance))
        (return jreturn (jnew_17 (RemoteInfo/jstatic_REMOTE_INFO) (SimulatedBuildingPropertiesFactory/jm_getInstance) (AdvancedRTSProperties/jm_createPropertiesSimulated) ((GroupFactory/jm_getInstance) :f_NULL_GROUP_ARRAY) ((StringUtil/jm_getInstance) :f_EMPTY_STRING) ((StringUtil/jm_getInstance) :f_EMPTY_STRING) (Health/jstatic_NULL_HEALTH) (NullRTSFormInputFactory/jm_getInstance) _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface _nullAnimationInterfaceFactoryInterface _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory/jm_getFactoryInstance) (RectangleFactory/jstatic_SINGLETON) 0 0)))))
    
(set jnew_17 (fn jnew_17 [_remoteInfo _buildingPropertiesFactory _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y]
    (var this (table/setproto @{:jclass "BuildingLayer" :f_buildingLevelCost 0 :f_productivity 0 :f_efficiency 0 :f_efficiencyPerLevel 0 :f_trackingEvent nil :f_damageFloaters nil :f_damageFloatersPaintableInterface nil :f_healthBar nil :f_pathsHashtable nil :f_local false :f_timeDelayHelper nil} jproto))
    
    
    
    
    
    
    
    
    
    
    (put this :f_timeDelayHelper (TimeDelayHelper/jnew_1 3000))
        (JR/superInit this (AdvancedRTSGameLayer/jnew_18 _remoteInfo (NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER) _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y (TileLayerPositionIntoViewPosition/jnew_0)))
        (:jm_setCollidableInferface this (CollidableRTSBehavior/jnew_1 true))
        (JR/className (:jm_getWaypointBehavior this))
        (set (this :f_damageFloaters) (:jm_getDamageFloaters _buildingPropertiesFactory this))
        (set (this :f_damageFloatersPaintableInterface) (_buildingPropertiesFactory :f_damageFloatersPaintableInterface))
        (set (this :f_healthBar) (:jm_getHealthBar _buildingPropertiesFactory this))
        (set (this :f_pathsHashtable) (:jm_getHashtable _buildingPropertiesFactory))
        (:jm_setMaxLevel this 30)
        (:jm_setProductivity this 1)
        (:jm_setEfficiency this (:jm_calculateEfficiency this))
        (set (this :f_efficiencyPerLevel) (:jm_getEfficiencyPerLevel _buildingPropertiesFactory this))
        (set (this :f_efficiency) (this :f_efficiencyPerLevel))
        (:jm_generateMoveOutOfBuildAreaPaths this)
        (set (this :f_trackingEvent) (:jm_getTrackingEvent _buildingPropertiesFactory this))
    this))
    
(set jm_initVisibility (fn jm_initVisibility [this _rtsPlayerLayerInterface]
        (var _advancedRTSPlayerLayerInterface _rtsPlayerLayerInterface)
        (if (:jm_isLocalPlayer _advancedRTSPlayerLayerInterface)
            (do
            (set (this :f_local) true)
            (:jm_addVisibility this))
            (do
            (set (this :f_local) false)))
        ((get AdvancedRTSGameLayer/jproto :jm_initVisibility) this _rtsPlayerLayerInterface)))
    
(set jm_construct (fn jm_construct [this _rtsPlayerLayerInterface]
        ((get AdvancedRTSGameLayer/jproto :jm_construct) this _rtsPlayerLayerInterface)
        (:jm_addListenerInterface (TrackingEventHandler/jm_getInstance) this)))
    
(set jm_onMovement (fn jm_onMovement [this _trackingEvent]
        (try
            (do
            (var _layerInterface (:jm_getLayerInterface _trackingEvent))
            (if (not= ((:jm_getGroupInterface _layerInterface) 0) ((:jm_getGroupInterface this) 0))
                (do
                (:jm_onMovementFound _layerInterface (this :f_trackingEvent)))))
            ([_e] (do
            (JR/className (this :f_logUtil)))))))
    
(set jm_processBuiltTick (fn jm_processBuiltTick [this _allBinaryLayerManager]
        (if (JR/className (:jm_getHealthInterface this))
            (do
            (:jm_setAnimationInterface this (this :f_destroyAnimationInterface))))
        (if (not (JR/className (:jm_getHealthInterface this)))
            (do
            (if (:jm_isReadyForExplosion this)
                (do
                (var _currentFrame (JR/className (this :f_destroyAnimationInterface)))
                (var _size (JR/i32 (- (JR/className (this :f_destroyAnimationInterface)) 1)))
                (if (and (= _currentFrame _size) (not (:jm_isTimeTNT (this :f_timeDelayHelper))))
                    (do
                    (if (not (JR/className (:jm_getHealthInterface this)))
                        (do
                        (:jm_setDestroyed this true))))
                    (do
                    (JR/className (this :f_destroyAnimationInterface)))))
                (do
                (:jm_setAnimationInterface this (this :f_destroyAnimationInterface))
                (:jm_add (SecondaryPlayerQueueFactory/jm_getInstance) (ExplosionBasicSound/jm_getInstance))
                (JR/className (this :f_shakeListener))
                (JR/className (this :f_vibration))
                (:jm_setStartTimeTNT (this :f_timeDelayHelper))
                (:jm_setReadyForExplosion this true))))
            (do
            ((get AdvancedRTSGameLayer/jproto :jm_processBuiltTick) this _allBinaryLayerManager)))
        (JR/className (this :f_indexedButShouldBeRotationAnimationInterface))))
    
(set jm_calculateEfficiency (fn jm_calculateEfficiency [this]
    (label jreturn
        (return jreturn (this :f_efficiencyPerLevel)))))
    
(set jm_getCost (fn jm_getCost [this]
    (label jreturn
        (var _total (:jm_getCostExponential (RTSLayerUtil/jm_getInstance) (JR/i32 (* (:jm_getLevel this) (:jm_getBuildingLevelCost this)))))
        (return jreturn (JR/i32 _total)))))
    
(set jm_getDowngradeCost (fn jm_getDowngradeCost [this]
    (label jreturn
        (var _downgradeCost (:jm_getCostExponential (RTSLayerUtil/jm_getInstance) (JR/i32 (* (JR/i32 (- (:jm_getLevel this) 1)) (:jm_getBuildingLevelCost this)))))
        (JR/className (this :f_logUtil))
        (return jreturn (JR/idiv (JR/i32 (* (JR/i32 _downgradeCost) 9)) 10)))))
    
(set jm_getUpgradeCost (fn jm_getUpgradeCost [this]
    (label jreturn
        (var _upgradeCost (:jm_getCostExponential (RTSLayerUtil/jm_getInstance) (JR/i32 (* (JR/i32 (+ (:jm_getLevel this) 1)) (:jm_getBuildingLevelCost this)))))
        (return jreturn (JR/i32 _upgradeCost)))))
    
(set jm_downgrade (fn jm_downgrade [this]
        ((get AdvancedRTSGameLayer/jproto :jm_downgrade) this)
        (:jm_setProductivity this (JR/i32 (- (:jm_getProductivity this) 1)))
        (:jm_setEfficiency this (JR/i32 (- (:jm_getEfficiency this) (:jm_calculateEfficiency this))))
        (JR/className (:jm_getHealthInterface this))))
    
(set jm_upgrade (fn jm_upgrade [this]
        ((get AdvancedRTSGameLayer/jproto :jm_upgrade) this)
        (:jm_setProductivity this (JR/i32 (+ (:jm_getProductivity this) 1)))
        (:jm_setEfficiency this (JR/i32 (+ (:jm_getEfficiency this) (:jm_calculateEfficiency this))))
        (JR/className (:jm_getHealthInterface this))))
    
(set jm_getBuildingLevelCost (fn jm_getBuildingLevelCost [this]
    (label jreturn
        (return jreturn (this :f_buildingLevelCost)))))
    
(set jm_setBuildingLevelCost (fn jm_setBuildingLevelCost [this _buildingLevelCost]
        (set (this :f_buildingLevelCost) _buildingLevelCost)))
    
(set jm_getProductivity (fn jm_getProductivity [this]
    (label jreturn
        (return jreturn (this :f_productivity)))))
    
(set jm_setProductivity (fn jm_setProductivity [this _productivity]
        (set (this :f_productivity) _productivity)))
    
(set jm_getEfficiency (fn jm_getEfficiency [this]
    (label jreturn
        (return jreturn (this :f_efficiency)))))
    
(set jm_setEfficiency (fn jm_setEfficiency [this _efficiency]
        (set (this :f_efficiency) _efficiency)))
    
(set jm_generateMoveOutOfBuildAreaPaths (fn jm_generateMoveOutOfBuildAreaPaths [this]
        (var _occupyList (JR/className (this :f_geographicMapCellPositionAreaBase)))
        (var _surroundList (JR/className (this :f_geographicMapCellPositionAreaBase)))
        (var _NO_DIRECTION ((DirectionFactory/jm_getInstance) :f_NO_DIRECTION))
        (var _geographicMapDirectionUtil (GeographicMapDirectionUtil/jm_getInstance))
        (var _pathsList nil)
        (var _occupyGeographicMapCellPosition nil)
        (var _surroundGeographicMapCellPosition nil)
        (var _list nil)
        (do
            (var _index2 (JR/i32 (- (:jm_size _occupyList) 1)))
            (while (>= _index2 0)
                (do
            (set _pathsList (BasicArrayListD/jnew_0))
            (set _occupyGeographicMapCellPosition (:jm_get _occupyList _index2))
            (do
                (var _index (JR/i32 (- (:jm_size _surroundList) 1)))
                (while (>= _index 0)
                    (do
                (set _surroundGeographicMapCellPosition (:jm_get _surroundList _index))
                (if (not= (:jm_getEightDirectionFromCellPositionToAdjacentCellPosition _geographicMapDirectionUtil _surroundGeographicMapCellPosition _occupyGeographicMapCellPosition) _NO_DIRECTION)
                    (do
                    (set _list (BasicArrayListS/jnew_1 1))
                    (:jm_add _list _surroundGeographicMapCellPosition)
                    (:jm_add _pathsList _list))))
                    (do (set _index (JR/i32 (- _index 1))))))
            (:jm_put (this :f_pathsHashtable) _occupyGeographicMapCellPosition _pathsList))
                (do (set _index2 (JR/i32 (- _index2 1))))))))
    
(set jm_getMoveOutOfBuildAreaPath (fn jm_getMoveOutOfBuildAreaPath [this _geographicMapCellPosition]
    (label jreturn
        (var _pathsList (:jm_get (this :f_pathsHashtable) _geographicMapCellPosition))
        (return jreturn _pathsList))))
    
(set jm_getEndGeographicMapCellPositionList (fn jm_getEndGeographicMapCellPositionList [this]
    (label jreturn
        (return jreturn (JR/className (this :f_geographicMapCellPositionAreaBase))))))
    
(set jm_shouldHandleStartSameAsEnd (fn jm_shouldHandleStartSameAsEnd [this]
    (label jreturn
        (return jreturn false))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (if (:jm_isVisible this)
            (do
            ((get AdvancedRTSGameLayer/jproto :jm_paint) this _graphics)
            (:jm_paint (this :f_damageFloatersPaintableInterface) _graphics)
            (:jm_paint (this :f_healthBar) _graphics)))))
    
(set jm_damage (fn jm_damage [this _damage _damageType]
        ((get AdvancedRTSGameLayer/jproto :jm_damage) this _damage _damageType)
        (:jm_add (this :f_damageFloaters) _damage)
        (if (> _damage 0)
            (do
            (JR/className (:jm_getHealthInterface this))))))
    
(set jm_getDamage (fn jm_getDamage [this _damageType]
    (label jreturn
        (return jreturn 0))))
    
(set jm_addVisibility (fn jm_addVisibility [this]
        (var _geographicMapCellPositionArea (this :f_geographicMapCellPositionAreaBase))
        (var _occupyList (:jm_getOccupyingGeographicMapCellPositionList _geographicMapCellPositionArea))
        (:jm_addStationaryCellPositions (VisibleCellPositionsSingleton/jm_getInstance) _occupyList)
        (var _surroundList (:jm_getSurroundingGeographicMapCellPositionList _geographicMapCellPositionArea))
        (:jm_addStationaryCellPositions (VisibleCellPositionsSingleton/jm_getInstance) _surroundList)))
    
(set jm_removeVisibility (fn jm_removeVisibility [this]
        (var _occupyList (JR/className (this :f_geographicMapCellPositionAreaBase)))
        (:jm_removeStationaryCellPositions (VisibleCellPositionsSingleton/jm_getInstance) _occupyList)
        (var _surroundList (JR/className (this :f_geographicMapCellPositionAreaBase)))
        (:jm_removeStationaryCellPositions (VisibleCellPositionsSingleton/jm_getInstance) _surroundList)))
    
(set jm_setDestroyed (fn jm_setDestroyed [this _destroyed]
        ((get AdvancedRTSGameLayer/jproto :jm_setDestroyed) this _destroyed)
        (if (:jm_isDestroyed this)
            (do
            (:jm_removeAll (DropCellPositionHistory/jm_getInstance) this)
            (:jm_removeListener (TrackingEventHandler/jm_getInstance) this)
            (if (this :f_local)
                (do
                (:jm_removeVisibility this)))
            (if (not (JR/className (:jm_getHealthInterface this)))
                (do
                (var _damage (JR/className (:jm_getHealthInterface this)))
                (if (> _damage 10)
                    (do
                    (:jm_add (SecondaryPlayerQueueFactory/jm_getInstance) (ExplosionBasicSound/jm_getInstance))
                    (if (< _damage 100)
                        (do
                        (JR/className (this :f_shakeListener))
                        (JR/className (this :f_vibration)))
                        (if (< _damage 1000)
                        (do
                        (JR/className (this :f_shakeListener))
                        (JR/className (this :f_vibration)))
                        (if (< _damage 3000)
                        (do
                        (JR/className (this :f_shakeListener))
                        (JR/className (this :f_vibration))))))))))))))
    
(set jm_createHudPaintable (fn jm_createHudPaintable [this]
    (label jreturn
        (var _buildingInfoHudPaintable (BuildingInfoHudPaintable/jm_getInstance))
        (:jm_setBasicColorP _buildingInfoHudPaintable (JR/className (this :f_allBinaryGameLayerManagerP)))
        (:jm_setRtsLayer _buildingInfoHudPaintable this)
        (return jreturn _buildingInfoHudPaintable))))
    
(set jm_getHudPaintable (fn jm_getHudPaintable [this]
    (label jreturn
        (var _buildingInfoHudPaintable (BuildingInfoHudPaintable/jm_getInstance))
        (return jreturn _buildingInfoHudPaintable))))
    
(set jm_getType (fn jm_getType [this]
    (label jreturn
        (return jreturn (jm_getStaticType)))))
    
(set jm_getStaticType (fn jm_getStaticType []
    (label jreturn
        (return jreturn 2))))
    
(set jm_getRotationAnimationInterface (fn jm_getRotationAnimationInterface [this]
    (label jreturn
        (return jreturn ((get AdvancedRTSGameLayer/jproto :jm_getRotationAnimationInterface) this)))))
    
(set jm_setFrame (fn jm_setFrame [this _index]
        ((get AdvancedRTSGameLayer/jproto :jm_setFrame) this _index)))

(set jproto (table/setproto @{:jm_initVisibility jm_initVisibility :jm_construct jm_construct :jm_onMovement jm_onMovement :jm_processBuiltTick jm_processBuiltTick :jm_calculateEfficiency jm_calculateEfficiency :jm_getCost jm_getCost :jm_getDowngradeCost jm_getDowngradeCost :jm_getUpgradeCost jm_getUpgradeCost :jm_downgrade jm_downgrade :jm_upgrade jm_upgrade :jm_getBuildingLevelCost jm_getBuildingLevelCost :jm_setBuildingLevelCost jm_setBuildingLevelCost :jm_getProductivity jm_getProductivity :jm_setProductivity jm_setProductivity :jm_getEfficiency jm_getEfficiency :jm_setEfficiency jm_setEfficiency :jm_generateMoveOutOfBuildAreaPaths jm_generateMoveOutOfBuildAreaPaths :jm_getMoveOutOfBuildAreaPath jm_getMoveOutOfBuildAreaPath :jm_getEndGeographicMapCellPositionList jm_getEndGeographicMapCellPositionList :jm_shouldHandleStartSameAsEnd jm_shouldHandleStartSameAsEnd :jm_paint jm_paint :jm_damage jm_damage :jm_getDamage jm_getDamage :jm_addVisibility jm_addVisibility :jm_removeVisibility jm_removeVisibility :jm_setDestroyed jm_setDestroyed :jm_createHudPaintable jm_createHudPaintable :jm_getHudPaintable jm_getHudPaintable :jm_getType jm_getType :jm_getRotationAnimationInterface jm_getRotationAnimationInterface :jm_setFrame jm_setFrame} AdvancedRTSGameLayer/jproto))


