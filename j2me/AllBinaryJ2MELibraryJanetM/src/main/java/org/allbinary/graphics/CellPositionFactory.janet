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
# package org.allbinary.graphics

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- CellPosition/jnew_4 [& args] (JR/call jfile "./CellPosition" "jnew_4" args))

# Java class CellPositionFactory
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)
(var jm_getInstanceColRow nil)
(var jm_createInstance nil)
(var jm_getColumns nil)
(var jm_getRows nil)

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (jnew_0)))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_SINGLETON)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "CellPositionFactory" :jname "org.allbinary.graphics.CellPositionFactory" :f_logUtil nil :f_NONE nil :f_cellPositionArray nil :f_columns 0 :f_rows 0} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_NONE (CellPosition/jnew_4 (JR/i32 (- 1)) (JR/i32 (- 1)) (JR/i32 (- 1)) (JR/i32 (- 1))))
    (put this :f_cellPositionArray (seq [jindex1 :range [0 0]] (array/new-filled 0 nil)))
    
    
    this))
    
(set jm_init (fn jm_init [this _columns _rows]
        (var _commonStrings (CommonStrings/jm_getInstance))
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append "Init: columns: ")
        (JR/invoke _stringBuffer :jm_appendint _columns)
        (JR/invoke _stringBuffer :jm_append " rows: ")
        (JR/invoke _stringBuffer :jm_appendint _rows)
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this (_commonStrings :f_INIT))
        (set (this :f_cellPositionArray) (seq [jindex1 :range [0 _columns]] (array/new-filled _rows nil)))
        (set (this :f_columns) _columns)
        (set (this :f_rows) _rows)
        (do
            (var _column 0)
            (while (< _column _columns)
                (do
            (do
                (var _row 0)
                (while (< _row _rows)
                    (do
                (JR/invoke this :jm_createInstance _column _row))
                    (do (set _row (JR/i32 (+ _row 1)))))))
                (do (set _column (JR/i32 (+ _column 1))))))))
    
(set jm_getInstanceColRow (fn jm_getInstanceColRow [this _i_column _i_row]
    (label jreturn
        (try
            (do
            (return jreturn (((this :f_cellPositionArray) _i_column) _i_row)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "columns: ") :jm_appendint (JR/invoke this :jm_getColumns)) :jm_append " rows: ") :jm_appendint (JR/invoke this :jm_getRows)) :jm_append " col: ") :jm_appendint _i_column) :jm_append " row: ") :jm_appendint _i_row) :jm_toString) this (_commonStrings :f_GET_INSTANCE) _e)
            (return jreturn (this :f_NONE))))))))
    
(set jm_createInstance (fn jm_createInstance [this _i_column _i_row]
        (var _cellPositionCanBeNull (((this :f_cellPositionArray) _i_column) _i_row))
        (if (nil? _cellPositionCanBeNull)
            (do
            (set _cellPositionCanBeNull (CellPosition/jnew_4 _i_column _i_row (this :f_columns) (this :f_rows)))
            (set (((this :f_cellPositionArray) _i_column) _i_row) _cellPositionCanBeNull)))
        _cellPositionCanBeNull))
    
(set jm_getColumns (fn jm_getColumns [this]
        (this :f_columns)))
    
(set jm_getRows (fn jm_getRows [this]
        (this :f_rows)))

(set jproto @{:java-type "CellPositionFactory" :java-interfaces [] :jm_init jm_init :jm_init_2 jm_init :jm_getInstanceColRow jm_getInstanceColRow :jm_getInstanceColRow_2 jm_getInstanceColRow :jm_createInstance jm_createInstance :jm_createInstance_2 jm_createInstance :jm_getColumns jm_getColumns :jm_getColumns_0 jm_getColumns :jm_getRows jm_getRows :jm_getRows_0 jm_getRows})


