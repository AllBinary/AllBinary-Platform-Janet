# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- BasicGeographicMap/jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY [& args] (JR/call jfile "../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" "jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY" args))
(defn- GeographicMapCellType/jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY [& args] (JR/call jfile "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY" args))
(import ./AllBinaryGameLayerManager :as AllBinaryGameLayerManager)

# Java class FakeLayerManager
(var jproto nil)
(var jnew_1 nil)
(var jm_getGeographicMapInterface nil)
(var jm_setGeographicMapInterface nil)
(var jm_geographicMapCellTypeArray nil)

    
(set jnew_1 (fn jnew_1 [_gameInfo]
    (var this (table/setproto @{:jclass "FakeLayerManager" :f_geographicMapInterfaceArray nil :f_cachedGeographicMapCellTypes nil} jproto))
    (put this :f_geographicMapInterfaceArray (BasicGeographicMap/jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY))
    (put this :f_cachedGeographicMapCellTypes (GeographicMapCellType/jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY))
        (JR/superInit this (AllBinaryGameLayerManager/jnew_3 ((BasicColorFactory/jm_getInstance) :f_BLACK) ((BasicColorFactory/jm_getInstance) :f_WHITE) _gameInfo))
    this))
    
(set jm_getGeographicMapInterface (fn jm_getGeographicMapInterface [this]
    (label jreturn
        (return jreturn (this :f_geographicMapInterfaceArray)))))
    
(set jm_setGeographicMapInterface (fn jm_setGeographicMapInterface [this _geographicMapInterfaceArray]
        (set (this :f_geographicMapInterfaceArray) _geographicMapInterfaceArray)
        (set (this :f_cachedGeographicMapCellTypes) (array/new-filled (length (this :f_geographicMapInterfaceArray)) nil))))
    
(set jm_geographicMapCellTypeArray (fn jm_geographicMapCellTypeArray [this]
    (label jreturn
        (return jreturn (this :f_cachedGeographicMapCellTypes)))))

(set jproto (table/setproto @{:jm_getGeographicMapInterface jm_getGeographicMapInterface :jm_setGeographicMapInterface jm_setGeographicMapInterface :jm_geographicMapCellTypeArray jm_geographicMapCellTypeArray} AllBinaryGameLayerManager/jproto))


