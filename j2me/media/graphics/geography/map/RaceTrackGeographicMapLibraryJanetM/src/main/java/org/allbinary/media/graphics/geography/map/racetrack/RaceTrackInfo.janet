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
(import ../../../../../../../java/lang/Integer :as Integer)

# Java class RaceTrackInfo
(var jproto nil)
(var jnew_8 nil)
(var jm_getId nil)
(var jm_setId nil)
(var jm_getName nil)
(var jm_setName nil)
(var jm_getQualifyTime nil)
(var jm_setQualifyTime nil)
(var jm_getWorstContinuePosition nil)
(var jm_setWorstContinuePosition nil)
(var jm_getTotalLaps nil)
(var jm_setTotalLaps nil)
(var jm_getForegroundBasicColor nil)
(var jm_setForegroundBasicColor nil)
(var jm_getBackgroundBasicColor nil)
(var jm_setBackgroundBasicColor nil)
(var jm_getRaceTrackFrictionProperties nil)
(var jm_setRaceTrackFrictionProperties nil)

    
(set jnew_8 (fn jnew_8 [_id _name _raceTrackFrictionProperties _foregroundBasicColor _backgroundBasicColor _qualifyTime _worstContinuePosition _totalLaps]
    (var this (table/setproto @{:jclass "RaceTrackInfo" :f_id nil :f_name nil :f_raceTrackFrictionProperties nil :f_foregroundBasicColor nil :f_backgroundBasicColor nil :f_qualifyTime 0 :f_worstContinuePosition 0 :f_totalLaps 0} jproto))
    
    
    
    
    
    
    
    
        (set (this :f_id) _id)
        (set (this :f_name) _name)
        (set (this :f_raceTrackFrictionProperties) _raceTrackFrictionProperties)
        (set (this :f_backgroundBasicColor) _backgroundBasicColor)
        (set (this :f_foregroundBasicColor) _foregroundBasicColor)
        (set (this :f_qualifyTime) _qualifyTime)
        (set (this :f_worstContinuePosition) _worstContinuePosition)
        (set (this :f_totalLaps) _totalLaps)
    this))
    
(set jm_getId (fn jm_getId [this]
    (label jreturn
        (return jreturn (this :f_id)))))
    
(set jm_setId (fn jm_setId [this _id]
        (set (this :f_id) _id)))
    
(set jm_getName (fn jm_getName [this]
    (label jreturn
        (return jreturn (this :f_name)))))
    
(set jm_setName (fn jm_setName [this _name]
        (set (this :f_name) _name)))
    
(set jm_getQualifyTime (fn jm_getQualifyTime [this]
    (label jreturn
        (return jreturn (this :f_qualifyTime)))))
    
(set jm_setQualifyTime (fn jm_setQualifyTime [this _qualifyTime]
        (set (this :f_qualifyTime) _qualifyTime)))
    
(set jm_getWorstContinuePosition (fn jm_getWorstContinuePosition [this]
    (label jreturn
        (return jreturn (this :f_worstContinuePosition)))))
    
(set jm_setWorstContinuePosition (fn jm_setWorstContinuePosition [this _worstContinuePosition]
        (set (this :f_worstContinuePosition) _worstContinuePosition)))
    
(set jm_getTotalLaps (fn jm_getTotalLaps [this]
    (label jreturn
        (return jreturn (this :f_totalLaps)))))
    
(set jm_setTotalLaps (fn jm_setTotalLaps [this _totalLaps]
        (set (this :f_totalLaps) _totalLaps)))
    
(set jm_getForegroundBasicColor (fn jm_getForegroundBasicColor [this]
    (label jreturn
        (return jreturn (this :f_foregroundBasicColor)))))
    
(set jm_setForegroundBasicColor (fn jm_setForegroundBasicColor [this _foregroundBasicColor]
        (set (this :f_foregroundBasicColor) _foregroundBasicColor)))
    
(set jm_getBackgroundBasicColor (fn jm_getBackgroundBasicColor [this]
    (label jreturn
        (return jreturn (this :f_backgroundBasicColor)))))
    
(set jm_setBackgroundBasicColor (fn jm_setBackgroundBasicColor [this _backgroundBasicColor]
        (set (this :f_backgroundBasicColor) _backgroundBasicColor)))
    
(set jm_getRaceTrackFrictionProperties (fn jm_getRaceTrackFrictionProperties [this]
    (label jreturn
        (return jreturn (this :f_raceTrackFrictionProperties)))))
    
(set jm_setRaceTrackFrictionProperties (fn jm_setRaceTrackFrictionProperties [this _raceTrackFrictionProperties]
        (set (this :f_raceTrackFrictionProperties) _raceTrackFrictionProperties)))

(set jproto @{:jm_getId jm_getId :jm_setId jm_setId :jm_getName jm_getName :jm_setName jm_setName :jm_getQualifyTime jm_getQualifyTime :jm_setQualifyTime jm_setQualifyTime :jm_getWorstContinuePosition jm_getWorstContinuePosition :jm_setWorstContinuePosition jm_setWorstContinuePosition :jm_getTotalLaps jm_getTotalLaps :jm_setTotalLaps jm_setTotalLaps :jm_getForegroundBasicColor jm_getForegroundBasicColor :jm_setForegroundBasicColor jm_setForegroundBasicColor :jm_getBackgroundBasicColor jm_getBackgroundBasicColor :jm_setBackgroundBasicColor jm_setBackgroundBasicColor :jm_getRaceTrackFrictionProperties jm_getRaceTrackFrictionProperties :jm_setRaceTrackFrictionProperties jm_setRaceTrackFrictionProperties})


