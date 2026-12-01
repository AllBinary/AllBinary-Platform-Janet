# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

# Java class GeographicMapCellPositionAreaBase
(var jproto nil)
(var jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE :jnone)
(var jstatic_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE nil)
(var jsetstatic_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE nil)
(var jnew_0 nil)
(var jm_getNextSurroundingGeographicMapCellPosition nil)
(var jm_getOccupyingGeographicMapCellPositionList nil)
(var jm_getSurroundingGeographicMapCellPositionList nil)
(var jm_update nil)

(set jstatic_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE (fn jstatic_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE []
  (when (= jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE :jnone) (set jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE (jnew_0)))
  jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE))
(set jsetstatic_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE (fn jsetstatic_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE [value] (set jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "GeographicMapCellPositionAreaBase"} jproto))
    this))

    
(set jm_getNextSurroundingGeographicMapCellPosition (fn jm_getNextSurroundingGeographicMapCellPosition [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getOccupyingGeographicMapCellPositionList (fn jm_getOccupyingGeographicMapCellPositionList [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getSurroundingGeographicMapCellPositionList (fn jm_getSurroundingGeographicMapCellPositionList [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_update (fn jm_update [this _geographicMapInterface]
        (error (JR/newException "RuntimeException"))))

(set jproto @{:jm_getNextSurroundingGeographicMapCellPosition jm_getNextSurroundingGeographicMapCellPosition :jm_getOccupyingGeographicMapCellPositionList jm_getOccupyingGeographicMapCellPositionList :jm_getSurroundingGeographicMapCellPositionList jm_getSurroundingGeographicMapCellPositionList :jm_update jm_update})


