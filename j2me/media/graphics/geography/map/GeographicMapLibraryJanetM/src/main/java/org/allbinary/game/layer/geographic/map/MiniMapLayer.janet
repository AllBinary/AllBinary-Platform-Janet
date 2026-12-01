#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.game.layer.geographic.map

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- CircleFilledAnimation/jnew_3 [& args] (JR/call jfile "../../../../../../org/allbinary/animation/vector/CircleFilledAnimation" "jnew_3" args))
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- Rectangle/jnew_3 [& args] (JR/call jfile "../../../../../../org/allbinary/graphics/Rectangle" "jnew_3" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(import ../../../../../../org/allbinary/layer/AllBinaryLayer :as AllBinaryLayer)
(defn- EventStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/util/event/EventStrings" "jm_getInstance" args))
(defn- GeographicMapCellPositionEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler" "jm_getInstance" args))

# Java class MiniMapLayer
(var jproto nil)
(var jnew_2 nil)
(var jm_init nil)
(var jm_onEvent nil)
(var jm_onRemoveGeographicMapCellPositionEvent nil)
(var jm_onGeographicMapCellPositionEvent nil)
(var jm_paintDots nil)
(var jm_paint nil)

    
(set jnew_2 (fn jnew_2 [_geographicMapInterface _viewPosition]
    (var this (table/setproto @{:jclass "MiniMapLayer" :f_allBinaryTiledLayer nil :f_geographicMapCellPositionFactory nil :f_list nil :f_basicColorList nil :f_positionList nil :f_animationInterface nil} jproto))
    
    
    
    
    
    
        (JR/superInit this (AllBinaryLayer/jnew_3 ((StringUtil/jm_getInstance) :f_EMPTY_STRING) (Rectangle/jnew_3 (:jm_createXY (PointFactory/jm_getInstance) 0 (:jm_getY _viewPosition)) (JR/className (:jm_getAllBinaryTiledLayer _geographicMapInterface)) (JR/className (:jm_getAllBinaryTiledLayer _geographicMapInterface))) _viewPosition))
        (set (this :f_allBinaryTiledLayer) (:jm_getAllBinaryTiledLayer _geographicMapInterface))
        (set (this :f_geographicMapCellPositionFactory) (:jm_getGeographicMapCellPositionFactory _geographicMapInterface))
        (set (this :f_animationInterface) (CircleFilledAnimation/jnew_3 (:jm_getCellWidth (this :f_allBinaryTiledLayer)) (:jm_getCellHeight (this :f_allBinaryTiledLayer)) ((BasicColorFactory/jm_getInstance) :f_WHITE)))
        (set (this :f_list) (BasicArrayListD/jnew_0))
        (set (this :f_basicColorList) (BasicArrayListD/jnew_0))
        (set (this :f_positionList) (BasicArrayListD/jnew_0))
        (:jm_addListener (GeographicMapCellPositionEventHandler/jm_getInstance) this)
        (:jm_init this)
    this))
    
(set jm_init (fn jm_init [this]
        (:jm_setPosition (this :f_allBinaryTiledLayer) (this :f_x) (this :f_y) (this :f_z))))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
        (ForcedLogUtil/jm_log ((EventStrings/jm_getInstance) :f_PERFORMANCE_MESSAGE) this)))
    
(set jm_onRemoveGeographicMapCellPositionEvent (fn jm_onRemoveGeographicMapCellPositionEvent [this _geographicMapCellPositionEvent]
        (var _colorCompositeInterface (:jm_getSource _geographicMapCellPositionEvent))
        (var _index (:jm_indexOf (this :f_list) _colorCompositeInterface))
        (if (>= _index 0)
            (do
            (:jm_removeAt (this :f_list) _index)
            (:jm_removeAt (this :f_basicColorList) _index)
            (:jm_removeAt (this :f_positionList) _index)))))
    
(set jm_onGeographicMapCellPositionEvent (fn jm_onGeographicMapCellPositionEvent [this _geographicMapCellPositionEvent]
        (var _colorCompositeInterface (:jm_getSource _geographicMapCellPositionEvent))
        (var _layerIndex (JR/i32 (- 1)))
        (var _size (:jm_size (this :f_list)))
        (var _nextColorCompositeInterface nil)
        (do
            (var _index 0)
            (var jbreak false)
            (while (and (not jbreak) (< _index _size))
                (label jcontinue
            (set _nextColorCompositeInterface (:jm_get (this :f_list) _index))
            (if (= _nextColorCompositeInterface _colorCompositeInterface)
                (do
                (set _layerIndex _index)
                (do (set jbreak true) (return jcontinue)))))
                (unless jbreak (set _index (JR/i32 (+ _index 1))))))
        (var _geographicMapCellPosition (:jm_getInstance (this :f_geographicMapCellPositionFactory) (:jm_getGeographicMapCellPosition _geographicMapCellPositionEvent)))
        (var _point (:jm_getPoint _geographicMapCellPosition))
        (if (= _layerIndex (JR/i32 (- 1)))
            (do
            (:jm_add (this :f_list) _colorCompositeInterface)
            (var _basicColor (:jm_getBasicColorP _colorCompositeInterface))
            (:jm_add (this :f_basicColorList) _basicColor)
            (:jm_add (this :f_positionList) _point)
            (set _layerIndex (JR/i32 (- (:jm_size (this :f_basicColorList)) 1))))
            (do
            (:jm_set (this :f_positionList) _layerIndex _point)))))
    
(set jm_paintDots (fn jm_paintDots [this _graphics]
        (var _localPositionList (this :f_positionList))
        (var _localBasicColorList (this :f_basicColorList))
        (var _length (:jm_size _localPositionList))
        (var _point nil)
        (var _basicColor nil)
        (do
            (var _index _length)
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (set _point (:jm_get _localPositionList _index))
            (set _basicColor (:jm_get _localBasicColorList _index))
            (:jm_setColor _graphics (:jm_intValue _basicColor))
            (:jm_setBasicColorP (this :f_animationInterface) _basicColor)
            (:jm_paintXY (this :f_animationInterface) _graphics (JR/i32 (+ (:jm_getX _point) (this :f_x))) (JR/i32 (+ (:jm_getY _point) (this :f_y)))))))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (:jm_paint (this :f_allBinaryTiledLayer) _graphics)
        (:jm_paintDots this _graphics)))

(set jproto (table/setproto @{:jm_init jm_init :jm_onEvent jm_onEvent :jm_onRemoveGeographicMapCellPositionEvent jm_onRemoveGeographicMapCellPositionEvent :jm_onGeographicMapCellPositionEvent jm_onGeographicMapCellPositionEvent :jm_paintDots jm_paintDots :jm_paint jm_paint} AllBinaryLayer/jproto))


