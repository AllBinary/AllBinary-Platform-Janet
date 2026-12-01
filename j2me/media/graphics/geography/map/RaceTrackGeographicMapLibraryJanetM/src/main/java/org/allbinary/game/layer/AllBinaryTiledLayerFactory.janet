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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- TiledLayerFactory/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/media/graphics/geography/map/racetrack/TiledLayerFactory" "jnew_0" args))
(defn- AllBinaryJ2METiledLayer/jnew_4 [& args] (JR/call jfile "./AllBinaryJ2METiledLayer" "jnew_4" args))

# Java class AllBinaryTiledLayerFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getMiniInstance nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "AllBinaryTiledLayerFactory"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance [this _raceTrackInfo _raceTrackData]
    (label jreturn
        (var _allbinaryTiledLayer nil)
        (var _tiledLayer (:jm_getInstance (TiledLayerFactory/jnew_0) _raceTrackData))
        (set _allbinaryTiledLayer (AllBinaryJ2METiledLayer/jnew_4 (:jm_getId _raceTrackData) _tiledLayer (:jm_getMapArray _raceTrackData) (JR/className ((BasicColorFactory/jm_getInstance) :f_RED))))
        (:jm_setCells _allbinaryTiledLayer (:jm_getMapArray _raceTrackData))
        (return jreturn _allbinaryTiledLayer))))
    
(set jm_getMiniInstance (fn jm_getMiniInstance [this _raceTrackData]
    (label jreturn
        (var _smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
        (var _tiledLayer (:jm_getMiniInstance (TiledLayerFactory/jnew_0) _raceTrackData))
        (var _allbinaryTiledLayer (AllBinaryJ2METiledLayer/jnew_4 (:jm_getAt _smallIntegerSingletonFactory (JR/i32 (+ (JR/i32 (+ (JR/className (:jm_getId _raceTrackData)) 100)) 1))) _tiledLayer (:jm_getMapArray _raceTrackData) (JR/className ((BasicColorFactory/jm_getInstance) :f_RED))))
        (:jm_setCells _allbinaryTiledLayer (:jm_getMapArray _raceTrackData))
        (return jreturn _allbinaryTiledLayer))))

(set jproto @{:jm_getInstance jm_getInstance :jm_getMiniInstance jm_getMiniInstance})


