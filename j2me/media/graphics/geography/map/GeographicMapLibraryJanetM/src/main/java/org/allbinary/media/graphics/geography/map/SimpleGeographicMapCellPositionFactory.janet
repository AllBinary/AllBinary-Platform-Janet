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
(defn- GeographicMapCellPosition/jnew_6 [& args] (JR/call jfile "./GeographicMapCellPosition" "jnew_6" args))

# Java class SimpleGeographicMapCellPositionFactory
(var jproto nil)
(var jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION :jnone)
(var jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION nil)
(var jsetstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION (fn jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION []
  (when (= jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION :jnone) (set jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION (GeographicMapCellPosition/jnew_6 (JR/i32 (- 1)) (JR/i32 (- 1)) (JR/i32 (- 1)) (JR/i32 (- 1)) (JR/i32 (- 1)) (JR/i32 (- 1)))))
  jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
(set jsetstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION (fn jsetstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [value] (set jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "SimpleGeographicMapCellPositionFactory"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance [this _geographicMapInterface _i_column _i_row _columns _rows _width _height]
    (label jreturn
        (return jreturn (GeographicMapCellPosition/jnew_6 _i_column _i_row _columns _rows _width _height)))))

(set jproto @{:jm_getInstance jm_getInstance})


