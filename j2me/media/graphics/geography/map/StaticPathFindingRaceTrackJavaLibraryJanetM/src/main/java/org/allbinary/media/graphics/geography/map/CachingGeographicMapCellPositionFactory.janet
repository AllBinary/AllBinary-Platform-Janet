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
(defn- CellPosition/jm_toStringColRow [& args] (JR/call jfile "../../../../../../org/allbinary/graphics/CellPosition" "jm_toStringColRow" args))
(import ./BasicGeographicMapCellPositionFactory :as BasicGeographicMapCellPositionFactory)
(defn- GeographicMapCellPositionFactory/jm_getHashtable [& args] (JR/call jfile "./GeographicMapCellPositionFactory" "jm_getHashtable" args))

# Java class CachingGeographicMapCellPositionFactory
(var jproto nil)
(var jnew_1 nil)
(var jm_createInstance nil)

    
(set jnew_1 (fn jnew_1 [_geographicMapInterface]
    (var this (table/setproto @{:jclass "CachingGeographicMapCellPositionFactory"} jproto))
        (JR/superInit this (BasicGeographicMapCellPositionFactory/jnew_1 _geographicMapInterface))
    this))
    
(set jm_createInstance (fn jm_createInstance [this _i_column _i_row _width _height]
    (label jreturn
        (var _hashtable (GeographicMapCellPositionFactory/jm_getHashtable))
        (var _cellPositionKey (CellPosition/jm_toStringColRow _i_column _i_row))
        (var _cellPositionCanBeNull (:jm_get _hashtable _cellPositionKey))
        (if (nil? _cellPositionCanBeNull)
            (do
            (set _cellPositionCanBeNull (JR/className (this :f_geographicMapCellPositionFactoryInterface)))
            (set (((this :f_geographicMapCellPositionArray) _i_row) _i_column) _cellPositionCanBeNull)
            (:jm_put _hashtable _cellPositionKey _cellPositionCanBeNull)))
        (return jreturn _cellPositionCanBeNull))))

(set jproto (table/setproto @{:jm_createInstance jm_createInstance} BasicGeographicMapCellPositionFactory/jproto))


