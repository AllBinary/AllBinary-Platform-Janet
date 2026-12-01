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
(defn- RaceTrackGeographicMapCellType/jnew_4 [& args] (JR/call jfile "./RaceTrackGeographicMapCellType" "jnew_4" args))

# Java class RaceTrackGeographicMapCellTypes
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RaceTrackGeographicMapCellTypes" :f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE nil :f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE nil :f_TOP_LEFT_TURN_ROAD_CELL_TYPE nil :f_TOP_RIGHT_TURN_ROAD_CELL_TYPE nil :f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE nil :f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE nil :f_START_LINE_ROAD_CELL_TYPE nil :f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE nil} jproto))
    
    
    
    
    
    
    
    
        (set (this :f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE) (RaceTrackGeographicMapCellType/jnew_4 "Bottom Left Turn" 1 1 0))
        (set (this :f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE) (RaceTrackGeographicMapCellType/jnew_4 "Bottom Right Turn" 2 1 0))
        (set (this :f_TOP_LEFT_TURN_ROAD_CELL_TYPE) (RaceTrackGeographicMapCellType/jnew_4 "Top Left Turn" 3 1 0))
        (set (this :f_TOP_RIGHT_TURN_ROAD_CELL_TYPE) (RaceTrackGeographicMapCellType/jnew_4 "Top Right Turne" 4 1 0))
        (set (this :f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE) (RaceTrackGeographicMapCellType/jnew_4 "Horizontal Straight" 5 1 0))
        (set (this :f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE) (RaceTrackGeographicMapCellType/jnew_4 "Vertical Straight" 6 1 0))
        (set (this :f_START_LINE_ROAD_CELL_TYPE) (RaceTrackGeographicMapCellType/jnew_4 "Start Line" 7 1 0))
        (set (this :f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE) (RaceTrackGeographicMapCellType/jnew_4 "Finish Line" 8 1 0))
    this))

(set jproto @{})


