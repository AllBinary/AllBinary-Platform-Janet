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
# package org.allbinary.game.input

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Canvas/jstatic_KEY_NUM3 [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_KEY_NUM3" args))
(defn- Canvas/jstatic_LEFT [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_LEFT" args))
(defn- Canvas/jstatic_RIGHT [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_RIGHT" args))
(defn- Canvas/jstatic_KEY_NUM0 [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_KEY_NUM0" args))
(defn- Canvas/jstatic_KEY_POUND [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_KEY_POUND" args))
(defn- Canvas/jstatic_KEY_NUM1 [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_KEY_NUM1" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- InputFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/InputFeatureFactory" "jm_getInstance" args))
(defn- NullRTSFormInputFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/input/form/NullRTSFormInputFactory" "jm_getInstance" args))
(defn- NullRTSLayer/jstatic_NULL_RTS_LAYER [& args] (JR/call jfile "../../../../org/allbinary/game/layer/NullRTSLayer" "jstatic_NULL_RTS_LAYER" args))
(defn- CollidableDestroyableDamageableLayer/jm_getNullInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" "jm_getNullInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER [& args] (JR/call jfile "../../../../org/allbinary/layer/AllBinaryLayer" "jstatic_NULL_ALLBINARY_LAYER" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- SecondaryPlayerQueueFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory" "jm_getInstance" args))
(defn- SelectSound/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/media/audio/SelectSound" "jm_getInstance" args))
(defn- SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [& args] (JR/call jfile "../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(import ./PlayerGameInput :as PlayerGameInput)
(defn- InputFactory/jm_getInstance [& args] (JR/call jfile "./InputFactory" "jm_getInstance" args))
(defn- ScrollMapPlayerGameInput/jnew_3 [& args] (JR/call jfile "./ScrollMapPlayerGameInput" "jnew_3" args))
(defn- SelectedRTSLayersPlayerGameInput/jnew_5 [& args] (JR/call jfile "./SelectedRTSLayersPlayerGameInput" "jnew_5" args))
(defn- RTSPlayerLeftGameInputProcessor/jnew_1 [& args] (JR/call jfile "./RTSPlayerLeftGameInputProcessor" "jnew_1" args))
(defn- RTSPlayerRightGameInputProcessor/jnew_1 [& args] (JR/call jfile "./RTSPlayerRightGameInputProcessor" "jnew_1" args))
(defn- RTSPlayerFireGameInputProcessor/jnew_1 [& args] (JR/call jfile "./RTSPlayerFireGameInputProcessor" "jnew_1" args))
(defn- GameInputProcessorUtil/jm_init [& args] (JR/call jfile "./GameInputProcessorUtil" "jm_init" args))

# Java class RTSPlayerGameInput
(var jproto nil)
(var jnew_7 nil)
(var jm_setAllBinaryGameLayerManager nil)
(var jm_onDisplayChangeEvent nil)
(var jm_left nil)
(var jm_right nil)
(var jm_initInputProcessors nil)
(var jm_processInput nil)
(var jm_processMotionInput nil)
(var jm_select nil)
(var jm_setSelectedRTSLayer nil)
(var jm_paint nil)
(var jm_updatePaintable nil)
(var jm_getSelectedBuildingPlayerGameInput nil)
(var jm_getSelectedRtsFormInput nil)
(var jm_setSelectedRtsFormInput nil)
(var jm_getRtsPlayerLayerInterface nil)
(var jm_getRTSLayerInfoPaintable nil)
(var jm_getMotionGestureInputList nil)
(var jm_getGameCanvas nil)
(var jm_isIsSingleKeyProcessing nil)
(var jm_getScrollPlayerGameInput nil)

    
(set jnew_7 (fn jnew_7 [_gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface]
    (var this (table/setproto @{:jclass "RTSPlayerGameInput" :f_inputProcessorArray nil :f_removeInputProcessorArray nil :f_inputList nil :f_isSingleKeyProcessing false :f_gameCanvas nil :f_motionGestureInputList nil :f_scrollPlayerGameInput nil :f_selectedRTSLayerPlayerGameInput nil :f_towerInfoPaintable nil :f_rtsPlayerLayerInterface nil :f_layerPositionFinderInterface nil :f_selectedRtsFormInput nil} jproto))
    (put this :f_inputProcessorArray (array/new-filled ((InputFactory/jm_getInstance) :f_MAX) nil))
    (put this :f_removeInputProcessorArray (array/new-filled ((InputFactory/jm_getInstance) :f_MAX) nil))
    
    (put this :f_isSingleKeyProcessing (or (:jm_isFeature (Features/jm_getInstance) ((InputFeatureFactory/jm_getInstance) :f_SINGLE_KEY_REPEAT_PRESS)) (:jm_isFeature (Features/jm_getInstance) ((InputFeatureFactory/jm_getInstance) :f_SINGLE_KEY_PRESS))))
    
    (put this :f_motionGestureInputList (BasicArrayListD/jnew_0))
    
    
    
    
    
    (put this :f_selectedRtsFormInput (NullRTSFormInputFactory/jm_getInstance))
        (JR/superInit this (PlayerGameInput/jnew_3 _inputList (BasicArrayListD/jnew_0) _playerInputId))
        (:jm_initInputProcessors this)
        (set (this :f_gameCanvas) _gameCanvas)
        (set (this :f_inputList) _inputList)
        (set (this :f_towerInfoPaintable) _towerInfoPaintable)
        (set (this :f_rtsPlayerLayerInterface) _rtsPlayerLayerInterface)
        (set (this :f_selectedRTSLayerPlayerGameInput) (SelectedRTSLayersPlayerGameInput/jnew_5 (:jm_getRTSLayerInfoPaintable this) (:jm_getRtsPlayerLayerInterface this) (this :f_inputList) _playerInputId _selectRTSLayerVisitorFactoryInterface))
        (if (not= (this :f_rtsPlayerLayerInterface) (NullRTSLayer/jstatic_NULL_RTS_LAYER))
            (do
            (:jm_setSelectedRtsFormInput this (:jm_getRTSFormInput (this :f_rtsPlayerLayerInterface)))))
        (var _geographicMapCompositeInterface (:jm_getLayerManager (this :f_gameCanvas)))
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (set (this :f_scrollPlayerGameInput) (ScrollMapPlayerGameInput/jnew_3 _geographicMapInterface (this :f_inputList) _playerInputId))
        (set (this :f_layerPositionFinderInterface) _layerPositionFinderInterface)
    this))
    
(set jm_setAllBinaryGameLayerManager (fn jm_setAllBinaryGameLayerManager [this _allBinaryGameLayerManager]
        (:jm_setAllBinaryGameLayerManager (this :f_selectedRTSLayerPlayerGameInput) _allBinaryGameLayerManager)
        (if (not= (this :f_selectedRtsFormInput) (NullRTSFormInputFactory/jm_getInstance))
            (do
            (:jm_setAllBinaryGameLayerManager (this :f_selectedRtsFormInput) _allBinaryGameLayerManager)))))
    
(set jm_onDisplayChangeEvent (fn jm_onDisplayChangeEvent [this _displayChangeEvent]
        (try
            (do
            (JR/className (this :f_logUtil))
            (:jm_update (:jm_getRTSLayerInfoPaintable this)))
            ([_e] (do
            (JR/className (this :f_logUtil)))))))
    
(set jm_left (fn jm_left [this]
        (JR/className (:jm_getCurrentScrollSelectionForm (this :f_rtsPlayerLayerInterface)))))
    
(set jm_right (fn jm_right [this]
        (JR/className (:jm_getCurrentScrollSelectionForm (this :f_rtsPlayerLayerInterface)))))
    
(set jm_initInputProcessors (fn jm_initInputProcessors [this]
        (set ((this :f_inputProcessorArray) (Canvas/jstatic_LEFT)) (RTSPlayerLeftGameInputProcessor/jnew_1 this))
        (set ((this :f_inputProcessorArray) (Canvas/jstatic_KEY_NUM0)) ((this :f_inputProcessorArray) (Canvas/jstatic_LEFT)))
        (set ((this :f_inputProcessorArray) (Canvas/jstatic_RIGHT)) (RTSPlayerRightGameInputProcessor/jnew_1 this))
        (set ((this :f_inputProcessorArray) (Canvas/jstatic_KEY_POUND)) ((this :f_inputProcessorArray) (Canvas/jstatic_RIGHT)))
        (set ((this :f_removeInputProcessorArray) (Canvas/jstatic_KEY_NUM1)) (RTSPlayerFireGameInputProcessor/jnew_1 this))
        (set ((this :f_removeInputProcessorArray) (Canvas/jstatic_KEY_NUM3)) ((this :f_removeInputProcessorArray) (Canvas/jstatic_KEY_NUM1)))
        (set ((this :f_removeInputProcessorArray) (Canvas/jstatic_KEY_NUM3)) ((this :f_removeInputProcessorArray) (Canvas/jstatic_KEY_NUM1)))
        (set ((this :f_removeInputProcessorArray) (Canvas/jstatic_LEFT)) ((this :f_removeInputProcessorArray) (Canvas/jstatic_KEY_NUM1)))
        (set ((this :f_removeInputProcessorArray) (Canvas/jstatic_RIGHT)) ((this :f_removeInputProcessorArray) (Canvas/jstatic_KEY_NUM1)))
        (set ((this :f_removeInputProcessorArray) (Canvas/jstatic_KEY_NUM0)) ((this :f_removeInputProcessorArray) (Canvas/jstatic_KEY_NUM1)))
        (set ((this :f_removeInputProcessorArray) (Canvas/jstatic_KEY_POUND)) ((this :f_removeInputProcessorArray) (Canvas/jstatic_KEY_NUM1)))
        (GameInputProcessorUtil/jm_init (this :f_inputProcessorArray))
        (GameInputProcessorUtil/jm_init (this :f_removeInputProcessorArray))))
    
(set jm_processInput (fn jm_processInput [this _layerManager]
        (try
            (do
            (:jm_processMotionInput this _layerManager)
            (var _size (:jm_size (this :f_inputList)))
            (var _key 0)
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (var _gameKeyEvent (:jm_get (this :f_inputList) _index))
                (set _key (:jm_getKey _gameKeyEvent))
                (:jm_processInputKey (:jm_getScrollPlayerGameInput this) _key)
                (:jm_processInputKey (:jm_getSelectedBuildingPlayerGameInput this) _key)
                (JR/className ((this :f_inputProcessorArray) _key))
                (JR/className ((this :f_removeInputProcessorArray) _key)))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (if (:jm_isIsSingleKeyProcessing this)
                (do
                (:jm_clear this))
                (do
                (:jm_update this))))
            ([_e] (do
            (JR/className (this :f_logUtil)))))))
    
(set jm_processMotionInput (fn jm_processMotionInput [this _layerManager]
    nil))
    
(set jm_select (fn jm_select [this _motionGestureEvent]
        (var _point (:jm_getCurrentPoint _motionGestureEvent))
        (var _geographicMapCompositeInterface (:jm_getLayerManager (this :f_gameCanvas)))
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (var _allBinaryTiledLayer (:jm_getAllBinaryTiledLayer _geographicMapInterface))
        (var _x (JR/i32 (+ (:jm_getX _point) (:jm_getXP _allBinaryTiledLayer))))
        (var _y (JR/i32 (+ (:jm_getY _point) (:jm_getYP _allBinaryTiledLayer))))
        (var _geographicMapCellPosition (:jm_getCellPositionAtXYNoThrow _geographicMapInterface _x _y))
        (if (not= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (:jm_add (SecondaryPlayerQueueFactory/jm_getInstance) (SelectSound/jm_getInstance))
            (var _layer (:jm_getLayerInterface (this :f_layerPositionFinderInterface) _geographicMapCellPosition))
            (if (= _layer (AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER))
                (do
                (set _layer (CollidableDestroyableDamageableLayer/jm_getNullInstance)))
                (do
                (set _geographicMapCellPosition (:jm_getCellPositionAtXY _geographicMapInterface (:jm_getXP _layer) (:jm_getYP _layer)))))
            (var _foundRTSLayer _layer)
            (:jm_setSelectedRTSLayer this _foundRTSLayer _geographicMapCellPosition))
            (do
            (var _commonLabels (CommonLabels/jm_getInstance))
            (JR/className (this :f_logUtil))))))
    
(set jm_setSelectedRTSLayer (fn jm_setSelectedRTSLayer [this _rtsLayer _geographicMapCellPosition]
        (:jm_setSelectedRTSLayer (:jm_getSelectedBuildingPlayerGameInput this) _rtsLayer)))
    
(set jm_paint (fn jm_paint [this _graphics]
        (var _geographicMapCellPosition (:jm_getSelectedGeographicCellPosition (:jm_getSelectedRtsFormInput this)))
        (var _geographicMapCompositeInterface (:jm_getLayerManager (this :f_gameCanvas)))
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (var _allBinaryTiledLayer (:jm_getAllBinaryTiledLayer _geographicMapInterface))
        (:jm_setColor _graphics (JR/className ((BasicColorFactory/jm_getInstance) :f_GREEN)))
        (var _list (:jm_getPaintSelectedRTSLayersList (:jm_getSelectedBuildingPlayerGameInput this)))
        (var _width 0)
        (var _height 0)
        (if (> (:jm_size _list) 0)
            (do
            (do
                (var _index (JR/i32 (- (:jm_size _list) 1)))
                (while (>= _index 0)
                    (do
                (var _rtsLayer (:jm_get _list _index))
                (set _width (:jm_getWidth _rtsLayer))
                (set _height (:jm_getHeight _rtsLayer))
                (:jm_drawRect _graphics (JR/i32 (- (:jm_getXP _rtsLayer) (:jm_getXP _allBinaryTiledLayer))) (JR/i32 (- (:jm_getYP _rtsLayer) (:jm_getYP _allBinaryTiledLayer))) _width _height))
                    (do (set _index (JR/i32 (- _index 1)))))))
            (if (not= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (var _point (:jm_getPoint _geographicMapCellPosition))
            (set _width (:jm_getCellWidth _allBinaryTiledLayer))
            (set _height (:jm_getCellHeight _allBinaryTiledLayer))
            (:jm_drawRect _graphics (JR/i32 (- (:jm_getX _point) (:jm_getXP _allBinaryTiledLayer))) (JR/i32 (- (:jm_getY _point) (:jm_getYP _allBinaryTiledLayer))) _width _height))))))
    
(set jm_updatePaintable (fn jm_updatePaintable [this]
    nil))
    
(set jm_getSelectedBuildingPlayerGameInput (fn jm_getSelectedBuildingPlayerGameInput [this]
    (label jreturn
        (return jreturn (this :f_selectedRTSLayerPlayerGameInput)))))
    
(set jm_getSelectedRtsFormInput (fn jm_getSelectedRtsFormInput [this]
    (label jreturn
        (return jreturn (this :f_selectedRtsFormInput)))))
    
(set jm_setSelectedRtsFormInput (fn jm_setSelectedRtsFormInput [this _selectedRtsFormInput]
        (JR/className (this :f_logUtil))
        (set (this :f_selectedRtsFormInput) _selectedRtsFormInput)))
    
(set jm_getRtsPlayerLayerInterface (fn jm_getRtsPlayerLayerInterface [this]
    (label jreturn
        (return jreturn (this :f_rtsPlayerLayerInterface)))))
    
(set jm_getRTSLayerInfoPaintable (fn jm_getRTSLayerInfoPaintable [this]
    (label jreturn
        (return jreturn (this :f_towerInfoPaintable)))))
    
(set jm_getMotionGestureInputList (fn jm_getMotionGestureInputList [this]
    (label jreturn
        (return jreturn (this :f_motionGestureInputList)))))
    
(set jm_getGameCanvas (fn jm_getGameCanvas [this]
    (label jreturn
        (return jreturn (this :f_gameCanvas)))))
    
(set jm_isIsSingleKeyProcessing (fn jm_isIsSingleKeyProcessing [this]
    (label jreturn
        (return jreturn (this :f_isSingleKeyProcessing)))))
    
(set jm_getScrollPlayerGameInput (fn jm_getScrollPlayerGameInput [this]
    (label jreturn
        (return jreturn (this :f_scrollPlayerGameInput)))))

(set jproto (table/setproto @{:jm_setAllBinaryGameLayerManager jm_setAllBinaryGameLayerManager :jm_onDisplayChangeEvent jm_onDisplayChangeEvent :jm_left jm_left :jm_right jm_right :jm_initInputProcessors jm_initInputProcessors :jm_processInput jm_processInput :jm_processMotionInput jm_processMotionInput :jm_select jm_select :jm_setSelectedRTSLayer jm_setSelectedRTSLayer :jm_paint jm_paint :jm_updatePaintable jm_updatePaintable :jm_getSelectedBuildingPlayerGameInput jm_getSelectedBuildingPlayerGameInput :jm_getSelectedRtsFormInput jm_getSelectedRtsFormInput :jm_setSelectedRtsFormInput jm_setSelectedRtsFormInput :jm_getRtsPlayerLayerInterface jm_getRtsPlayerLayerInterface :jm_getRTSLayerInfoPaintable jm_getRTSLayerInfoPaintable :jm_getMotionGestureInputList jm_getMotionGestureInputList :jm_getGameCanvas jm_getGameCanvas :jm_isIsSingleKeyProcessing jm_isIsSingleKeyProcessing :jm_getScrollPlayerGameInput jm_getScrollPlayerGameInput} PlayerGameInput/jproto))


