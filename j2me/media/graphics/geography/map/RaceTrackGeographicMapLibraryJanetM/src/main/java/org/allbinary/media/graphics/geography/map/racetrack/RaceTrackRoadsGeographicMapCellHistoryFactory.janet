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
(defn- GeographicMapCellHistory/jnew_0 [& args] (JR/call jfile "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory" "jnew_0" args))

# Java class RaceTrackRoadsGeographicMapCellHistoryFactory
(var jproto nil)
(var jcell_geographicMapCellHistory :jnone)
(var jstatic_geographicMapCellHistory nil)
(var jsetstatic_geographicMapCellHistory nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_geographicMapCellHistory (fn jstatic_geographicMapCellHistory []
  (when (= jcell_geographicMapCellHistory :jnone) (set jcell_geographicMapCellHistory (GeographicMapCellHistory/jnew_0)))
  jcell_geographicMapCellHistory))
(set jsetstatic_geographicMapCellHistory (fn jsetstatic_geographicMapCellHistory [value] (set jcell_geographicMapCellHistory value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RaceTrackRoadsGeographicMapCellHistoryFactory"} jproto))
    this))
    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_geographicMapCellHistory)))))

(set jproto @{})


