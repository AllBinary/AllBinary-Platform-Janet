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
(defn- SimpleTiledLayer/jnew_4 [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/game/SimpleTiledLayer" "jnew_4" args))
(defn- LocalPlayerBuildingEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/building/event/LocalPlayerBuildingEventHandler" "jm_getInstance" args))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- ScrollMapEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/layer/event/ScrollMapEventHandler" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- EventStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/util/event/EventStrings" "jm_getInstance" args))

# Java class VisibleCellPositionsSingleton
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)
(var jm_onEvent nil)
(var jm_onBuildingEvent nil)
(var jm_onMoveEvent nil)
(var jm_addStationaryCellPositions nil)
(var jm_removeStationaryCellPositions nil)
(var jm_update nil)
(var jm_shouldProcess nil)
(var jm_addCellPositions nil)
(var jm_isVisible nil)
(var jm_move nil)
(var jm_paint nil)
(var jm_setSimpleTiledLayer nil)
(var jm_getSimpleTiledLayer nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "VisibleCellPositionsSingleton" :f_stationaryVisibleCellPositions nil :f_visibleCellPositions nil :f_currentlyVisibleCellPositions nil :f_ALL_VISIBLE_TILEDLAYER nil :f_simpleTiledLayer nil :f_paintSimpleTiledLayer nil :f_currentIndex 0} jproto))
    (put this :f_stationaryVisibleCellPositions ((NullUtil/jm_getInstance) :f_NULL_SHORT_ARRAY_ARRAY))
    (put this :f_visibleCellPositions ((NullUtil/jm_getInstance) :f_NULL_SHORT_ARRAY_ARRAY))
    (put this :f_currentlyVisibleCellPositions ((NullUtil/jm_getInstance) :f_NULL_SHORT_ARRAY_ARRAY))
    (put this :f_ALL_VISIBLE_TILEDLAYER (SimpleTiledLayer/jnew_4 0 0 0 0))
    (put this :f_simpleTiledLayer (this :f_ALL_VISIBLE_TILEDLAYER))
    (put this :f_paintSimpleTiledLayer (this :f_ALL_VISIBLE_TILEDLAYER))
    
        (:jm_addListenerInterface (LocalPlayerBuildingEventHandler/jm_getInstance) this)
        (:jm_addListenerInterface (ScrollMapEventHandler/jm_getInstance) this)
    this))
    
(set jm_init (fn jm_init [this _simpleTiledLayer]
        (set (this :f_paintSimpleTiledLayer) (this :f_ALL_VISIBLE_TILEDLAYER))
        (set (this :f_currentIndex) 0)
        (var _rows (:jm_getRows _simpleTiledLayer))
        (var _columns (:jm_getColumns _simpleTiledLayer))
        (set (this :f_stationaryVisibleCellPositions) (seq [jindex1 :range [0 _rows]] (array/new-filled _columns 0)))
        (set (this :f_visibleCellPositions) (seq [jindex1 :range [0 _rows]] (array/new-filled _columns 0)))
        (set (this :f_currentlyVisibleCellPositions) (seq [jindex1 :range [0 _rows]] (array/new-filled _columns 0)))
        (:jm_setSimpleTiledLayer this _simpleTiledLayer)))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
        (ForcedLogUtil/jm_log ((EventStrings/jm_getInstance) :f_PERFORMANCE_MESSAGE) this)))
    
(set jm_onBuildingEvent (fn jm_onBuildingEvent [this _event]
        (set (this :f_paintSimpleTiledLayer) (this :f_simpleTiledLayer))))
    
(set jm_onMoveEvent (fn jm_onMoveEvent [this _scrollMapEvent]
        (:jm_move this (:jm_getDx _scrollMapEvent) (:jm_getDy _scrollMapEvent))))
    
(set jm_addStationaryCellPositions (fn jm_addStationaryCellPositions [this _list]
        (do
            (var _index (JR/i32 (- (:jm_size _list) 1)))
            (while (>= _index 0)
                (do
            (var _cellPosition (:jm_get _list _index))
            (set (((this :f_stationaryVisibleCellPositions) (:jm_getRow _cellPosition)) (:jm_getColumn _cellPosition)) (JR/i32 (+ (((this :f_stationaryVisibleCellPositions) (:jm_getRow _cellPosition)) (:jm_getColumn _cellPosition)) 1))))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_removeStationaryCellPositions (fn jm_removeStationaryCellPositions [this _list]
        (do
            (var _index (JR/i32 (- (:jm_size _list) 1)))
            (while (>= _index 0)
                (do
            (var _cellPosition (:jm_get _list _index))
            (set (((this :f_stationaryVisibleCellPositions) (:jm_getRow _cellPosition)) (:jm_getColumn _cellPosition)) (JR/i32 (- (((this :f_stationaryVisibleCellPositions) (:jm_getRow _cellPosition)) (:jm_getColumn _cellPosition)) 1))))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_update (fn jm_update [this]
        (if (= (this :f_currentIndex) 0)
            (do
            (var _temp (this :f_currentlyVisibleCellPositions))
            (set (this :f_currentlyVisibleCellPositions) (this :f_visibleCellPositions))
            (set (this :f_visibleCellPositions) _temp)
            (do
                (var _index (JR/i32 (- (length (this :f_visibleCellPositions)) 1)))
                (while (>= _index 0)
                    (do
                (do
                    (var _index2 (JR/i32 (- (length ((this :f_visibleCellPositions) 0)) 1)))
                    (while (>= _index2 0)
                        (do
                    (set (((this :f_visibleCellPositions) _index) _index2) (((this :f_stationaryVisibleCellPositions) _index) _index2)))
                        (do (set _index2 (JR/i32 (- _index2 1)))))))
                    (do (set _index (JR/i32 (- _index 1))))))))
        (set (this :f_currentIndex) (JR/i32 (+ (this :f_currentIndex) 1)))
        (if (> (this :f_currentIndex) 10)
            (do
            (set (this :f_currentIndex) 0)))))
    
(set jm_shouldProcess (fn jm_shouldProcess [this]
    (label jreturn
        (if (= (this :f_currentIndex) 0)
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))
    
(set jm_addCellPositions (fn jm_addCellPositions [this _list]
        (do
            (var _index (JR/i32 (- (:jm_size _list) 1)))
            (while (>= _index 0)
                (do
            (var _cellPosition (:jm_get _list _index))
            (set (((this :f_visibleCellPositions) (:jm_getRow _cellPosition)) (:jm_getColumn _cellPosition)) (JR/i32 (+ (((this :f_visibleCellPositions) (:jm_getRow _cellPosition)) (:jm_getColumn _cellPosition)) 1))))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_isVisible (fn jm_isVisible [this _cellPosition]
    (label jreturn
        (if (> (((this :f_visibleCellPositions) (:jm_getRow _cellPosition)) (:jm_getColumn _cellPosition)) 0)
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))
    
(set jm_move (fn jm_move [this _dx _dy]
        (:jm_moveDXY (:jm_getSimpleTiledLayer this) _dx _dy)))
    
(set jm_paint (fn jm_paint [this _graphics]
        (:jm_paint (this :f_paintSimpleTiledLayer) _graphics (this :f_currentlyVisibleCellPositions))))
    
(set jm_setSimpleTiledLayer (fn jm_setSimpleTiledLayer [this _simpleTiledLayer]
        (set (this :f_simpleTiledLayer) _simpleTiledLayer)))
    
(set jm_getSimpleTiledLayer (fn jm_getSimpleTiledLayer [this]
    (label jreturn
        (return jreturn (this :f_simpleTiledLayer)))))

(set jproto @{:jm_init jm_init :jm_onEvent jm_onEvent :jm_onBuildingEvent jm_onBuildingEvent :jm_onMoveEvent jm_onMoveEvent :jm_addStationaryCellPositions jm_addStationaryCellPositions :jm_removeStationaryCellPositions jm_removeStationaryCellPositions :jm_update jm_update :jm_shouldProcess jm_shouldProcess :jm_addCellPositions jm_addCellPositions :jm_isVisible jm_isVisible :jm_move jm_move :jm_paint jm_paint :jm_setSimpleTiledLayer jm_setSimpleTiledLayer :jm_getSimpleTiledLayer jm_getSimpleTiledLayer})


