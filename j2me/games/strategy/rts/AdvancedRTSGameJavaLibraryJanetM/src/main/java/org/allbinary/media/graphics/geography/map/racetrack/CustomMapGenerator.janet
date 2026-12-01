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
# package org.allbinary.media.graphics.geography.map.racetrack

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- WaypointLayer/jm_getStaticType [& args] (JR/call jfile "../../../../../../../org/allbinary/game/layer/waypoint/WaypointLayer" "jm_getStaticType" args))
(defn- AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER [& args] (JR/call jfile "../../../../../../../org/allbinary/layer/AllBinaryLayer" "jstatic_NULL_ALLBINARY_LAYER" args))
(defn- DropCellPositionHistory/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" "jm_getInstance" args))
(import ./CustomMapGeneratorBase :as CustomMapGeneratorBase)

# Java class CustomMapGenerator
(var jproto nil)
(var jnew_1 nil)
(var jm_copyMapIntoCustomMap nil)
(var jm_getCustomType nil)
(var jm_getCustomMapArray nil)

    
(set jnew_1 (fn jnew_1 [_raceTrackGeographicMap]
    (var this (table/setproto @{:jclass "CustomMapGenerator" :f_customMapArray nil :f_raceTrackGeographicMap nil :f_geographicMapCellTypeFactory nil :f_dropCellPositionHistory nil} jproto))
    
    
    
    (put this :f_dropCellPositionHistory (DropCellPositionHistory/jm_getInstance))
    (JR/superInit this (CustomMapGeneratorBase/jnew_0))
        (set (this :f_raceTrackGeographicMap) _raceTrackGeographicMap)
        (set (this :f_geographicMapCellTypeFactory) (:jm_getGeographicMapCellTypeFactory (this :f_raceTrackGeographicMap)))
        (var _mapArray (JR/className (:jm_getRaceTrackData _raceTrackGeographicMap)))
        (var _size2 (length (_mapArray 0)))
        (set (this :f_customMapArray) (seq [jindex1 :range [0 (length _mapArray)]] (array/new-filled _size2 0)))
        (if (or (not= (length _mapArray) (length (this :f_customMapArray))) (not= (length (_mapArray 0)) (length ((this :f_customMapArray) 0))))
            (do
            (error (JR/newException "Exception" "Array Incorrect"))))
    this))
    
(set jm_copyMapIntoCustomMap (fn jm_copyMapIntoCustomMap [this]
        (var _mapArray (JR/className (:jm_getRaceTrackData (this :f_raceTrackGeographicMap))))
        (var _startIndex2 (JR/i32 (- (length (_mapArray 0)) 1)))
        (do
            (var _index (JR/i32 (- (length _mapArray) 1)))
            (while (>= _index 0)
                (do
            (do
                (var _index2 _startIndex2)
                (while (>= _index2 0)
                    (do
                (set (((this :f_customMapArray) _index) _index2) (:jm_getCustomType this _index2 _index ((_mapArray _index) _index2))))
                    (do (set _index2 (JR/i32 (- _index2 1)))))))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_getCustomType (fn jm_getCustomType [this _column _row _currentType]
    (label jreturn
        (var _emptyType (:jm_getEmptyType (this :f_geographicMapCellTypeFactory)))
        (var _geographicMapCellPositionFactory (:jm_getGeographicMapCellPositionFactory (this :f_raceTrackGeographicMap)))
        (var _cellPosition (:jm_getAt _geographicMapCellPositionFactory _column _row))
        (if (:jm_isCellPositionWithDrop (this :f_dropCellPositionHistory) _cellPosition)
            (do
            (var _layer (:jm_getLayerInterface (this :f_dropCellPositionHistory) _cellPosition))
            (if (= _layer (AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER))
                (do
                (return jreturn _emptyType)))
            (var _rtsLayer _layer)
            (if (not (= (:jm_getType _rtsLayer) (WaypointLayer/jm_getStaticType)))
                (do
                (return jreturn _emptyType)))))
        (return jreturn _currentType))))
    
(set jm_getCustomMapArray (fn jm_getCustomMapArray [this]
    (label jreturn
        (return jreturn (this :f_customMapArray)))))

(set jproto (table/setproto @{:jm_copyMapIntoCustomMap jm_copyMapIntoCustomMap :jm_getCustomType jm_getCustomType :jm_getCustomMapArray jm_getCustomMapArray} CustomMapGeneratorBase/jproto))


