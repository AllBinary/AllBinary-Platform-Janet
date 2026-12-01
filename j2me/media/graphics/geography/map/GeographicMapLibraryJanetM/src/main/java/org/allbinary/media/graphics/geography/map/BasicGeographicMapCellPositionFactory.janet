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
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))

# Java class BasicGeographicMapCellPositionFactory
(var jproto nil)
(var jnew_1 nil)
(var jm_init nil)
(var jm_visit nil)
(var jm_getAt nil)
(var jm_getInstance nil)
(var jm_createInstance nil)
(var jm_getColumns nil)
(var jm_getRows nil)

    
(set jnew_1 (fn jnew_1 [_geographicMapInterface]
    (var this (table/setproto @{:jclass "BasicGeographicMapCellPositionFactory" :f_logUtil nil :f_geographicMapCellPositionArray nil :f_geographicMapInterface nil :f_geographicMapCellPositionFactoryInterface nil :f_columns 0 :f_rows 0 :f_tiledLayer nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    
    
    
    
    
        (set (this :f_geographicMapInterface) _geographicMapInterface)
        (set (this :f_geographicMapCellPositionFactoryInterface) (:jm_getGeographicMapCellPositionFactoryInterface (this :f_geographicMapInterface)))
        (set (this :f_tiledLayer) (:jm_getAllBinaryTiledLayer (this :f_geographicMapInterface)))
        (set (this :f_columns) (:jm_getColumns (this :f_tiledLayer)))
        (set (this :f_rows) (:jm_getRows (this :f_tiledLayer)))
        (set (this :f_geographicMapCellPositionArray) (seq [jindex1 :range [0 (this :f_rows)]] (array/new-filled (this :f_columns) nil)))
        (:jm_init this)
    this))
    
(set jm_init (fn jm_init [this]
        (var _tiledLayer (this :f_tiledLayer))
        (var _columns (:jm_getColumns this))
        (var _rows (:jm_getRows this))
        (var _width (:jm_getCellWidth _tiledLayer))
        (var _height (:jm_getCellHeight _tiledLayer))
        (do
            (var _column 0)
            (while (< _column _columns)
                (do
            (do
                (var _row 0)
                (while (< _row _rows)
                    (do
                (:jm_createInstance this _column _row _width _height))
                    (do (set _row (JR/i32 (+ _row 1)))))))
                (do (set _column (JR/i32 (+ _column 1))))))))
    
(set jm_visit (fn jm_visit [this _geographicMapCelPositionFactoryInitVisitorInterface]
        (var _tiledLayer (this :f_tiledLayer))
        (var _columns (:jm_getColumns this))
        (var _rows (:jm_getRows this))
        (try
            (do
            (var _cellPosition nil)
            (do
                (var _column 0)
                (while (< _column _columns)
                    (do
                (do
                    (var _row 0)
                    (while (< _row _rows)
                        (do
                    (set _cellPosition (:jm_getAt this _column _row))
                    (:jm_visit _geographicMapCelPositionFactoryInitVisitorInterface _tiledLayer _cellPosition))
                        (do (set _row (JR/i32 (+ _row 1)))))))
                    (do (set _column (JR/i32 (+ _column 1)))))))
            ([_e] (do
            (var _commonSeps (CommonSeps/jm_getInstance))
            (:jm_put (this :f_logUtil) (:jm_toString (:jm_append (:jm_appendint (:jm_append (:jm_append (:jm_appendint (:jm_append (StringMaker/jnew_0) (_commonSeps :f_BRACKET_OPEN)) _rows) (_commonSeps :f_BRACKET_CLOSE)) (_commonSeps :f_BRACKET_OPEN)) _columns) (_commonSeps :f_BRACKET_CLOSE))) this "visit" _e)
            (error _e))))))
    
(set jm_getAt (fn jm_getAt [this _i_column _i_row]
    (label jreturn
        (return jreturn (((this :f_geographicMapCellPositionArray) _i_row) _i_column)))))
    
(set jm_getInstance (fn jm_getInstance [this _anotherMapGeographicMapCellPosition]
    (label jreturn
        (return jreturn (:jm_getAt this (:jm_getColumn _anotherMapGeographicMapCellPosition) (:jm_getRow _anotherMapGeographicMapCellPosition))))))
    
(set jm_createInstance (fn jm_createInstance [this _i_column _i_row _width _height]
    (label jreturn
        (var _cellPositionCanBeNull (((this :f_geographicMapCellPositionArray) _i_row) _i_column))
        (if (nil? _cellPositionCanBeNull)
            (do
            (set _cellPositionCanBeNull (:jm_getInstance (this :f_geographicMapCellPositionFactoryInterface) (this :f_geographicMapInterface) _i_column _i_row (this :f_columns) (this :f_rows) _width _height))
            (set (((this :f_geographicMapCellPositionArray) _i_row) _i_column) _cellPositionCanBeNull)))
        (return jreturn _cellPositionCanBeNull))))
    
(set jm_getColumns (fn jm_getColumns [this]
    (label jreturn
        (return jreturn (this :f_columns)))))
    
(set jm_getRows (fn jm_getRows [this]
    (label jreturn
        (return jreturn (this :f_rows)))))

(set jproto @{:jm_init jm_init :jm_visit jm_visit :jm_getAt jm_getAt :jm_getInstance jm_getInstance :jm_createInstance jm_createInstance :jm_getColumns jm_getColumns :jm_getRows jm_getRows})


