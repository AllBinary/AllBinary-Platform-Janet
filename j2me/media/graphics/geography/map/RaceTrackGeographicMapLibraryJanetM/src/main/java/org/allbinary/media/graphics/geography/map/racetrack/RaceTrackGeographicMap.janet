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
# package org.allbinary.media.graphics.geography.map.racetrack

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(import ./BaseRaceTrackGeographicMap :as BaseRaceTrackGeographicMap)
(defn- BasicGeographicMapFactory/jnew_0 [& args] (JR/call jfile "./BasicGeographicMapFactory" "jnew_0" args))

# Java class RaceTrackGeographicMap
(var jproto nil)
(var jnew_7 nil)
(var jm_getCustomMapGenerator nil)
(var jm_isValid nil)

    
(set jnew_7 (fn jnew_7 [_raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory _customMapGeneratorBaseFactory]
    (var this (table/setproto @{:jclass "RaceTrackGeographicMap" :f_customMapGenerator nil} jproto))
    
        (JR/superInit this (BaseRaceTrackGeographicMap/jnew_7 _raceTrackInfo _raceTrackData (:jm_getInstance _tiledLayerFactoryInterface _raceTrackInfo _raceTrackData) (:jm_getInstance (BasicGeographicMapFactory/jnew_0) _raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellTypeFactory) _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory))
        (set (this :f_customMapGenerator) (:jm_create _customMapGeneratorBaseFactory this))
    this))
    
(set jm_getCustomMapGenerator (fn jm_getCustomMapGenerator [this]
    (label jreturn
        (return jreturn (this :f_customMapGenerator)))))
    
(set jm_isValid (fn jm_isValid [this _geographicMapCellPosition]
    (label jreturn
        (var _customMapArray (:jm_getCustomMapArray (this :f_customMapGenerator)))
        (if (>= (:jm_getColumn _geographicMapCellPosition) (length (_customMapArray 0)))
            (do
            (var _stringBuffer (StringMaker/jnew_0))
            (:jm_append _stringBuffer "Column: ")
            (:jm_appendint _stringBuffer (:jm_getColumn _geographicMapCellPosition))
            (:jm_append _stringBuffer " not in: ")
            (:jm_appendint _stringBuffer (length (_customMapArray 0)))
            (JR/className (this :f_logUtil))
            (if (= (:jm_getColumn _geographicMapCellPosition) (length (_customMapArray 0)))
                (do
                (return jreturn true))
                (do
                (return jreturn false))))
            (if (> (:jm_getRow _geographicMapCellPosition) (length _customMapArray))
            (do
            (var _stringBuffer (StringMaker/jnew_0))
            (:jm_append _stringBuffer "Row: ")
            (:jm_appendint _stringBuffer (:jm_getRow _geographicMapCellPosition))
            (:jm_append _stringBuffer " not in: ")
            (:jm_appendint _stringBuffer (length _customMapArray))
            (JR/className (this :f_logUtil))
            (if (= (:jm_getRow _geographicMapCellPosition) (length _customMapArray))
                (do
                (return jreturn true))
                (do
                (return jreturn false))))))
        (return jreturn true))))

(set jproto (table/setproto @{:jm_getCustomMapGenerator jm_getCustomMapGenerator :jm_isValid jm_isValid} BaseRaceTrackGeographicMap/jproto))


