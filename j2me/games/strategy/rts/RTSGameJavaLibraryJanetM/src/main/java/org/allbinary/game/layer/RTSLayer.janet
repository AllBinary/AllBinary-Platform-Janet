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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer :as MultiPlayerGameLayer)
(defn- NullAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/NullAnimationFactory" "jm_getFactoryInstance" args))
(defn- NullIndexedAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/NullIndexedAnimationFactory" "jm_getFactoryInstance" args))
(defn- DestroyedLayerProcessor/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/combat/destroy/DestroyedLayerProcessor" "jm_getInstance" args))
(defn- Health/jstatic_NULL_HEALTH [& args] (JR/call jfile "../../../../org/allbinary/game/health/Health" "jstatic_NULL_HEALTH" args))
(defn- GroupFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/identification/GroupFactory" "jm_getInstance" args))
(defn- GameInputProcessorUtil/jm_init [& args] (JR/call jfile "../../../../org/allbinary/game/input/GameInputProcessorUtil" "jm_init" args))
(defn- InputFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/input/InputFactory" "jm_getInstance" args))
(defn- NullRTSFormInputFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/input/form/NullRTSFormInputFactory" "jm_getInstance" args))
(defn- Waypoint2LogHelper/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/waypoint/Waypoint2LogHelper" "jm_getInstance" args))
(defn- WaypointLogHelper/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/waypoint/WaypointLogHelper" "jm_getInstance" args))
(defn- WaypointRunnableLogHelper/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/waypoint/WaypointRunnableLogHelper" "jm_getInstance" args))
(defn- TileLayerPositionIntoViewPosition/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/game/view/TileLayerPositionIntoViewPosition" "jnew_0" args))
(defn- RectangleFactory/jstatic_SINGLETON [& args] (JR/call jfile "../../../../org/allbinary/graphics/RectangleFactory" "jstatic_SINGLETON" args))
(defn- ScrollSelectionForm/jm_getNullScrollSelectionForm [& args] (JR/call jfile "../../../../org/allbinary/graphics/form/ScrollSelectionForm" "jm_getNullScrollSelectionForm" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(defn- ViewPositionEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/view/event/ViewPositionEventHandler" "jm_getInstance" args))
(defn- RemoteInfo/jstatic_REMOTE_INFO [& args] (JR/call jfile "../../../../org/allbinary/game/multiplayer/layer/RemoteInfo" "jstatic_REMOTE_INFO" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- LayerDistanceUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/math/LayerDistanceUtil" "jm_getInstance" args))
(defn- RTSLayer2LogHelper/jm_getInstance [& args] (JR/call jfile "./RTSLayer2LogHelper" "jm_getInstance" args))
(defn- GeographicMapCellPositionArea/jnew_1 [& args] (JR/call jfile "./GeographicMapCellPositionArea" "jnew_1" args))
(defn- RTSLayerUtil/jm_getInstance [& args] (JR/call jfile "./RTSLayerUtil" "jm_getInstance" args))

# Java class RTSLayer
(var jproto nil)
(var jcell_id :jnone)
(var jstatic_id nil)
(var jsetstatic_id nil)
(var jcell_MAIN_INDEX :jnone)
(var jstatic_MAIN_INDEX nil)
(var jsetstatic_MAIN_INDEX nil)
(var jcell_SECONDARY_INDEX :jnone)
(var jstatic_SECONDARY_INDEX nil)
(var jsetstatic_SECONDARY_INDEX nil)
(var jnew_16 nil)
(var jm_createSimulatedInstance nil)
(var jm_setAllBinaryGameLayerManager nil)
(var jm_updateWaypointBehavior nil)
(var jm_construct nil)
(var jm_select nil)
(var jm_deselect nil)
(var jm_setSelected nil)
(var jm_isSelected nil)
(var jm_getPercentComplete nil)
(var jm_getScrollSelectionForm nil)
(var jm_initInputProcessors nil)
(var jm_processBuiltTick nil)
(var jm_processTick nil)
(var jm_processInput nil)
(var jm_reload nil)
(var jm_onMovement nil)
(var jm_onMovementFound nil)
(var jm_paint nil)
(var jm_damage nil)
(var jm_getSourceId nil)
(var jm_downgrade nil)
(var jm_upgrade nil)
(var jm_isCompleted nil)
(var jm_build nil)
(var jm_isSelfUpgradeable nil)
(var jm_getCost nil)
(var jm_getDowngradeCost nil)
(var jm_getUpgradeCost nil)
(var jm_isUpgradeable nil)
(var jm_isDowngradeable nil)
(var jm_getLevel nil)
(var jm_setLevel nil)
(var jm_getVerticleBuildAnimationInterface nil)
(var jm_getAnimationInterface nil)
(var jm_setAnimationInterface nil)
(var jm_setTarget nil)
(var jm_createHudPaintable nil)
(var jm_getHudPaintable nil)
(var jm_getMaxLevel nil)
(var jm_setMaxLevel nil)
(var jm_getHealthInterface nil)
(var jm_setHealthInterface nil)
(var jm_getRTSFormInput nil)
(var jm_isDestroyed nil)
(var jm_setDestroyed nil)
(var jm_getEndGeographicMapCellPositionList nil)
(var jm_getGeographicMapCellPositionArea nil)
(var jm_shouldHandleStartSameAsEnd nil)
(var jm_handleCost nil)
(var jm_getWaypointBehavior nil)
(var jm_getParentLayer nil)
(var jm_getRTSLayer2LogHelper nil)
(var jm_getWaypointLogHelper nil)
(var jm_getWaypoint2LogHelper nil)
(var jm_getWaypointRunnableLogHelper nil)
(var jm_shouldAddWaypointFromBuilding nil)
(var jm_getCaptionAnimationHelper nil)
(var jm_isShowMoreCaptionStates nil)
(var jm_init nil)
(var jm_getCurrentGeographicMapCellPosition nil)
(var jm_getTopLeftGeographicMapCellPosition nil)
(var jm_getMoveOutOfBuildAreaPath nil)
(var jm_setClosestGeographicMapCellHistory nil)
(var jm_teleportTo nil)
(var jm_setLoad nil)
(var jm_getSurroundingGeographicMapCellPositionList nil)
(var jm_trackTo nil)
(var jm_trackToDXY nil)
(var jm_isWaypointListEmptyOrOnlyTargets nil)
(var jm_getTrackingEvent nil)
(var jm_buildingChase nil)
(var jm_allStop nil)
(var jm_getMinStaticType nil)
(var jm_getMaxStaticType nil)
(var jm_isRTSLayer nil)
(var jm_implmentsTickableInterface nil)
(var jm_implmentsGameInputInterface nil)
(var jm_getRootName nil)
(var jm_getRotationAnimationInterface nil)
(var jm_setFrame nil)
(var jm_setRotationAnimationInterface nil)

(set jstatic_id (fn jstatic_id []
  (when (= jcell_id :jnone) (set jcell_id 0))
  jcell_id))
(set jsetstatic_id (fn jsetstatic_id [value] (set jcell_id value)))

(set jstatic_MAIN_INDEX (fn jstatic_MAIN_INDEX []
  (when (= jcell_MAIN_INDEX :jnone) (set jcell_MAIN_INDEX 0))
  jcell_MAIN_INDEX))
(set jsetstatic_MAIN_INDEX (fn jsetstatic_MAIN_INDEX [value] (set jcell_MAIN_INDEX value)))

(set jstatic_SECONDARY_INDEX (fn jstatic_SECONDARY_INDEX []
  (when (= jcell_SECONDARY_INDEX :jnone) (set jcell_SECONDARY_INDEX 1))
  jcell_SECONDARY_INDEX))
(set jsetstatic_SECONDARY_INDEX (fn jsetstatic_SECONDARY_INDEX [value] (set jcell_SECONDARY_INDEX value)))

    
(set jm_createSimulatedInstance (fn jm_createSimulatedInstance [_remoteInfo]
    (label jreturn
        (var _nullAnimationInterfaceFactoryInterface (NullAnimationFactory/jm_getFactoryInstance))
        (var _nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory/jm_getFactoryInstance))
        (return jreturn (jnew_16 (RemoteInfo/jstatic_REMOTE_INFO) ((GroupFactory/jm_getInstance) :f_NULL_GROUP_ARRAY) ((StringUtil/jm_getInstance) :f_EMPTY_STRING) ((StringUtil/jm_getInstance) :f_EMPTY_STRING) (Health/jstatic_NULL_HEALTH) (NullRTSFormInputFactory/jm_getInstance) _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface _nullAnimationInterfaceFactoryInterface _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory/jm_getFactoryInstance) (RectangleFactory/jstatic_SINGLETON) 0 0 (TileLayerPositionIntoViewPosition/jnew_0))))))
    
(set jnew_16 (fn jnew_16 [_remoteInfo _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition]
    (var this (table/setproto @{:jclass "RTSLayer" :f_debug false :f_showMoreCaptionStates false :f_inputProcessorArray nil :f_rtsLayer2LogHelper nil :f_waypointLogHelperP nil :f_waypoint2LogHelperP nil :f_waypointRunnableLogHelperP nil :f_rtsFormInput nil :f_verticleBuildAnimationInterface nil :f_rangeAnimation nil :f_initRangeAnimation nil :f_sensorRangeAnimation nil :f_initSensorRangeAnimation nil :f_baseAnimationInterface nil :f_buildFrameTimeHelper nil :f_buildAnimationInterface nil :f_animationInterface nil :f_initAnimationInterface nil :f_indexedButShouldBeRotationAnimationInterface nil :f_emptyAnimationInterface nil :f_destroyAnimationInterface nil :f_fireTimeHelper nil :f_rootName nil :f_hashtable nil :f_BUILD_VALUE 0 :f_geographicMapCellPositionAreaBase nil :f_healthInterface nil :f_level 0 :f_maxLevel 0 :f_hackVerticleBuild 0 :f_slightAngle 0 :f_percentCompleteP 0 :f_destroyed false :f_selected false :f_rtsLayerUtil nil :f_layerDistanceUtil nil} jproto))
    (put this :f_debug true)
    (put this :f_showMoreCaptionStates (this :f_debug))
    (put this :f_inputProcessorArray (array/new-filled ((InputFactory/jm_getInstance) :f_MAX) nil))
    (put this :f_rtsLayer2LogHelper (RTSLayer2LogHelper/jm_getInstance))
    (put this :f_waypointLogHelperP (WaypointLogHelper/jm_getInstance))
    (put this :f_waypoint2LogHelperP (Waypoint2LogHelper/jm_getInstance))
    (put this :f_waypointRunnableLogHelperP (WaypointRunnableLogHelper/jm_getInstance))
    
    
    
    
    
    
    
    (put this :f_buildFrameTimeHelper (TimeDelayHelper/jnew_1 50))
    
    
    
    
    
    
    (put this :f_fireTimeHelper (TimeDelayHelper/jnew_1 700))
    
    (put this :f_hashtable (:jm_createHashtable (StdUtil/jm_getInstance)))
    (put this :f_BUILD_VALUE 63)
    
    (put this :f_healthInterface (Health/jstatic_NULL_HEALTH))
    (put this :f_level 1)
    (put this :f_maxLevel 1)
    (put this :f_hackVerticleBuild (this :f_BUILD_VALUE))
    (put this :f_slightAngle 0)
    
    (put this :f_destroyed false)
    (put this :f_selected false)
    (put this :f_rtsLayerUtil (RTSLayerUtil/jm_getInstance))
    (put this :f_layerDistanceUtil (LayerDistanceUtil/jm_getInstance))
        (JR/superInit this (MultiPlayerGameLayer/jnew_5 _remoteInfo _groupInterface _name _rectangle _viewPosition))
        (:jm_initInputProcessors this)
        (set (this :f_rootName) _rootName)
        (set (this :f_healthInterface) _healthInterface)
        (set (this :f_rtsFormInput) _rtsFormInput)
        (:jm_setPosition this _x _y (this :f_z))
        (set (this :f_verticleBuildAnimationInterface) (:jm_getInstance _verticleBuildAnimationInterfaceFactoryInterface 0))
        (set (this :f_buildAnimationInterface) (:jm_getInstance _buildAnimationInterfaceFactoryInterface 0))
        (set (this :f_baseAnimationInterface) (:jm_getInstance _baseAnimationInterfaceFactoryInterface 0))
        (set (this :f_emptyAnimationInterface) (:jm_getInstance _emptyAnimationInterfaceFactoryInterface 0))
        (set (this :f_indexedButShouldBeRotationAnimationInterface) (:jm_getInstance _animationInterfaceFactoryInterface 0))
        (set (this :f_initAnimationInterface) (this :f_indexedButShouldBeRotationAnimationInterface))
        (set (this :f_destroyAnimationInterface) (:jm_getInstanceAnimation _proceduralAnimationInterfaceFactoryInterface (this :f_indexedButShouldBeRotationAnimationInterface)))
        (var _animation (JR/className (NullAnimationFactory/jm_getFactoryInstance)))
        (set (this :f_rangeAnimation) _animation)
        (set (this :f_initRangeAnimation) _animation)
        (set (this :f_sensorRangeAnimation) _animation)
        (set (this :f_initSensorRangeAnimation) _animation)
        (set (this :f_animationInterface) (this :f_initAnimationInterface))
        (set (this :f_geographicMapCellPositionAreaBase) (GeographicMapCellPositionArea/jnew_1 this))
    this))
    
(set jm_setAllBinaryGameLayerManager (fn jm_setAllBinaryGameLayerManager [this _allBinaryGameLayerManager]
        ((get MultiPlayerGameLayer/jproto :jm_setAllBinaryGameLayerManager) this _allBinaryGameLayerManager)
        (var _geographicMapCompositeInterface (this :f_allBinaryGameLayerManagerP))
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (var _tiledLayer (:jm_getAllBinaryTiledLayer _geographicMapInterface))
        (var _viewPosition2 (:jm_getViewPosition this))
        (:jm_setTiledLayer _viewPosition2 _tiledLayer)
        (:jm_updateWaypointBehavior this _geographicMapInterface)))
    
(set jm_updateWaypointBehavior (fn jm_updateWaypointBehavior [this _geographicMapInterface]
        (:jm_update (this :f_geographicMapCellPositionAreaBase) _geographicMapInterface)))
    
(set jm_construct (fn jm_construct [this _rtsPlayerLayerInterface]
        (:jm_addListener (ViewPositionEventHandler/jm_getInstance) this)
        (set (this :f_animationInterface) (this :f_buildAnimationInterface))
        (set (this :f_hackVerticleBuild) 0)))
    
(set jm_select (fn jm_select [this]
        (set (this :f_rangeAnimation) (this :f_initRangeAnimation))
        (set (this :f_sensorRangeAnimation) (this :f_initSensorRangeAnimation))
        (:jm_setSelected this true)))
    
(set jm_deselect (fn jm_deselect [this]
        (var _animation (JR/className (NullAnimationFactory/jm_getFactoryInstance)))
        (set (this :f_rangeAnimation) _animation)
        (set (this :f_sensorRangeAnimation) _animation)
        (:jm_setSelected this false)))
    
(set jm_setSelected (fn jm_setSelected [this _selected]
        (set (this :f_selected) _selected)))
    
(set jm_isSelected (fn jm_isSelected [this]
    (label jreturn
        (return jreturn (this :f_selected)))))
    
(set jm_getPercentComplete (fn jm_getPercentComplete [this]
    (label jreturn
        (return jreturn (this :f_percentCompleteP)))))
    
(set jm_getScrollSelectionForm (fn jm_getScrollSelectionForm [this]
    (label jreturn
        (return jreturn (ScrollSelectionForm/jm_getNullScrollSelectionForm)))))
    
(set jm_initInputProcessors (fn jm_initInputProcessors [this]
        (GameInputProcessorUtil/jm_init (this :f_inputProcessorArray))))
    
(set jm_processBuiltTick (fn jm_processBuiltTick [this _allBinaryLayerManager]
        (set (this :f_animationInterface) (this :f_indexedButShouldBeRotationAnimationInterface))))
    
(set jm_processTick (fn jm_processTick [this _allBinaryLayerManager]
        (try
            (do
            (if (:jm_isCompleted this)
                (do
                (:jm_processBuiltTick this _allBinaryLayerManager))
                (do
                (:jm_build this))))
            ([_e] (do
            (JR/className (this :f_logUtil)))))))
    
(set jm_processInput (fn jm_processInput [this _layerManager]
    nil))
    
(set jm_reload (fn jm_reload [this]
    nil))
    
(set jm_onMovement (fn jm_onMovement [this _trackingEvent]
    nil))
    
(set jm_onMovementFound (fn jm_onMovementFound [this _trackingEvent]
    nil))
    
(set jm_paint (fn jm_paint [this _graphics]
        ((get MultiPlayerGameLayer/jproto :jm_paintFirst) this _graphics)
        (var _viewPosition (:jm_getViewPosition this))
        (var _viewX (:jm_getX _viewPosition))
        (var _viewY (:jm_getY _viewPosition))
        (:jm_paintXY (:jm_getAnimationInterface this) _graphics _viewX _viewY)))
    
(set jm_damage (fn jm_damage [this _damage _damageType]
    nil))
    
(set jm_getSourceId (fn jm_getSourceId [this]
    (label jreturn
        (return jreturn (jstatic_id)))))
    
(set jm_downgrade (fn jm_downgrade [this]
        (:jm_downgrade (this :f_rtsLayerUtil) this)))
    
(set jm_upgrade (fn jm_upgrade [this]
        (:jm_upgrade (this :f_rtsLayerUtil) this)))
    
(set jm_isCompleted (fn jm_isCompleted [this]
    (label jreturn
        (if (< (this :f_hackVerticleBuild) (this :f_BUILD_VALUE))
            (do
            (return jreturn false))
            (do
            (return jreturn true))))))
    
(set jm_build (fn jm_build [this]
        (if (:jm_isTimeTNT (this :f_buildFrameTimeHelper))
            (do
            (set (this :f_animationInterface) (this :f_buildAnimationInterface))
            (:jm_nextFrame (this :f_verticleBuildAnimationInterface))
            (set (this :f_hackVerticleBuild) (JR/i32 (+ (this :f_hackVerticleBuild) 1)))))
        (set (this :f_percentCompleteP) (JR/idiv (JR/i32 (* 100 (this :f_hackVerticleBuild))) (this :f_BUILD_VALUE)))
        (:jm_updateInfo (:jm_getHudPaintable this))))
    
(set jm_isSelfUpgradeable (fn jm_isSelfUpgradeable [this]
    (label jreturn
        (return jreturn true))))
    
(set jm_getCost (fn jm_getCost [this]
    (label jreturn
        (return jreturn (:jm_getCost (this :f_rtsLayerUtil) this)))))
    
(set jm_getDowngradeCost (fn jm_getDowngradeCost [this]
    (label jreturn
        (return jreturn (:jm_getDowngradeCost (this :f_rtsLayerUtil) this)))))
    
(set jm_getUpgradeCost (fn jm_getUpgradeCost [this]
    (label jreturn
        (return jreturn (:jm_getUpgradeCost (this :f_rtsLayerUtil) this)))))
    
(set jm_isUpgradeable (fn jm_isUpgradeable [this]
    (label jreturn
        (if (< (:jm_getLevel this) (:jm_getMaxLevel this))
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))
    
(set jm_isDowngradeable (fn jm_isDowngradeable [this]
    (label jreturn
        (if (> (:jm_getLevel this) 1)
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))
    
(set jm_getLevel (fn jm_getLevel [this]
    (label jreturn
        (return jreturn (this :f_level)))))
    
(set jm_setLevel (fn jm_setLevel [this _level]
        (set (this :f_level) _level)))
    
(set jm_getVerticleBuildAnimationInterface (fn jm_getVerticleBuildAnimationInterface [this]
    (label jreturn
        (return jreturn (this :f_verticleBuildAnimationInterface)))))
    
(set jm_getAnimationInterface (fn jm_getAnimationInterface [this]
    (label jreturn
        (return jreturn (this :f_animationInterface)))))
    
(set jm_setAnimationInterface (fn jm_setAnimationInterface [this _animationInterface]
        (set (this :f_animationInterface) _animationInterface)))
    
(set jm_setTarget (fn jm_setTarget [this _targetGameLayer]
        (var _anotherTargetDistance (:jm_getDistance (this :f_layerDistanceUtil) this _targetGameLayer))
        (var _waypointBehaviorBase (:jm_getWaypointBehavior this))
        (:jm_setTargetWithDistance _waypointBehaviorBase _targetGameLayer _anotherTargetDistance)))
    
(set jm_createHudPaintable (fn jm_createHudPaintable [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getHudPaintable (fn jm_getHudPaintable [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getMaxLevel (fn jm_getMaxLevel [this]
    (label jreturn
        (return jreturn (this :f_maxLevel)))))
    
(set jm_setMaxLevel (fn jm_setMaxLevel [this _maxLevel]
        (set (this :f_maxLevel) _maxLevel)))
    
(set jm_getHealthInterface (fn jm_getHealthInterface [this]
    (label jreturn
        (return jreturn (this :f_healthInterface)))))
    
(set jm_setHealthInterface (fn jm_setHealthInterface [this _healthInterface]
        (set (this :f_healthInterface) _healthInterface)))
    
(set jm_getRTSFormInput (fn jm_getRTSFormInput [this]
    (label jreturn
        (return jreturn (this :f_rtsFormInput)))))
    
(set jm_isDestroyed (fn jm_isDestroyed [this]
    (label jreturn
        (return jreturn (this :f_destroyed)))))
    
(set jm_setDestroyed (fn jm_setDestroyed [this _destroyed]
        (set (this :f_destroyed) _destroyed)
        (if (:jm_isDestroyed this)
            (do
            (:jm_add (DestroyedLayerProcessor/jm_getInstance) this)
            (:jm_removeListener (ViewPositionEventHandler/jm_getInstance) this)))))
    
(set jm_getEndGeographicMapCellPositionList (fn jm_getEndGeographicMapCellPositionList [this]
    (label jreturn
        (return jreturn (:jm_getOccupyingGeographicMapCellPositionList (this :f_geographicMapCellPositionAreaBase))))))
    
(set jm_getGeographicMapCellPositionArea (fn jm_getGeographicMapCellPositionArea [this]
    (label jreturn
        (return jreturn (this :f_geographicMapCellPositionAreaBase)))))
    
(set jm_shouldHandleStartSameAsEnd (fn jm_shouldHandleStartSameAsEnd [this]
    (label jreturn
        (return jreturn true))))
    
(set jm_handleCost (fn jm_handleCost [this _ownerLayer]
    nil))
    
(set jm_getWaypointBehavior (fn jm_getWaypointBehavior [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getParentLayer (fn jm_getParentLayer [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getRTSLayer2LogHelper (fn jm_getRTSLayer2LogHelper [this]
    (label jreturn
        (return jreturn (this :f_rtsLayer2LogHelper)))))
    
(set jm_getWaypointLogHelper (fn jm_getWaypointLogHelper [this]
    (label jreturn
        (return jreturn (this :f_waypointLogHelperP)))))
    
(set jm_getWaypoint2LogHelper (fn jm_getWaypoint2LogHelper [this]
    (label jreturn
        (return jreturn (this :f_waypoint2LogHelperP)))))
    
(set jm_getWaypointRunnableLogHelper (fn jm_getWaypointRunnableLogHelper [this]
    (label jreturn
        (return jreturn (this :f_waypointRunnableLogHelperP)))))
    
(set jm_shouldAddWaypointFromBuilding (fn jm_shouldAddWaypointFromBuilding [this]
    (label jreturn
        (return jreturn false))))
    
(set jm_getCaptionAnimationHelper (fn jm_getCaptionAnimationHelper [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_isShowMoreCaptionStates (fn jm_isShowMoreCaptionStates [this]
    (label jreturn
        (return jreturn (this :f_showMoreCaptionStates)))))
    
(set jm_init (fn jm_init [this _geographicMapCellHistory _geographicMapCellPositionBasicArrayList]
    nil))
    
(set jm_getCurrentGeographicMapCellPosition (fn jm_getCurrentGeographicMapCellPosition [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getTopLeftGeographicMapCellPosition (fn jm_getTopLeftGeographicMapCellPosition [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getMoveOutOfBuildAreaPath (fn jm_getMoveOutOfBuildAreaPath [this _geographicMapCellPosition]
        (error (JR/newException "RuntimeException"))))
    
(set jm_setClosestGeographicMapCellHistory (fn jm_setClosestGeographicMapCellHistory [this _pathsList]
    nil))
    
(set jm_teleportTo (fn jm_teleportTo [this _geographicMapCellPosition]
    nil))
    
(set jm_setLoad (fn jm_setLoad [this _resource]
    nil))
    
(set jm_getSurroundingGeographicMapCellPositionList (fn jm_getSurroundingGeographicMapCellPositionList [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_trackTo (fn jm_trackTo [this _reason]
    nil))
    
(set jm_trackToDXY (fn jm_trackToDXY [this _dx _dy]
    nil))
    
(set jm_isWaypointListEmptyOrOnlyTargets (fn jm_isWaypointListEmptyOrOnlyTargets [this]
    (label jreturn
        (return jreturn false))))
    
(set jm_getTrackingEvent (fn jm_getTrackingEvent [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_buildingChase (fn jm_buildingChase [this _allbinaryLayer _cellPosition]
    (label jreturn
        (return jreturn false))))
    
(set jm_allStop (fn jm_allStop [this]
    nil))
    
(set jm_getMinStaticType (fn jm_getMinStaticType []
    (label jreturn
        (return jreturn 1))))
    
(set jm_getMaxStaticType (fn jm_getMaxStaticType []
    (label jreturn
        (return jreturn 4))))
    
(set jm_isRTSLayer (fn jm_isRTSLayer [_layerInterface]
    (label jreturn
        (if (and (>= (:jm_getType _layerInterface) (jm_getMinStaticType)) (<= (:jm_getType _layerInterface) (jm_getMaxStaticType)))
            (do
            (return jreturn true)))
        (return jreturn false))))
    
(set jm_implmentsTickableInterface (fn jm_implmentsTickableInterface [this]
    (label jreturn
        (return jreturn true))))
    
(set jm_implmentsGameInputInterface (fn jm_implmentsGameInputInterface [this]
    (label jreturn
        (return jreturn true))))
    
(set jm_getRootName (fn jm_getRootName [this]
    (label jreturn
        (return jreturn (this :f_rootName)))))
    
(set jm_getRotationAnimationInterface (fn jm_getRotationAnimationInterface [this]
    (label jreturn
        (return jreturn (this :f_indexedButShouldBeRotationAnimationInterface)))))
    
(set jm_setFrame (fn jm_setFrame [this _index]
        (:jm_setFrame (:jm_getRotationAnimationInterface this) _index)))
    
(set jm_setRotationAnimationInterface (fn jm_setRotationAnimationInterface [this _rotationAnimationInterface]
        (set (this :f_indexedButShouldBeRotationAnimationInterface) _rotationAnimationInterface)))

(set jproto (table/setproto @{:jm_setAllBinaryGameLayerManager jm_setAllBinaryGameLayerManager :jm_updateWaypointBehavior jm_updateWaypointBehavior :jm_construct jm_construct :jm_select jm_select :jm_deselect jm_deselect :jm_setSelected jm_setSelected :jm_isSelected jm_isSelected :jm_getPercentComplete jm_getPercentComplete :jm_getScrollSelectionForm jm_getScrollSelectionForm :jm_initInputProcessors jm_initInputProcessors :jm_processBuiltTick jm_processBuiltTick :jm_processTick jm_processTick :jm_processInput jm_processInput :jm_reload jm_reload :jm_onMovement jm_onMovement :jm_onMovementFound jm_onMovementFound :jm_paint jm_paint :jm_damage jm_damage :jm_getSourceId jm_getSourceId :jm_downgrade jm_downgrade :jm_upgrade jm_upgrade :jm_isCompleted jm_isCompleted :jm_build jm_build :jm_isSelfUpgradeable jm_isSelfUpgradeable :jm_getCost jm_getCost :jm_getDowngradeCost jm_getDowngradeCost :jm_getUpgradeCost jm_getUpgradeCost :jm_isUpgradeable jm_isUpgradeable :jm_isDowngradeable jm_isDowngradeable :jm_getLevel jm_getLevel :jm_setLevel jm_setLevel :jm_getVerticleBuildAnimationInterface jm_getVerticleBuildAnimationInterface :jm_getAnimationInterface jm_getAnimationInterface :jm_setAnimationInterface jm_setAnimationInterface :jm_setTarget jm_setTarget :jm_createHudPaintable jm_createHudPaintable :jm_getHudPaintable jm_getHudPaintable :jm_getMaxLevel jm_getMaxLevel :jm_setMaxLevel jm_setMaxLevel :jm_getHealthInterface jm_getHealthInterface :jm_setHealthInterface jm_setHealthInterface :jm_getRTSFormInput jm_getRTSFormInput :jm_isDestroyed jm_isDestroyed :jm_setDestroyed jm_setDestroyed :jm_getEndGeographicMapCellPositionList jm_getEndGeographicMapCellPositionList :jm_getGeographicMapCellPositionArea jm_getGeographicMapCellPositionArea :jm_shouldHandleStartSameAsEnd jm_shouldHandleStartSameAsEnd :jm_handleCost jm_handleCost :jm_getWaypointBehavior jm_getWaypointBehavior :jm_getParentLayer jm_getParentLayer :jm_getRTSLayer2LogHelper jm_getRTSLayer2LogHelper :jm_getWaypointLogHelper jm_getWaypointLogHelper :jm_getWaypoint2LogHelper jm_getWaypoint2LogHelper :jm_getWaypointRunnableLogHelper jm_getWaypointRunnableLogHelper :jm_shouldAddWaypointFromBuilding jm_shouldAddWaypointFromBuilding :jm_getCaptionAnimationHelper jm_getCaptionAnimationHelper :jm_isShowMoreCaptionStates jm_isShowMoreCaptionStates :jm_init jm_init :jm_getCurrentGeographicMapCellPosition jm_getCurrentGeographicMapCellPosition :jm_getTopLeftGeographicMapCellPosition jm_getTopLeftGeographicMapCellPosition :jm_getMoveOutOfBuildAreaPath jm_getMoveOutOfBuildAreaPath :jm_setClosestGeographicMapCellHistory jm_setClosestGeographicMapCellHistory :jm_teleportTo jm_teleportTo :jm_setLoad jm_setLoad :jm_getSurroundingGeographicMapCellPositionList jm_getSurroundingGeographicMapCellPositionList :jm_trackTo jm_trackTo :jm_trackToDXY jm_trackToDXY :jm_isWaypointListEmptyOrOnlyTargets jm_isWaypointListEmptyOrOnlyTargets :jm_getTrackingEvent jm_getTrackingEvent :jm_buildingChase jm_buildingChase :jm_allStop jm_allStop :jm_implmentsTickableInterface jm_implmentsTickableInterface :jm_implmentsGameInputInterface jm_implmentsGameInputInterface :jm_getRootName jm_getRootName :jm_getRotationAnimationInterface jm_getRotationAnimationInterface :jm_setFrame jm_setFrame :jm_setRotationAnimationInterface jm_setRotationAnimationInterface} MultiPlayerGameLayer/jproto))


