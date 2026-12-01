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
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- BasicGeographicMap/jnew_9 [& args] (JR/call jfile "../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" "jnew_9" args))
(defn- GeographicMapCellPositionBaseFactory/jnew_0 [& args] (JR/call jfile "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory" "jnew_0" args))

# Java class BasicGeographicMapFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "BasicGeographicMapFactory"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance [this _raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellTypeFactory]
    (label jreturn
        (return jreturn (BasicGeographicMap/jnew_9 (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) (JR/i32 (+ (JR/i32 (+ (JR/className (:jm_getId _raceTrackInfo)) 100)) 1))) (:jm_getName _raceTrackInfo) (:jm_getCellTypeIdToGeographicMapCellTypeArray _raceTrackData) (:jm_getMiniInstance _tiledLayerFactoryInterface _raceTrackData) ((BasicColorFactory/jm_getInstance) :f_CLEAR_COLOR) ((BasicColorFactory/jm_getInstance) :f_CLEAR_COLOR) _geographicMapCellPositionFactoryInterface (GeographicMapCellPositionBaseFactory/jnew_0) _geographicMapCellTypeFactory)))))

(set jproto @{:jm_getInstance jm_getInstance})


