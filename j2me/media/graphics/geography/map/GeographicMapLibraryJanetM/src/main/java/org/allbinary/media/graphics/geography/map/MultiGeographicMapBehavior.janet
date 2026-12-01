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
# package org.allbinary.media.graphics.geography.map

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GeographicMapCellType/jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE [& args] (JR/call jfile "./GeographicMapCellType" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE" args))

# Java class MultiGeographicMapBehavior
(var jproto nil)
(var jnew_0 nil)
(var jm_getCellTypeAt nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "MultiGeographicMapBehavior"} jproto))
    this))

    
(set jm_getCellTypeAt (fn jm_getCellTypeAt [this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition]
    (label jreturn
        (var _size (length _geographicMapInterfaceArray))
        (var _cellType (GeographicMapCellType/jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE))
        (do
            (var _index _size)
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (set _cellType (JR/className (_geographicMapInterfaceArray _index)))
            (set (_geographicMapCellTypeArray _index) _cellType))))
        (return jreturn _geographicMapCellTypeArray))))

(set jproto @{:jm_getCellTypeAt jm_getCellTypeAt})


