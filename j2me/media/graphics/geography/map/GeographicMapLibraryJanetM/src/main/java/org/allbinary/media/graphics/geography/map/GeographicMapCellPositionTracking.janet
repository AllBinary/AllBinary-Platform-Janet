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
# package org.allbinary.media.graphics.geography.map

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [& args] (JR/call jfile "./SimpleGeographicMapCellPositionFactory" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION" args))
(defn- GeographicMapCellType/jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE [& args] (JR/call jfile "./GeographicMapCellType" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE" args))

# Java class GeographicMapCellPositionTracking
(var jproto nil)
(var jnew_0 nil)
(var jm_getCurrentOverCellType nil)
(var jm_updateStart nil)
(var jm_updateEnd nil)
(var jm_getPreviousGeographicMapCellPosition nil)
(var jm_getCurrentGeographicMapCellPosition nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "GeographicMapCellPositionTracking" :f_currentGeographicMapCellPosition nil :f_previousGeographicMapCellPosition nil :f_newGeographicMapCellPosition nil :f_currentCellType nil} jproto))
    (put this :f_currentGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (put this :f_previousGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (put this :f_newGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (put this :f_currentCellType (GeographicMapCellType/jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE))
    this))
    
(set jm_getCurrentOverCellType (fn jm_getCurrentOverCellType [this _geographicMap]
    (label jreturn
        (var _geographicMapCellPosition (this :f_currentGeographicMapCellPosition))
        (if (not= _geographicMapCellPosition (this :f_previousGeographicMapCellPosition))
            (do
            (set (this :f_currentCellType) (:jm_getCellTypeAt _geographicMap _geographicMapCellPosition))))
        (return jreturn (this :f_currentCellType)))))
    
(set jm_updateStart (fn jm_updateStart [this _gameCanvasInterface _layer]
    (label jreturn
        (if (not= _gameCanvasInterface (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (var _geographicMapCompositeInterface (:jm_getLayerManager _gameCanvasInterface))
            (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
            (set (this :f_newGeographicMapCellPosition) (:jm_getCellPositionAtXY _geographicMapInterface (JR/i32 (+ (:jm_getXP _layer) (:jm_getHalfWidth _layer))) (JR/i32 (+ (:jm_getYP _layer) (:jm_getHalfHeight _layer)))))
            (if (not= (this :f_newGeographicMapCellPosition) (this :f_currentGeographicMapCellPosition))
                (do
                (set (this :f_currentGeographicMapCellPosition) (this :f_newGeographicMapCellPosition))
                (return jreturn true)))))
        (return jreturn false))))
    
(set jm_updateEnd (fn jm_updateEnd [this]
    (label jreturn
        (if (not= (this :f_currentGeographicMapCellPosition) (this :f_previousGeographicMapCellPosition))
            (do
            (set (this :f_previousGeographicMapCellPosition) (this :f_currentGeographicMapCellPosition))
            (return jreturn true)))
        (return jreturn false))))
    
(set jm_getPreviousGeographicMapCellPosition (fn jm_getPreviousGeographicMapCellPosition [this]
    (label jreturn
        (return jreturn (this :f_previousGeographicMapCellPosition)))))
    
(set jm_getCurrentGeographicMapCellPosition (fn jm_getCurrentGeographicMapCellPosition [this]
    (label jreturn
        (return jreturn (this :f_currentGeographicMapCellPosition)))))

(set jproto @{:jm_getCurrentOverCellType jm_getCurrentOverCellType :jm_updateStart jm_updateStart :jm_updateEnd jm_updateEnd :jm_getPreviousGeographicMapCellPosition jm_getPreviousGeographicMapCellPosition :jm_getCurrentGeographicMapCellPosition jm_getCurrentGeographicMapCellPosition})


