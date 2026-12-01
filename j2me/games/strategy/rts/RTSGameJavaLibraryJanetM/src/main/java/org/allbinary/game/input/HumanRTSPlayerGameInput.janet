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
(defn- MultiSelectPaintable/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/game/layer/MultiSelectPaintable" "jnew_0" args))
(defn- RTSGameStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/RTSGameStrings" "jm_getInstance" args))
(defn- GameStateFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/state/GameStateFactory" "jm_getInstance" args))
(defn- EndLevelNoBuildingSelectedTouchButtonsBuilder/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/input/motion/button/EndLevelNoBuildingSelectedTouchButtonsBuilder" "jnew_0" args))
(defn- EndLevelTouchButtonsBuilder/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/input/motion/button/EndLevelTouchButtonsBuilder" "jnew_0" args))
(defn- NoBuildingSelectedTouchButtonsBuilder/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/input/motion/button/NoBuildingSelectedTouchButtonsBuilder" "jnew_0" args))
(defn- RTSTouchButtonsBuilder/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/input/motion/button/RTSTouchButtonsBuilder" "jnew_0" args))
(defn- SelectBuildingSound/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/media/audio/SelectBuildingSound" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BooleanFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/java/bool/BooleanFactory" "jm_getInstance" args))
(defn- GameNotificationEvent/jnew_5 [& args] (JR/call jfile "../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent" "jnew_5" args))
(defn- GameNotificationEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" "jm_getInstance" args))
(defn- CollidableDestroyableDamageableLayer/jm_getNullInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" "jm_getNullInstance" args))
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- ScrollSelectionForm/jm_getNullScrollSelectionForm [& args] (JR/call jfile "../../../../org/allbinary/graphics/form/ScrollSelectionForm" "jm_getNullScrollSelectionForm" args))
(defn- ABCustomItem/jm_getNullInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/form/item/ABCustomItem" "jm_getNullInstance" args))
(defn- NullInitUpdatePaintable/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/paint/NullInitUpdatePaintable" "jm_getInstance" args))
(defn- TouchMotionGestureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" "jm_getInstance" args))
(defn- BasicMotionGesturesHandler/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- RectangleCollisionUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/math/RectangleCollisionUtil" "jm_getInstance" args))
(defn- ErrorSound/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/media/audio/ErrorSound" "jm_getInstance" args))
(import ./RTSPlayerGameInput :as RTSPlayerGameInput)

# Java class HumanRTSPlayerGameInput
(var jproto nil)
(var jnew_8 nil)
(var jm_setAllBinaryGameLayerManager nil)
(var jm_processDraggingMotionInput nil)
(var jm_makeSelection nil)
(var jm_processSelectionBoxMotionInput nil)
(var jm_processMotionInput nil)
(var jm_setSelectedRtsFormInput nil)
(var jm_updateFormForLayer nil)
(var jm_updateForm nil)
(var jm_setSelectedRTSLayer nil)
(var jm_updatePaintable nil)
(var jm_paint nil)
(var jm_onMotionGestureEvent nil)
(var jm_onScrolledMotionGestureEvent nil)
(var jm_getSelectedRtsLayer nil)
(var jm_setSelectedRtsLayer nil)

    
(set jnew_8 (fn jnew_8 [_gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface _touchButtonsBuilderFactory]
    (var this (table/setproto @{:jclass "HumanRTSPlayerGameInput" :f_isDragging false :f_gameStateFactory nil :f_rectangleCollisionUtil nil :f_touchMotionGestureFactory nil :f_PRESSED nil :f_RELEASED nil :f_touchButtonsBuilderFactory nil :f_notYoursGameNotificationEvent nil :f_selectedRtsLayer nil :f_startPoint nil :f_endPoint nil :f_POSSIBLE nil :f_AT nil :f_METHOD nil :f_ADDING nil :f_SPACE nil :f_multiSelectPaintable nil} jproto))
    (put this :f_isDragging false)
    (put this :f_gameStateFactory (GameStateFactory/jm_getInstance))
    (put this :f_rectangleCollisionUtil (RectangleCollisionUtil/jm_getInstance))
    (put this :f_touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance))
    (put this :f_PRESSED ((this :f_touchMotionGestureFactory) :f_PRESSED))
    (put this :f_RELEASED ((this :f_touchMotionGestureFactory) :f_RELEASED))
    
    
    (put this :f_selectedRtsLayer (CollidableDestroyableDamageableLayer/jm_getNullInstance))
    (put this :f_startPoint ((PointFactory/jm_getInstance) :f_ZERO_ZERO))
    (put this :f_endPoint ((PointFactory/jm_getInstance) :f_ZERO_ZERO))
    (put this :f_POSSIBLE "Possible: ")
    (put this :f_AT "At: ")
    (put this :f_METHOD "makeSelection")
    (put this :f_ADDING "Adding: ")
    (put this :f_SPACE ((CommonSeps/jm_getInstance) :f_SPACE))
    (put this :f_multiSelectPaintable (MultiSelectPaintable/jnew_0))
        (JR/superInit this (RTSPlayerGameInput/jnew_7 _gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface))
        (set (this :f_touchButtonsBuilderFactory) _touchButtonsBuilderFactory)
        (var _basicColorFactory (BasicColorFactory/jm_getInstance))
        (set (this :f_notYoursGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_NOT_YOURS) (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) 2) (_basicColorFactory :f_PINK) ((BooleanFactory/jm_getInstance) :f_FALSE)))
        (:jm_addListenerInterface (BasicMotionGesturesHandler/jm_getInstance) this)
    this))
    
(set jm_setAllBinaryGameLayerManager (fn jm_setAllBinaryGameLayerManager [this _allBinaryGameLayerManager]
        (var _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (:jm_setBasicColorP (this :f_notYoursGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))))
    
(set jm_processDraggingMotionInput (fn jm_processDraggingMotionInput [this _layerManager]
    (label jreturn
        (var _motionGestureEvent (JR/className (:jm_getMotionGestureInputList this)))
        (var _motionGestureInput (:jm_getMotionGesture _motionGestureEvent))
        (var _rtsFormInput (:jm_getSelectedRtsFormInput this))
        (if (= _motionGestureInput (this :f_PRESSED))
            (do
            (var _point (:jm_getCurrentPoint _motionGestureEvent))
            (if (JR/className (JR/className (:jm_getRtsPlayerLayerInterface this)))
                (do
                (set (this :f_isDragging) (:jm_processSticky _rtsFormInput (:jm_getSelectedRtsLayer this) (:jm_getRtsPlayerLayerInterface this) _layerManager _point)))))
            (if (= _motionGestureInput (this :f_RELEASED))
            (do
            (var _point (:jm_getCurrentPoint _motionGestureEvent))
            (if (JR/className (JR/className (:jm_getRtsPlayerLayerInterface this)))
                (do
                (:jm_processAtPoint _rtsFormInput (:jm_getSelectedRtsLayer this) (:jm_getRtsPlayerLayerInterface this) _layerManager _point))
                (if (:jm_isStickyItemSelected _rtsFormInput)
                (do
                (var _previousRtsFormInput _rtsFormInput)
                (:jm_select this _motionGestureEvent)
                (JR/className (:jm_getSelectedBuildingPlayerGameInput this))
                (:jm_processAtPoint _previousRtsFormInput (:jm_getSelectedRtsLayer this) (:jm_getRtsPlayerLayerInterface this) _layerManager _point)
                (JR/className (:jm_getSelectedBuildingPlayerGameInput this)))
                (do
                (:jm_select this _motionGestureEvent))))
            (:jm_setStickyItemSelected _rtsFormInput false)
            (:jm_setSelectedStickyItem _rtsFormInput (ABCustomItem/jm_getNullInstance))
            (:jm_setSelectedStickyItemIndex _rtsFormInput (JR/i32 (- 1)))
            (return jreturn true))))
        (return jreturn false))))
    
(set jm_makeSelection (fn jm_makeSelection [this]
        (var _rtsLayerList ((JR/className (:jm_getRtsPlayerLayerInterface this)) :f_rtsLayerList))
        (var _rectX1 (:jm_getX (this :f_startPoint)))
        (var _rectY1 (:jm_getY (this :f_startPoint)))
        (var _rectX2 (:jm_getX (this :f_endPoint)))
        (var _rectY2 (:jm_getY (this :f_endPoint)))
        (if (> _rectX1 _rectX2)
            (do
            (set _rectX2 _rectX1)
            (set _rectX1 (:jm_getX (this :f_endPoint)))))
        (if (> _rectY1 _rectY2)
            (do
            (set _rectY2 _rectY1)
            (set _rectY1 (:jm_getY (this :f_endPoint)))))
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (this :f_AT))
        (:jm_appendint _stringBuffer _rectX1)
        (:jm_append _stringBuffer (this :f_SPACE))
        (:jm_appendint _stringBuffer _rectY1)
        (:jm_append _stringBuffer (this :f_SPACE))
        (:jm_appendint _stringBuffer _rectX2)
        (:jm_append _stringBuffer (this :f_SPACE))
        (:jm_appendint _stringBuffer _rectY2)
        (JR/className (this :f_logUtil))
        (var _rtsLayer nil)
        (do
            (var _index (JR/i32 (- (:jm_size _rtsLayerList) 1)))
            (while (>= _index 0)
                (do
            (set _rtsLayer (:jm_get _rtsLayerList _index))
            (:jm_delete _stringBuffer 0 (:jm_length _stringBuffer))
            (var _viewPosition (:jm_getViewPosition _rtsLayer))
            (:jm_append _stringBuffer (this :f_POSSIBLE))
            (:jm_append _stringBuffer (:jm_getName _rtsLayer))
            (:jm_append _stringBuffer (this :f_SPACE))
            (:jm_append _stringBuffer (this :f_AT))
            (:jm_appendint _stringBuffer (JR/i32 (+ (:jm_getX _viewPosition) (:jm_getHalfWidth _rtsLayer))))
            (:jm_append _stringBuffer (this :f_SPACE))
            (:jm_appendint _stringBuffer (JR/i32 (+ (:jm_getY _viewPosition) (:jm_getHalfHeight _rtsLayer))))
            (JR/className (this :f_logUtil))
            (if (:jm_isInside (this :f_rectangleCollisionUtil) _rectX1 _rectY1 _rectX2 _rectY2 (JR/i32 (+ (:jm_getX _viewPosition) (:jm_getHalfWidth _rtsLayer))) (JR/i32 (+ (:jm_getY _viewPosition) (:jm_getHalfHeight _rtsLayer))))
                (do
                (JR/className (this :f_logUtil))
                (:jm_select _rtsLayer)
                (JR/className (:jm_getSelectedBuildingPlayerGameInput this)))))
                (do (set _index (JR/i32 (- _index 1))))))
        (var _gameLayer (JR/className (:jm_getSelectedBuildingPlayerGameInput this)))
        (if (not= _gameLayer (CollidableDestroyableDamageableLayer/jm_getNullInstance))
            (do
            (var _lastRTSLayer _gameLayer)
            (if (not= (:jm_getScrollSelectionForm _lastRTSLayer) (ScrollSelectionForm/jm_getNullScrollSelectionForm))
                (do
                (:jm_updateForm this (:jm_getScrollSelectionForm _lastRTSLayer) (:jm_getRTSFormInput _lastRTSLayer))
                (:jm_setSelectedRtsLayer this _lastRTSLayer)))))
        (:jm_updatePaintable this)))
    
(set jm_processSelectionBoxMotionInput (fn jm_processSelectionBoxMotionInput [this _layerManager]
        (do
            (var _index (JR/i32 (- (JR/className (:jm_getMotionGestureInputList this)) 1)))
            (while (>= _index 0)
                (do
            (var _motionGestureEvent (JR/className (:jm_getMotionGestureInputList this)))
            (var _motionGestureInput (:jm_getMotionGesture _motionGestureEvent))
            (var _point (:jm_getCurrentPoint _motionGestureEvent))
            (if (= _motionGestureInput ((this :f_touchMotionGestureFactory) :f_PRESSED))
                (do
                (set (this :f_startPoint) _point)
                (set (this :f_endPoint) _point))
                (if (= _motionGestureInput ((this :f_touchMotionGestureFactory) :f_RELEASED))
                (do
                (set (this :f_endPoint) _point)
                (:jm_makeSelection this)
                (set (this :f_startPoint) ((PointFactory/jm_getInstance) :f_ZERO_ZERO))
                (set (this :f_endPoint) ((PointFactory/jm_getInstance) :f_ZERO_ZERO)))
                (do
                (set (this :f_endPoint) _point)))))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_processMotionInput (fn jm_processMotionInput [this _layerManager]
        (if (> (JR/className (:jm_getMotionGestureInputList this)) 0)
            (do
            (var _endDrag (:jm_processDraggingMotionInput this _layerManager))
            (if (not (this :f_isDragging))
                (do
                (:jm_processSelectionBoxMotionInput this _layerManager)))
            (if _endDrag
                (do
                (set (this :f_isDragging) false)))))
        (JR/className (:jm_getMotionGestureInputList this))))
    
(set jm_setSelectedRtsFormInput (fn jm_setSelectedRtsFormInput [this _selectedRtsFormInput]
        (var _logUtil (LogUtil/jm_getInstance))
        (JR/className (this :f_logUtil))
        ((get RTSPlayerGameInput/jproto :jm_setSelectedRtsFormInput) this _selectedRtsFormInput)
        (:jm_setSelectedRtsLayer this (CollidableDestroyableDamageableLayer/jm_getNullInstance))))
    
(set jm_updateFormForLayer (fn jm_updateFormForLayer [this _rtsLayer]
        (var _scrollSelectionForm (:jm_getScrollSelectionForm _rtsLayer))
        (if (and (not= _scrollSelectionForm (ScrollSelectionForm/jm_getNullScrollSelectionForm)) (= ((JR/className (:jm_getRtsPlayerLayerInterface this)) 0) ((:jm_getGroupInterface _rtsLayer) 0)))
            (do
            (:jm_updateForm this _scrollSelectionForm (:jm_getRTSFormInput _rtsLayer))
            (JR/className (:jm_getSelectedBuildingPlayerGameInput this))
            (:jm_setSelectedRtsLayer this _rtsLayer))
            (do
            (JR/className (:jm_getRtsPlayerLayerInterface this))
            (:jm_setSelectedRtsFormInput this (JR/className (:jm_getRtsPlayerLayerInterface this)))
            (JR/className (:jm_getSelectedBuildingPlayerGameInput this))))))
    
(set jm_updateForm (fn jm_updateForm [this _scrollSelectionForm _rtfFormInput]
        (JR/className (:jm_getRtsPlayerLayerInterface this))
        (:jm_setSelectedRtsFormInput this _rtfFormInput)))
    
(set jm_setSelectedRTSLayer (fn jm_setSelectedRTSLayer [this _rtSLayer _geographicMapCellPosition]
    (label jreturn
        (if (and (not= _rtSLayer (CollidableDestroyableDamageableLayer/jm_getNullInstance)) (not= ((JR/className (:jm_getRtsPlayerLayerInterface this)) 0) ((:jm_getGroupInterface _rtSLayer) 0)))
            (do
            (JR/className (:jm_getRtsPlayerLayerInterface this))
            (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_notYoursGameNotificationEvent))
            (return jreturn)))
        (var _gameCanvas (:jm_getGameCanvas this))
        (if (not= _rtSLayer (CollidableDestroyableDamageableLayer/jm_getNullInstance))
            (do
            (JR/className (:jm_getRtsPlayerLayerInterface this))
            (var _rtsLayer _rtSLayer)
            (:jm_select _rtsLayer)
            (:jm_updateFormForLayer this _rtsLayer)
            (if (= (:jm_getGameState _gameCanvas) ((this :f_gameStateFactory) :f_PLAYING_GAME_STATE))
                (do
                (if (:jm_isSelfUpgradeable _rtsLayer)
                    (do
                    (:jm_updateCurrentTouchInputFactory _gameCanvas (RTSTouchButtonsBuilder/jnew_0)))
                    (do
                    (:jm_updateCurrentTouchInputFactory _gameCanvas (NoBuildingSelectedTouchButtonsBuilder/jnew_0)))))
                (do
                (var _endLevelTouchButtonsBuilder (EndLevelTouchButtonsBuilder/jnew_0))
                (if (not (nil? (this :f_touchButtonsBuilderFactory)))
                    (do
                    (:jm_add _endLevelTouchButtonsBuilder (:jm_getInstance (this :f_touchButtonsBuilderFactory)))))
                (:jm_updateCurrentTouchInputFactory _gameCanvas _endLevelTouchButtonsBuilder))))
            (do
            (JR/className (this :f_logUtil))
            (JR/className (:jm_getRtsPlayerLayerInterface this))
            (:jm_setSelectedRtsFormInput this (JR/className (:jm_getRtsPlayerLayerInterface this)))
            (JR/className (:jm_getSelectedBuildingPlayerGameInput this))
            (if (= (:jm_getGameState _gameCanvas) ((this :f_gameStateFactory) :f_PLAYING_GAME_STATE))
                (do
                (:jm_updateCurrentTouchInputFactory _gameCanvas (NoBuildingSelectedTouchButtonsBuilder/jnew_0)))
                (do
                (var _endLevelNoBuildingSelectedTouchButtonsBuilder (EndLevelNoBuildingSelectedTouchButtonsBuilder/jnew_0))
                (if (not (nil? (this :f_touchButtonsBuilderFactory)))
                    (do
                    (:jm_add _endLevelNoBuildingSelectedTouchButtonsBuilder (:jm_getInstance (this :f_touchButtonsBuilderFactory)))))
                (:jm_updateCurrentTouchInputFactory _gameCanvas _endLevelNoBuildingSelectedTouchButtonsBuilder)))))
        (JR/className (:jm_getSelectedRtsFormInput this))
        (JR/className (:jm_getSelectedBuildingPlayerGameInput this))
        (:jm_updatePaintable this))))
    
(set jm_updatePaintable (fn jm_updatePaintable [this]
        (var _list (JR/className (:jm_getSelectedBuildingPlayerGameInput this)))
        (if (> (:jm_size _list) 1)
            (do
            (var _geographicMapCompositeInterface (:jm_getGameCanvas this))
            (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
            (:jm_setBasicColorP (this :f_multiSelectPaintable) (:jm_getForegroundBasicColor _geographicMapInterface))
            (:jm_update (this :f_multiSelectPaintable) _list)
            (JR/className (:jm_getRTSLayerInfoPaintable this)))
            (if (= (:jm_size _list) 1)
            (do
            (var _rtsLayer (:jm_get _list 0))
            (JR/className (:jm_getRTSLayerInfoPaintable this)))
            (do
            (JR/className (:jm_getRTSLayerInfoPaintable this)))))))
    
(set jm_paint (fn jm_paint [this _graphics]
        ((get RTSPlayerGameInput/jproto :jm_paint) this _graphics)
        (if (and (not= (this :f_startPoint) ((PointFactory/jm_getInstance) :f_ZERO_ZERO)) (not= (this :f_endPoint) ((PointFactory/jm_getInstance) :f_ZERO_ZERO)))
            (do
            (:jm_setColor _graphics (JR/className ((BasicColorFactory/jm_getInstance) :f_RED)))
            (var _rectX1 (:jm_getX (this :f_startPoint)))
            (var _rectY1 (:jm_getY (this :f_startPoint)))
            (var _rectX2 (:jm_getX (this :f_endPoint)))
            (var _rectY2 (:jm_getY (this :f_endPoint)))
            (if (> _rectX1 _rectX2)
                (do
                (set _rectX2 _rectX1)
                (set _rectX1 (:jm_getX (this :f_endPoint)))))
            (if (> _rectY1 _rectY2)
                (do
                (set _rectY2 _rectY1)
                (set _rectY1 (:jm_getY (this :f_endPoint)))))
            (:jm_drawRect _graphics _rectX1 _rectY1 (JR/i32 (- _rectX2 _rectX1)) (JR/i32 (- _rectY2 _rectY1)))))))
    
(set jm_onMotionGestureEvent (fn jm_onMotionGestureEvent [this _motionGestureEvent]
        (JR/className (:jm_getMotionGestureInputList this))))
    
(set jm_onScrolledMotionGestureEvent (fn jm_onScrolledMotionGestureEvent [this _motionGestureEvent]
    nil))
    
(set jm_getSelectedRtsLayer (fn jm_getSelectedRtsLayer [this]
    (label jreturn
        (return jreturn (this :f_selectedRtsLayer)))))
    
(set jm_setSelectedRtsLayer (fn jm_setSelectedRtsLayer [this _selectedRtsLayer]
        (set (this :f_selectedRtsLayer) _selectedRtsLayer)))

(set jproto (table/setproto @{:jm_setAllBinaryGameLayerManager jm_setAllBinaryGameLayerManager :jm_processDraggingMotionInput jm_processDraggingMotionInput :jm_makeSelection jm_makeSelection :jm_processSelectionBoxMotionInput jm_processSelectionBoxMotionInput :jm_processMotionInput jm_processMotionInput :jm_setSelectedRtsFormInput jm_setSelectedRtsFormInput :jm_updateFormForLayer jm_updateFormForLayer :jm_updateForm jm_updateForm :jm_setSelectedRTSLayer jm_setSelectedRTSLayer :jm_updatePaintable jm_updatePaintable :jm_paint jm_paint :jm_onMotionGestureEvent jm_onMotionGestureEvent :jm_onScrolledMotionGestureEvent jm_onScrolledMotionGestureEvent :jm_getSelectedRtsLayer jm_getSelectedRtsLayer :jm_setSelectedRtsLayer jm_setSelectedRtsLayer} RTSPlayerGameInput/jproto))


