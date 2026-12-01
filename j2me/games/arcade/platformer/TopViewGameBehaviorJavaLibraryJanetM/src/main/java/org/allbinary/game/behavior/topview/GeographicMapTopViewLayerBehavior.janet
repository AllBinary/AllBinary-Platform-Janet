# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.behavior.topview

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION" args))
(import ./TopViewGameLayerBehavior :as TopViewGameLayerBehavior)

# Java class GeographicMapTopViewLayerBehavior
(var jproto nil)
(var jnew_1 nil)
(var jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation nil)
(var jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap nil)
(var jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap nil)
(var jm_gravity nil)
(var jm_left nil)
(var jm_move nil)
(var jm_moveAndLand nil)
(var jm_right nil)
(var jm_hasSolidBlock nil)
(var jm_isOffMap nil)

    
(set jnew_1 (fn jnew_1 [_maxGravityActionIndex]
    (var this (table/setproto @{:jclass "GeographicMapTopViewLayerBehavior"} jproto))
        (JR/superInit this (TopViewGameLayerBehavior/jnew_1 _maxGravityActionIndex))
    this))
    
(set jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation (fn jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation [this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y]
    (label jreturn
        (return jreturn (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
    
(set jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap (fn jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap [this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer]
    (label jreturn
        (return jreturn (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
    
(set jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap (fn jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap [this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPositionList _velocityProperties _layer]
    (label jreturn
        (return jreturn (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
    
(set jm_gravity (fn jm_gravity [this _velocityProperties _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition]
    nil))
    
(set jm_left (fn jm_left [this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer]
    nil))
    
(set jm_move (fn jm_move [this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y]
    (label jreturn
        (return jreturn false))))
    
(set jm_moveAndLand (fn jm_moveAndLand [this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer _x _y]
    nil))
    
(set jm_right (fn jm_right [this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer]
    nil))
    
(set jm_hasSolidBlock (fn jm_hasSolidBlock [this _geographicMapInterfaceArray _geographicMapCellTypeArray]
    (label jreturn
        (var _size (length _geographicMapInterfaceArray))
        (var _basicTopViewGeographicMapCellTypeFactory nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _basicTopViewGeographicMapCellTypeFactory (JR/className (_geographicMapInterfaceArray _index)))
            (if (JR/className (_basicTopViewGeographicMapCellTypeFactory :f_BLOCK_CELL_TYPE))
                (do
                (return jreturn true))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn false))))
    
(set jm_isOffMap (fn jm_isOffMap [this _geographicMapInterfaceArray _geographicMapCellTypeArray]
    (label jreturn
        (var _size (length _geographicMapInterfaceArray))
        (var _basicTopViewGeographicMapCellTypeFactory nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _basicTopViewGeographicMapCellTypeFactory (JR/className (_geographicMapInterfaceArray _index)))
            (if (JR/className (_basicTopViewGeographicMapCellTypeFactory :f_OFF_MAP_CELL_TYPE))
                (do
                (return jreturn true))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn false))))

(set jproto (table/setproto @{:jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap :jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap :jm_gravity jm_gravity :jm_left jm_left :jm_move jm_move :jm_moveAndLand jm_moveAndLand :jm_right jm_right :jm_hasSolidBlock jm_hasSolidBlock :jm_isOffMap jm_isOffMap} TopViewGameLayerBehavior/jproto))


