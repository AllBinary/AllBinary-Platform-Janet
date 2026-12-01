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
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- DirectionFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/direction/DirectionFactory" "jm_getInstance" args))
(defn- CellPosition/jm_toStringCellPosition [& args] (JR/call jfile "../../../../../../org/allbinary/graphics/CellPosition" "jm_toStringCellPosition" args))

# Java class GeographicMapDirectionUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getDirectionFromCellPositionToAdjacentCellPosition nil)
(var jm_getEightDirectionFromCellPositionToAdjacentCellPosition nil)
(var jm_getDirectionFromCellPositionToCellPosition nil)
(var jm_getEightDirectionFromCellPositionToCellPosition nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "GeographicMapDirectionUtil" :f_MESSAGE nil :f_ERROR nil :f_EQUAL nil} jproto))
    (put this :f_MESSAGE "Cell Position should have been cached!!!")
    (put this :f_ERROR "Error: ")
    (put this :f_EQUAL " == ")
    this))
    
(set jm_getDirectionFromCellPositionToAdjacentCellPosition (fn jm_getDirectionFromCellPositionToAdjacentCellPosition [this _fromGeographicMapCellPosition _toGeographicMapCellPosition]
    (label jreturn
        (var _fromColumn (:jm_getColumn _fromGeographicMapCellPosition))
        (var _fromRow (:jm_getRow _fromGeographicMapCellPosition))
        (var _goColumn (:jm_getColumn _toGeographicMapCellPosition))
        (var _goRow (:jm_getRow _toGeographicMapCellPosition))
        (var _directionFactory (DirectionFactory/jm_getInstance))
        (if (= (JR/i32 (- _fromColumn 1)) _goColumn)
            (do
            (return jreturn (_directionFactory :f_LEFT)))
            (if (= (JR/i32 (+ _fromColumn 1)) _goColumn)
            (do
            (return jreturn (_directionFactory :f_RIGHT)))
            (if (= (JR/i32 (- _fromRow 1)) _goRow)
            (do
            (return jreturn (_directionFactory :f_UP)))
            (if (= (JR/i32 (+ _fromRow 1)) _goRow)
            (do
            (return jreturn (_directionFactory :f_DOWN)))
            (if (= _fromGeographicMapCellPosition _toGeographicMapCellPosition)
            (do
            (return jreturn (_directionFactory :f_NO_DIRECTION)))
            (if (and (= _fromRow _goRow) (= _fromColumn _goColumn))
            (do
            (error (JR/newException "Exception" (this :f_MESSAGE))))))))))
        (return jreturn (_directionFactory :f_NOT_BORDERED_WITH)))))
    
(set jm_getEightDirectionFromCellPositionToAdjacentCellPosition (fn jm_getEightDirectionFromCellPositionToAdjacentCellPosition [this _fromGeographicMapCellPosition _toGeographicMapCellPosition]
    (label jreturn
        (var _fromColumn (:jm_getColumn _fromGeographicMapCellPosition))
        (var _fromRow (:jm_getRow _fromGeographicMapCellPosition))
        (var _goColumn (:jm_getColumn _toGeographicMapCellPosition))
        (var _goRow (:jm_getRow _toGeographicMapCellPosition))
        (var _directionFactory (DirectionFactory/jm_getInstance))
        (if (= _fromRow _goRow)
            (do
            (if (= (JR/i32 (- _fromColumn 1)) _goColumn)
                (do
                (return jreturn (_directionFactory :f_LEFT)))
                (if (= (JR/i32 (+ _fromColumn 1)) _goColumn)
                (do
                (return jreturn (_directionFactory :f_RIGHT))))))
            (if (= (JR/i32 (- _fromRow 1)) _goRow)
            (do
            (if (= _fromColumn _goColumn)
                (do
                (return jreturn (_directionFactory :f_UP))))
            (if (= (JR/i32 (- _fromColumn 1)) _goColumn)
                (do
                (return jreturn (_directionFactory :f_UP_LEFT)))
                (if (= (JR/i32 (+ _fromColumn 1)) _goColumn)
                (do
                (return jreturn (_directionFactory :f_UP_RIGHT))))))
            (if (= (JR/i32 (+ _fromRow 1)) _goRow)
            (do
            (if (= _fromColumn _goColumn)
                (do
                (return jreturn (_directionFactory :f_DOWN))))
            (if (= (JR/i32 (- _fromColumn 1)) _goColumn)
                (do
                (return jreturn (_directionFactory :f_DOWN_LEFT)))
                (if (= (JR/i32 (+ _fromColumn 1)) _goColumn)
                (do
                (return jreturn (_directionFactory :f_DOWN_RIGHT))))))
            (if (= _fromGeographicMapCellPosition _toGeographicMapCellPosition)
            (do
            (return jreturn (_directionFactory :f_NO_DIRECTION)))
            (if (and (= _fromRow _goRow) (= _fromColumn _goColumn))
            (do
            (error (JR/newException "Exception" (this :f_MESSAGE)))))))))
        (return jreturn (_directionFactory :f_NOT_BORDERED_WITH)))))
    
(set jm_getDirectionFromCellPositionToCellPosition (fn jm_getDirectionFromCellPositionToCellPosition [this _fromGeographicMapCellPosition _toGeographicMapCellPosition]
    (label jreturn
        (var _fromColumn (:jm_getColumn _fromGeographicMapCellPosition))
        (var _fromRow (:jm_getRow _fromGeographicMapCellPosition))
        (var _goColumn (:jm_getColumn _toGeographicMapCellPosition))
        (var _goRow (:jm_getRow _toGeographicMapCellPosition))
        (var _directionFactory (DirectionFactory/jm_getInstance))
        (if (> _fromColumn _goColumn)
            (do
            (return jreturn (_directionFactory :f_LEFT)))
            (if (< _fromColumn _goColumn)
            (do
            (return jreturn (_directionFactory :f_RIGHT)))
            (if (> _fromRow _goRow)
            (do
            (return jreturn (_directionFactory :f_UP)))
            (if (< _fromRow _goRow)
            (do
            (return jreturn (_directionFactory :f_DOWN)))))))
        (var _stringMaker (StringMaker/jnew_0))
        (var _string (:jm_toString (:jm_append (:jm_append (:jm_append _stringMaker (CellPosition/jm_toStringCellPosition _fromGeographicMapCellPosition)) " == ") (CellPosition/jm_toStringCellPosition _toGeographicMapCellPosition))))
        (:jm_delete _stringMaker 0 (:jm_length _stringMaker))
        (error (JR/newException "Exception" (:jm_toString (:jm_append (:jm_append _stringMaker "Error: ") _string)))))))
    
(set jm_getEightDirectionFromCellPositionToCellPosition (fn jm_getEightDirectionFromCellPositionToCellPosition [this _fromGeographicMapCellPosition _toGeographicMapCellPosition]
    (label jreturn
        (var _fromColumn (:jm_getColumn _fromGeographicMapCellPosition))
        (var _fromRow (:jm_getRow _fromGeographicMapCellPosition))
        (var _goColumn (:jm_getColumn _toGeographicMapCellPosition))
        (var _goRow (:jm_getRow _toGeographicMapCellPosition))
        (var _directionFactory (DirectionFactory/jm_getInstance))
        (if (= _fromGeographicMapCellPosition _toGeographicMapCellPosition)
            (do
            (return jreturn (_directionFactory :f_NO_DIRECTION)))
            (if (= _fromRow _goRow)
            (do
            (if (> _fromColumn _goColumn)
                (do
                (return jreturn (_directionFactory :f_LEFT)))
                (if (< _fromColumn _goColumn)
                (do
                (return jreturn (_directionFactory :f_RIGHT))))))
            (if (> _fromRow _goRow)
            (do
            (if (> _fromColumn _goColumn)
                (do
                (return jreturn (_directionFactory :f_UP_LEFT)))
                (if (< _fromColumn _goColumn)
                (do
                (return jreturn (_directionFactory :f_UP_RIGHT)))
                (if (= _fromColumn _goColumn)
                (do
                (return jreturn (_directionFactory :f_UP)))))))
            (if (< _fromRow _goRow)
            (do
            (if (> _fromColumn _goColumn)
                (do
                (return jreturn (_directionFactory :f_DOWN_LEFT)))
                (if (< _fromColumn _goColumn)
                (do
                (return jreturn (_directionFactory :f_DOWN_RIGHT)))
                (if (= _fromColumn _goColumn)
                (do
                (return jreturn (_directionFactory :f_DOWN)))))))))))
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (this :f_ERROR))
        (:jm_append _stringBuffer (CellPosition/jm_toStringCellPosition _fromGeographicMapCellPosition))
        (:jm_append _stringBuffer (this :f_EQUAL))
        (:jm_append _stringBuffer (CellPosition/jm_toStringCellPosition _toGeographicMapCellPosition))
        (error (JR/newException "Exception" (:jm_toString _stringBuffer))))))

(set jproto @{:jm_getDirectionFromCellPositionToAdjacentCellPosition jm_getDirectionFromCellPositionToAdjacentCellPosition :jm_getEightDirectionFromCellPositionToAdjacentCellPosition jm_getEightDirectionFromCellPositionToAdjacentCellPosition :jm_getDirectionFromCellPositionToCellPosition jm_getDirectionFromCellPositionToCellPosition :jm_getEightDirectionFromCellPositionToCellPosition jm_getEightDirectionFromCellPositionToCellPosition})


