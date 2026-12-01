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
(import ../../../../org/allbinary/animation/Animation :as Animation)
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- CanvasStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/CanvasStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [& args] (JR/call jfile "../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION" args))
(defn- AllBinaryGameLayerManager/jm_getNullInstance [& args] (JR/call jfile "./AllBinaryGameLayerManager" "jm_getNullInstance" args))

# Java class PathAnimation
(var jproto nil)
(var jnew_2 nil)
(var jm_setAllBinaryGameLayerManager nil)
(var jm_nextFrame nil)
(var jm_paintXY nil)

    
(set jnew_2 (fn jnew_2 [_pathFindingLayer _linePathAnimation]
    (var this (table/setproto @{:jclass "PathAnimation" :f_logUtil nil :f_linePathAnimation nil :f_pathFindingLayer nil :f_allBinaryGameLayerManagerP nil :f_startColor nil :f_middleColor nil :f_endColor nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    
    (put this :f_allBinaryGameLayerManagerP (AllBinaryGameLayerManager/jm_getNullInstance))
    (put this :f_startColor ((BasicColorFactory/jm_getInstance) :f_RED))
    (put this :f_middleColor ((BasicColorFactory/jm_getInstance) :f_BLUE))
    (put this :f_endColor ((BasicColorFactory/jm_getInstance) :f_GREEN))
    (JR/superInit this (Animation/jnew_0))
        (set (this :f_pathFindingLayer) _pathFindingLayer)
        (set (this :f_linePathAnimation) _linePathAnimation)
    this))
    
(set jm_setAllBinaryGameLayerManager (fn jm_setAllBinaryGameLayerManager [this _allBinaryGameLayerManager]
        (set (this :f_allBinaryGameLayerManagerP) _allBinaryGameLayerManager)))
    
(set jm_nextFrame (fn jm_nextFrame [this]
    nil))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (try
            (do
            (var _waypointBehaviorBase (:jm_getWaypointBehavior (this :f_pathFindingLayer)))
            (if (not (nil? _waypointBehaviorBase))
                (do
                (var _geographicMapCellHistory (:jm_getCurrentGeographicMapCellHistory _waypointBehaviorBase))
                (var _list (:jm_getTracked _geographicMapCellHistory))
                (var _size (:jm_size _list))
                (if (> _size 0)
                    (do
                    (var _geographicMapCompositeInterface (this :f_allBinaryGameLayerManagerP))
                    (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
                    (var _tiledLayer (:jm_getAllBinaryTiledLayer _geographicMapInterface))
                    (var _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
                    (var _nextPoint nil)
                    (var _point nil)
                    (var _start (JR/i32 (- _size 2)))
                    (do
                        (var _index 0)
                        (while (< _index (JR/i32 (- _size 1)))
                            (do
                        (if (= _index _start)
                            (do
                            (:jm_setBasicColorP this (this :f_startColor))
                            (JR/className (this :f_basicSetColorUtil)))
                            (if (:jm_isVisited _geographicMapCellHistory _geographicMapCellPosition)
                            (do
                            (:jm_setBasicColorP this (this :f_endColor))
                            (JR/className (this :f_basicSetColorUtil)))
                            (do
                            (:jm_setBasicColorP this (this :f_middleColor))
                            (JR/className (this :f_basicSetColorUtil)))))
                        (set _geographicMapCellPosition (:jm_get _list _index))
                        (set _point (:jm_getMidPoint _geographicMapCellPosition))
                        (set _geographicMapCellPosition (:jm_get _list (JR/i32 (+ _index 1))))
                        (set _nextPoint (:jm_getMidPoint _geographicMapCellPosition))
                        (:jm_paint (this :f_linePathAnimation) _graphics _point _nextPoint _tiledLayer))
                            (do (set _index (JR/i32 (+ _index 1)))))))))))
            ([_e] (do
            (:jm_putF (this :f_logUtil) "Cleared Target" this ((CanvasStrings/jm_getInstance) :f_PAINT)))))))

(set jproto (table/setproto @{:jm_setAllBinaryGameLayerManager jm_setAllBinaryGameLayerManager :jm_nextFrame jm_nextFrame :jm_paintXY jm_paintXY} Animation/jproto))


