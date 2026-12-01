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
# package org.allbinary.media.graphics.geography.pathfinding

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [& args] (JR/call jfile "../../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION" args))

# Java class GeographicMapCellPathHistoryInfo
(var jproto nil)
(var jnew_0 nil)
(var jm_getPreviousGeographicMapCellPosition nil)
(var jm_setPreviousGeographicMapCellPosition nil)
(var jm_getPreviousOnPathGeographicMapCellPosition nil)
(var jm_setPreviousOnPathGeographicMapCellPosition nil)
(var jm_getNextUnvisitedOnPathGeographicMapCellPosition nil)
(var jm_setNextUnvisitedOnPathGeographicMapCellPosition nil)
(var jm_getNextOnPathGeographicMapCellPosition nil)
(var jm_setNextOnPathGeographicMapCellPosition nil)
(var jm_getNextChosenOnPathGeographicMapCellPosition nil)
(var jm_setNextChosenOnPathGeographicMapCellPosition nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "GeographicMapCellPathHistoryInfo" :f_previousGeographicMapCellPosition nil :f_previousOnPathGeographicMapCellPosition nil :f_nextUnvisitedOnPathGeographicMapCellPosition nil :f_nextOnPathGeographicMapCellPosition nil :f_nextChosenOnPathGeographicMapCellPosition nil} jproto))
    (put this :f_previousGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (put this :f_previousOnPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (put this :f_nextUnvisitedOnPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (put this :f_nextOnPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (put this :f_nextChosenOnPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    this))

    
(set jm_getPreviousGeographicMapCellPosition (fn jm_getPreviousGeographicMapCellPosition [this]
    (label jreturn
        (return jreturn (this :f_previousGeographicMapCellPosition)))))
    
(set jm_setPreviousGeographicMapCellPosition (fn jm_setPreviousGeographicMapCellPosition [this _previousGeographicMapCellPosition]
        (set (this :f_previousGeographicMapCellPosition) _previousGeographicMapCellPosition)))
    
(set jm_getPreviousOnPathGeographicMapCellPosition (fn jm_getPreviousOnPathGeographicMapCellPosition [this]
    (label jreturn
        (return jreturn (this :f_previousOnPathGeographicMapCellPosition)))))
    
(set jm_setPreviousOnPathGeographicMapCellPosition (fn jm_setPreviousOnPathGeographicMapCellPosition [this _previousOnPathGeographicMapCellPosition]
        (set (this :f_previousOnPathGeographicMapCellPosition) _previousOnPathGeographicMapCellPosition)))
    
(set jm_getNextUnvisitedOnPathGeographicMapCellPosition (fn jm_getNextUnvisitedOnPathGeographicMapCellPosition [this]
    (label jreturn
        (return jreturn (this :f_nextUnvisitedOnPathGeographicMapCellPosition)))))
    
(set jm_setNextUnvisitedOnPathGeographicMapCellPosition (fn jm_setNextUnvisitedOnPathGeographicMapCellPosition [this _nextUnvisitedOnPathGeographicMapCellPosition]
        (set (this :f_nextUnvisitedOnPathGeographicMapCellPosition) _nextUnvisitedOnPathGeographicMapCellPosition)))
    
(set jm_getNextOnPathGeographicMapCellPosition (fn jm_getNextOnPathGeographicMapCellPosition [this]
    (label jreturn
        (return jreturn (this :f_nextOnPathGeographicMapCellPosition)))))
    
(set jm_setNextOnPathGeographicMapCellPosition (fn jm_setNextOnPathGeographicMapCellPosition [this _nextOnPathGeographicMapCellPosition]
        (set (this :f_nextOnPathGeographicMapCellPosition) _nextOnPathGeographicMapCellPosition)))
    
(set jm_getNextChosenOnPathGeographicMapCellPosition (fn jm_getNextChosenOnPathGeographicMapCellPosition [this]
    (label jreturn
        (return jreturn (this :f_nextChosenOnPathGeographicMapCellPosition)))))
    
(set jm_setNextChosenOnPathGeographicMapCellPosition (fn jm_setNextChosenOnPathGeographicMapCellPosition [this _nextChosenOnPathGeographicMapCellPosition]
        (set (this :f_nextChosenOnPathGeographicMapCellPosition) _nextChosenOnPathGeographicMapCellPosition)))

(set jproto @{:jm_getPreviousGeographicMapCellPosition jm_getPreviousGeographicMapCellPosition :jm_setPreviousGeographicMapCellPosition jm_setPreviousGeographicMapCellPosition :jm_getPreviousOnPathGeographicMapCellPosition jm_getPreviousOnPathGeographicMapCellPosition :jm_setPreviousOnPathGeographicMapCellPosition jm_setPreviousOnPathGeographicMapCellPosition :jm_getNextUnvisitedOnPathGeographicMapCellPosition jm_getNextUnvisitedOnPathGeographicMapCellPosition :jm_setNextUnvisitedOnPathGeographicMapCellPosition jm_setNextUnvisitedOnPathGeographicMapCellPosition :jm_getNextOnPathGeographicMapCellPosition jm_getNextOnPathGeographicMapCellPosition :jm_setNextOnPathGeographicMapCellPosition jm_setNextOnPathGeographicMapCellPosition :jm_getNextChosenOnPathGeographicMapCellPosition jm_getNextChosenOnPathGeographicMapCellPosition :jm_setNextChosenOnPathGeographicMapCellPosition jm_setNextChosenOnPathGeographicMapCellPosition})


