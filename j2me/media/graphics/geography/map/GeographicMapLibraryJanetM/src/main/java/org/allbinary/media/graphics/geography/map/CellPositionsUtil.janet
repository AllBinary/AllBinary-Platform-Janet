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
(defn- BasicArrayListS/jnew_1 [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListS" "jnew_1" args))

# Java class CellPositionsUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getAll nil)
(var jm_getAllSurrounding nil)
(var jm_getAllSurroundingAt nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "CellPositionsUtil" :f_reusableSingleThreadedSurroundingList nil :f_surroundArray nil} jproto))
    (put this :f_reusableSingleThreadedSurroundingList (BasicArrayListS/jnew_1 8))
    (put this :f_surroundArray @[@[(JR/i32 (- 1)) (JR/i32 (- 1))] @[0 (JR/i32 (- 1))] @[1 (JR/i32 (- 1))] @[(JR/i32 (- 1)) 1] @[0 1] @[1 1] @[1 0] @[(JR/i32 (- 1)) 0]])
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_getAll (fn jm_getAll [this _geographicMapInterface _topRightGeographicMapCellPosition _columns _rows _reusableList]
    (label jreturn
        (:jm_clear _reusableList)
        (var _geographicMapCellPositionFactory (:jm_getGeographicMapCellPositionFactory _geographicMapInterface))
        (var _lastColumn (JR/i32 (+ (:jm_getColumn _topRightGeographicMapCellPosition) _columns)))
        (var _lastRow (JR/i32 (+ (:jm_getRow _topRightGeographicMapCellPosition) _rows)))
        (if (or (and (> _columns 1) (> _lastColumn (JR/className (:jm_getAllBinaryTiledLayer _geographicMapInterface)))) (and (> _rows 1) (> _lastRow (JR/className (:jm_getAllBinaryTiledLayer _geographicMapInterface)))))
            (do
            (return jreturn _reusableList)))
        (do
            (var _rowIndex 0)
            (while (< _rowIndex _rows)
                (do
            (do
                (var _columnIndex 0)
                (while (< _columnIndex _columns)
                    (do
                (var _geographicMapCellPosition (:jm_getAt _geographicMapCellPositionFactory (JR/i32 (+ (:jm_getColumn _topRightGeographicMapCellPosition) _columnIndex)) (JR/i32 (+ (:jm_getRow _topRightGeographicMapCellPosition) _rowIndex))))
                (:jm_add _reusableList _geographicMapCellPosition))
                    (do (set _columnIndex (JR/i32 (+ _columnIndex 1)))))))
                (do (set _rowIndex (JR/i32 (+ _rowIndex 1))))))
        (return jreturn _reusableList))))
    
(set jm_getAllSurrounding (fn jm_getAllSurrounding [this _geographicMapInterface _occupyList _reusableList]
    (label jreturn
        (:jm_clear _reusableList)
        (do
            (var _index (JR/i32 (- (:jm_size _occupyList) 1)))
            (while (>= _index 0)
                (do
            (var _layerGeographicMapCellPosition (:jm_get _occupyList _index))
            (var _surroundingGeographicMapCellPositionList (:jm_getAllSurroundingAt this _geographicMapInterface _layerGeographicMapCellPosition (this :f_reusableSingleThreadedSurroundingList)))
            (do
                (var _index2 (JR/i32 (- (:jm_size _surroundingGeographicMapCellPositionList) 1)))
                (while (>= _index2 0)
                    (do
                (var _geographicMapCellPosition (:jm_get _surroundingGeographicMapCellPositionList _index2))
                (if (and (not (:jm_contains _reusableList _geographicMapCellPosition)) (not (:jm_contains _occupyList _geographicMapCellPosition)))
                    (do
                    (:jm_add _reusableList _geographicMapCellPosition))))
                    (do (set _index2 (JR/i32 (- _index2 1)))))))
                (do (set _index (JR/i32 (- _index 1))))))
        (return jreturn _reusableList))))
    
(set jm_getAllSurroundingAt (fn jm_getAllSurroundingAt [this _geographicMapInterface _layerGeographicMapCellPosition _reusableSurroundingList]
    (label jreturn
        (:jm_clear _reusableSurroundingList)
        (var _geographicMapCellPositionFactory (:jm_getGeographicMapCellPositionFactory _geographicMapInterface))
        (var _tiledLayer (:jm_getAllBinaryTiledLayer _geographicMapInterface))
        (var _row 0)
        (var _column 0)
        (do
            (var _index 0)
            (while (< _index 8)
                (do
            (set _column (JR/i32 (+ (:jm_getColumn _layerGeographicMapCellPosition) (((this :f_surroundArray) _index) 0))))
            (set _row (JR/i32 (+ (:jm_getRow _layerGeographicMapCellPosition) (((this :f_surroundArray) _index) 1))))
            (if (:jm_isOnTileLayer _tiledLayer _column _row)
                (do
                (var _geographicMapCellPosition (:jm_getAt _geographicMapCellPositionFactory _column _row))
                (:jm_add _reusableSurroundingList _geographicMapCellPosition))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn _reusableSurroundingList))))

(set jproto @{:jm_getAll jm_getAll :jm_getAllSurrounding jm_getAllSurrounding :jm_getAllSurroundingAt jm_getAllSurroundingAt})


