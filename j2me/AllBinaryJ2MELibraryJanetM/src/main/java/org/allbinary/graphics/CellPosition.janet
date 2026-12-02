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
(import ../../../org/allbinary/graph/V :as V)
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))

# Java class CellPosition
(var jproto nil)
(var jnew_4 nil)
(var jm_getColumn nil)
(var jm_getRow nil)
(var jm_toString nil)
(var jm_toStringCellPosition nil)
(var jm_toStringColRow nil)
(var jm_getId nil)

    
(set jnew_4 (fn jnew_4 [_column _row _columns _rows]
    (var this (JR/constructorTable @{:jclass "CellPosition" :jname "org.allbinary.graphics.CellPosition" :f_id 0 :f_column 0 :f_row 0} jproto))
    (JR/initReceiver this V/jproto V/jnew_0)
    
    
    
        (set (this :f_column) _column)
        (set (this :f_row) _row)
        (set (this :f_id) (JR/i32 (+ (JR/i32 (* _row _columns)) _column)))
    this))
    
(set jm_getColumn (fn jm_getColumn [this]
        (this :f_column)))
    
(set jm_getRow (fn jm_getRow [this]
        (this :f_row)))
    
(set jm_toString (fn jm_toString [this]
        (jm_toStringColRow (JR/invoke this :jm_getColumn) (JR/invoke this :jm_getRow))))
    
(set jm_toStringCellPosition (fn jm_toStringCellPosition [_basicGeographicMapCellPosition]
        (jm_toStringColRow (JR/invoke _basicGeographicMapCellPosition :jm_getColumn) (JR/invoke _basicGeographicMapCellPosition :jm_getRow))))
    
(set jm_toStringColRow (fn jm_toStringColRow [_i_column _i_row]
        (var _stringBuffer (StringMaker/jnew_0))
        (var _commonSeps (CommonSeps/jm_getInstance))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_PARENTHESIS_OPEN))
        (JR/invoke _stringBuffer :jm_appendint _i_column)
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_COMMA))
        (JR/invoke _stringBuffer :jm_appendint _i_row)
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_PARENTHESIS_CLOSE))
        (JR/invoke _stringBuffer :jm_toString)))
    
(set jm_getId (fn jm_getId [this]
        (this :f_id)))

(set jproto (table/setproto @{:java-type "CellPosition" :java-interfaces [] :jm_getColumn jm_getColumn :jm_getColumn_0 jm_getColumn :jm_getRow jm_getRow :jm_getRow_0 jm_getRow :jm_toString jm_toString :jm_toString_0 jm_toString :jm_getId jm_getId :jm_getId_0 jm_getId} V/jproto))


