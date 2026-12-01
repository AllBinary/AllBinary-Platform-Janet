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
(import ../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapInterface :as GeographicMapInterface)

# Java class RaceTrackGeographicMapInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getRaceTrackInfo nil)
(var jm_setRaceTrackInfo nil)
(var jm_getRaceTrackData nil)
(var jm_setRaceTrackData nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RaceTrackGeographicMapInterface"} jproto))
    this))

    
(set jm_getRaceTrackInfo (fn jm_getRaceTrackInfo [this]
    (error (JR/newException "AbstractMethodError" "getRaceTrackInfo"))))
    
(set jm_setRaceTrackInfo (fn jm_setRaceTrackInfo [this _aRaceTrackInfo]
    (error (JR/newException "AbstractMethodError" "setRaceTrackInfo"))))
    
(set jm_getRaceTrackData (fn jm_getRaceTrackData [this]
    (error (JR/newException "AbstractMethodError" "getRaceTrackData"))))
    
(set jm_setRaceTrackData (fn jm_setRaceTrackData [this _raceTrackData]
    (error (JR/newException "AbstractMethodError" "setRaceTrackData"))))

(set jproto @{:jm_getRaceTrackInfo jm_getRaceTrackInfo :jm_setRaceTrackInfo jm_setRaceTrackInfo :jm_getRaceTrackData jm_getRaceTrackData :jm_setRaceTrackData jm_setRaceTrackData})


