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
# package org.allbinary.media.graphics.geography.map.racetrack.drop

(import ../../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- GeographicMapCellTypeFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory" "jm_getInstance" args))
(import ../../../../../../../../org/allbinary/media/graphics/geography/map/drop/BaseDropCellPositionGenerator :as BaseDropCellPositionGenerator)
(defn- NullRaceTrackGeographicMap/jstatic_NULL_RACE_TRACK_GEOGRAPHIC_MAP [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/NullRaceTrackGeographicMap" "jstatic_NULL_RACE_TRACK_GEOGRAPHIC_MAP" args))
(defn- RaceTrackRoadsGeographicMapCellHistoryFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory" "jm_getInstance" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))

# Java class RaceTrackDropCellPositionGenerator
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_isDropAllowedAt nil)
(var jm_update nil)
(var jm_processTick nil)
(var jm_drop nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RaceTrackDropCellPositionGenerator" :f_list nil :f_timeDelayHelper nil :f_STRAIGHTAWAY 0 :f_raceTrackGeographicMap nil :f_raceTrackGeographicMapCellTypeFactory nil :f_basicArrayListUtil nil} jproto))
    (put this :f_list (BasicArrayListD/jnew_0))
    
    (put this :f_STRAIGHTAWAY 4)
    (put this :f_raceTrackGeographicMap (NullRaceTrackGeographicMap/jstatic_NULL_RACE_TRACK_GEOGRAPHIC_MAP))
    (put this :f_raceTrackGeographicMapCellTypeFactory (GeographicMapCellTypeFactory/jm_getInstance))
    (put this :f_basicArrayListUtil (BasicArrayListUtil/jm_getInstance))
    (JR/superInit this (BaseDropCellPositionGenerator/jnew_0))
        (set (this :f_timeDelayHelper) (TimeDelayHelper/jnew_1 10000))
    this))
    
(set jm_init (fn jm_init [this]
        (:jm_clear (this :f_list))))
    
(set jm_isDropAllowedAt (fn jm_isDropAllowedAt [this _geographicMapCellPosition]
    (label jreturn
        (var _raceTrackGeographicMapCellType (:jm_getCellTypeAt (this :f_raceTrackGeographicMap) _geographicMapCellPosition))
        (var _raceTrackGeographicMapCellTypeFactory (this :f_raceTrackGeographicMapCellTypeFactory))
        (if (or (= _raceTrackGeographicMapCellType (_raceTrackGeographicMapCellTypeFactory :f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE)) (= _raceTrackGeographicMapCellType (_raceTrackGeographicMapCellTypeFactory :f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE)))
            (do
            (return jreturn true)))
        (return jreturn false))))
    
(set jm_update (fn jm_update [this _allBinaryGameLayerManager _geographicMapInterface]
        (:jm_init this)
        (var _baseRaceTrackGeographicMap _geographicMapInterface)
        (set (this :f_raceTrackGeographicMap) _baseRaceTrackGeographicMap)
        (set (this :f_raceTrackGeographicMapCellTypeFactory) (:jm_getGeographicMapCellTypeFactory _baseRaceTrackGeographicMap))
        (var _roadGeographicMapCellHistory (RaceTrackRoadsGeographicMapCellHistoryFactory/jm_getInstance))
        (var _trackedList (:jm_getTracked _roadGeographicMapCellHistory))
        (var _geographicMapCellPosition nil)
        (var _lastIndex (JR/i32 (- (:jm_size _trackedList) 1)))
        (var _total 0)
        (var _ahead 0)
        (do
            (var _index _lastIndex)
            (while (> _index 0)
                (do
            (set _geographicMapCellPosition (:jm_get _trackedList _index))
            (set _total 0)
            (set _ahead _index)
            (do
                (var jbreak false)
                (while (and (not jbreak) (:jm_isDropAllowedAt this (:jm_get _trackedList _ahead)))
                    (label jcontinue
                (set _total (JR/i32 (+ _total 1)))
                (if (> _total (this :f_STRAIGHTAWAY))
                    (do
                    (:jm_add (this :f_list) _geographicMapCellPosition)
                    (do (set jbreak true) (return jcontinue))))
                (set _ahead (JR/i32 (+ _ahead 1)))
                (if (> _ahead _lastIndex)
                    (do
                    (do (set jbreak true) (return jcontinue))))))))
                (do (set _index (JR/i32 (- _index 1))))))
        (var _size (:jm_size (this :f_list)))
        (do
            (var _index (JR/i32 (- _size 1)))
            (while (>= _index 0)
                (do
            (:jm_drop this _allBinaryGameLayerManager _index))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_processTick (fn jm_processTick [this _allBinaryLayerManager]
        (if (:jm_isTime (this :f_timeDelayHelper) ((GameTickTimeDelayHelperFactory/jm_getInstance) :f_startTime))
            (do
            (var _index (:jm_getRandomIndex (this :f_basicArrayListUtil) (this :f_list)))
            (:jm_drop this _allBinaryLayerManager _index)))))
    
(set jm_drop (fn jm_drop [this _allBinaryLayerManager _index]
        (error (JR/newException "Exception" ((CommonStrings/jm_getInstance) :f_NOT_IMPLEMENTED)))))

(set jproto (table/setproto @{:jm_init jm_init :jm_isDropAllowedAt jm_isDropAllowedAt :jm_update jm_update :jm_processTick jm_processTick :jm_drop jm_drop} BaseDropCellPositionGenerator/jproto))


