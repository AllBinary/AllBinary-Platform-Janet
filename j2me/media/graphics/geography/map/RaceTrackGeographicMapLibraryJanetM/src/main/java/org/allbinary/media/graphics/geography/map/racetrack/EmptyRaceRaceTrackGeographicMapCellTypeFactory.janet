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
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- PathFindingNodeCostInfoData/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoData" "jm_getInstance" args))
(import ./RaceTrackGeographicMapCellTypeFactory :as RaceTrackGeographicMapCellTypeFactory)
(defn- RaceTrackGeographicMapCellType/jnew_4 [& args] (JR/call jfile "./RaceTrackGeographicMapCellType" "jnew_4" args))

# Java class EmptyRaceRaceTrackGeographicMapCellTypeFactory
(var jproto nil)
(var jcell_instanceC :jnone)
(var jstatic_instanceC nil)
(var jsetstatic_instanceC nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instanceC (fn jstatic_instanceC []
  (when (= jcell_instanceC :jnone) (set jcell_instanceC (jnew_0)))
  jcell_instanceC))
(set jsetstatic_instanceC (fn jsetstatic_instanceC [value] (set jcell_instanceC value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instanceC)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "EmptyRaceRaceTrackGeographicMapCellTypeFactory"} jproto))
    (JR/superInit this (RaceTrackGeographicMapCellTypeFactory/jnew_0))
        (var _commonStrings (CommonStrings/jm_getInstance))
        (set (this :f_EMPTY_CELL_TYPE) (RaceTrackGeographicMapCellType/jnew_4 (_commonStrings :f_EMPTY) 0 ((PathFindingNodeCostInfoData/jm_getInstance) :f_MAX_NODE_COST) 1))
        (set (this :f_EASY_CELL_TYPE) (RaceTrackGeographicMapCellType/jnew_4 "Easy" 19 1 0))
        (set (this :f_FINISH_LINE_ROAD_CELL_TYPE) (this :f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE))
    this))

(set jproto (table/setproto @{} RaceTrackGeographicMapCellTypeFactory/jproto))


