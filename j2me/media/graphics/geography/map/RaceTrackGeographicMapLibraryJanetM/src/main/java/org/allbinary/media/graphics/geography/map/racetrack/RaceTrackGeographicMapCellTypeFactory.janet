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
(defn- GeographicMapCellType/jnew_2 [& args] (JR/call jfile "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" "jnew_2" args))
(defn- GeographicMapCellType/jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE [& args] (JR/call jfile "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE" args))
(import ../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory :as GeographicMapCellTypeFactory)
(defn- RaceTrackGeographicMapCellTypes/jm_getInstance [& args] (JR/call jfile "./RaceTrackGeographicMapCellTypes" "jm_getInstance" args))

# Java class RaceTrackGeographicMapCellTypeFactory
(var jproto nil)
(var jcell_instanceC :jnone)
(var jstatic_instanceC nil)
(var jsetstatic_instanceC nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getStartType nil)
(var jm_getEndType nil)
(var jm_getEmptyType nil)
(var jm_isPath nil)

(set jstatic_instanceC (fn jstatic_instanceC []
  (when (= jcell_instanceC :jnone) (set jcell_instanceC (jnew_0)))
  jcell_instanceC))
(set jsetstatic_instanceC (fn jsetstatic_instanceC [value] (set jcell_instanceC value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instanceC)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RaceTrackGeographicMapCellTypeFactory" :f_EMPTY_CELL_TYPE nil :f_EASY_CELL_TYPE nil :f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE nil :f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE nil :f_TOP_LEFT_TURN_ROAD_CELL_TYPE nil :f_TOP_RIGHT_TURN_ROAD_CELL_TYPE nil :f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE nil :f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE nil :f_START_LINE_ROAD_CELL_TYPE nil :f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE nil :f_FINISH_LINE_ROAD_CELL_TYPE nil} jproto))
    (put this :f_EMPTY_CELL_TYPE (GeographicMapCellType/jnew_2 0 (JR/i32 (- 1))))
    (put this :f_EASY_CELL_TYPE (this :f_EMPTY_CELL_TYPE))
    
    
    
    
    
    
    
    
    (put this :f_FINISH_LINE_ROAD_CELL_TYPE (GeographicMapCellType/jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE))
    (JR/superInit this (GeographicMapCellTypeFactory/jnew_0))
        (var _raceTrackGeographicMapCellTypes (RaceTrackGeographicMapCellTypes/jm_getInstance))
        (set (this :f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE) (_raceTrackGeographicMapCellTypes :f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE))
        (set (this :f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE) (_raceTrackGeographicMapCellTypes :f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE))
        (set (this :f_TOP_LEFT_TURN_ROAD_CELL_TYPE) (_raceTrackGeographicMapCellTypes :f_TOP_LEFT_TURN_ROAD_CELL_TYPE))
        (set (this :f_TOP_RIGHT_TURN_ROAD_CELL_TYPE) (_raceTrackGeographicMapCellTypes :f_TOP_RIGHT_TURN_ROAD_CELL_TYPE))
        (set (this :f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE) (_raceTrackGeographicMapCellTypes :f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE))
        (set (this :f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE) (_raceTrackGeographicMapCellTypes :f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE))
        (set (this :f_START_LINE_ROAD_CELL_TYPE) (_raceTrackGeographicMapCellTypes :f_START_LINE_ROAD_CELL_TYPE))
        (set (this :f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE) (_raceTrackGeographicMapCellTypes :f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE))
    this))
    
(set jm_getStartType (fn jm_getStartType [this]
    (label jreturn
        (return jreturn (:jm_getType (this :f_START_LINE_ROAD_CELL_TYPE))))))
    
(set jm_getEndType (fn jm_getEndType [this]
    (label jreturn
        (return jreturn (:jm_getType (this :f_FINISH_LINE_ROAD_CELL_TYPE))))))
    
(set jm_getEmptyType (fn jm_getEmptyType [this]
    (label jreturn
        (return jreturn (:jm_getType (this :f_EMPTY_CELL_TYPE))))))
    
(set jm_isPath (fn jm_isPath [this _cellType]
    (label jreturn
        (if (and (not= _cellType (this :f_EMPTY_CELL_TYPE)) (not= _cellType (this :f_EASY_CELL_TYPE)))
            (do
            (return jreturn true)))
        (return jreturn false))))

(set jproto (table/setproto @{:jm_getStartType jm_getStartType :jm_getEndType jm_getEndType :jm_getEmptyType jm_getEmptyType :jm_isPath jm_isPath} GeographicMapCellTypeFactory/jproto))


