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
(import ../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType :as GeographicMapCellType)

# Java class RaceTrackGeographicMapCellType
(var jproto nil)
(var jnew_4 nil)
(var jm_getTravelCost nil)

    
(set jnew_4 (fn jnew_4 [_name _type _travelCost _reset]
    (var this (table/setproto @{:jclass "RaceTrackGeographicMapCellType" :f_name nil :f_travelCost 0} jproto))
    
    
        (JR/superInit this (GeographicMapCellType/jnew_2 _type _reset))
        (set (this :f_name) _name)
        (set (this :f_travelCost) _travelCost)
    this))
    
(set jm_getTravelCost (fn jm_getTravelCost [this]
    (label jreturn
        (return jreturn (this :f_travelCost)))))

(set jproto (table/setproto @{:jm_getTravelCost jm_getTravelCost} GeographicMapCellType/jproto))


