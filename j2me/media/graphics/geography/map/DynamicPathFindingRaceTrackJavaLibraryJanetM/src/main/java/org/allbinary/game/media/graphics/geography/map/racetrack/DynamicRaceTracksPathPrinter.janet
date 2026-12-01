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
# package org.allbinary.game.media.graphics.geography.map.racetrack

(import ../../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- RaceTrackRoadsGeographicMapCellHistoryFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory" "jm_getInstance" args))
(import ../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTracksPathPrinter :as RaceTracksPathPrinter)
(defn- PathGenerator/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathGenerator" "jm_getInstance" args))
(import ../../../../../../../../java/lang/System :as System)

# Java class DynamicRaceTracksPathPrinter
(var jproto nil)
(var jnew_0 nil)
(var jm_printAllPaths nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "DynamicRaceTracksPathPrinter" :f_logUtil nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (JR/superInit this (RaceTracksPathPrinter/jnew_0))
    this))

    
(set jm_printAllPaths (fn jm_printAllPaths [this _raceTrackGeographicMapInterfaceFactoryInterface _pathFindingInfo _size]
        (try
            (do
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (var _geographicMapInterface (:jm_getTrackInstance _raceTrackGeographicMapInterfaceFactoryInterface (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) _index)))
                (var _list (:jm_createList (PathGenerator/jm_getInstance) _geographicMapInterface (RaceTrackRoadsGeographicMapCellHistoryFactory/jm_getInstance) _pathFindingInfo 10))
                (print (string "Track " (JR/str _index)))
                (:jm_printPaths this _list))
                    (do (set _index (JR/i32 (+ _index 1)))))))
            ([_e] (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (:jm_put (this :f_logUtil) (_commonStrings :f_EXCEPTION) this (_commonStrings :f_PROCESS) _e))))))

(set jproto (table/setproto @{:jm_printAllPaths jm_printAllPaths} RaceTracksPathPrinter/jproto))


