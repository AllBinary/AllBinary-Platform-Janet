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
(import ./RaceTrackGeographicMapInterfaceFactoryInterface :as RaceTrackGeographicMapInterfaceFactoryInterface)

# Java class MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getFirstWaveWithTrack nil)
(var jm_getTotalTracks nil)
(var jm_getTotalLevels nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface"} jproto))
    this))

    
(set jm_getFirstWaveWithTrack (fn jm_getFirstWaveWithTrack [this _track]
    (error (JR/newException "AbstractMethodError" "getFirstWaveWithTrack"))))
    
(set jm_getTotalTracks (fn jm_getTotalTracks [this]
    (error (JR/newException "AbstractMethodError" "getTotalTracks"))))
    
(set jm_getTotalLevels (fn jm_getTotalLevels [this]
    (error (JR/newException "AbstractMethodError" "getTotalLevels"))))

(set jproto @{:jm_getFirstWaveWithTrack jm_getFirstWaveWithTrack :jm_getTotalTracks jm_getTotalTracks :jm_getTotalLevels jm_getTotalLevels})


