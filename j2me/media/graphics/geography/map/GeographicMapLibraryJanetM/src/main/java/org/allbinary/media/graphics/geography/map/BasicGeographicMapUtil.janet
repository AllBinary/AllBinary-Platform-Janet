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

# Java class BasicGeographicMapUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getBorderingRow nil)
(var jm_getBorderingColumn nil)
(var jm_isSameCellPosition nil)
(var jm_createAllBinaryTiledLayerArray nil)
(var jm_getAllBinaryTiledLayerArray nil)
(var jm_move nil)
(var jm_setPosition nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "BasicGeographicMapUtil" :f_logUtil nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_getBorderingRow (fn jm_getBorderingRow [this _direction _oldGeographicMapCellPosition]
    (label jreturn
        (var _LOCATION_CHANGE 1)
        (do (def jswitch _direction)
            (cond
                (or (= jswitch 0)) (do
                (return jreturn (:jm_getRow _oldGeographicMapCellPosition)))
                (or (= jswitch 1)) (do
                (return jreturn (:jm_getRow _oldGeographicMapCellPosition)))
                (or (= jswitch 2)) (do
                (return jreturn (JR/i32 (+ (:jm_getRow _oldGeographicMapCellPosition) _LOCATION_CHANGE))))
                (or (= jswitch 3)) (do
                (return jreturn (JR/i32 (- (:jm_getRow _oldGeographicMapCellPosition) _LOCATION_CHANGE))))
                (do
                (error (JR/newException "Exception" "Only Four Directions"))))))))
    
(set jm_getBorderingColumn (fn jm_getBorderingColumn [this _direction _oldGeographicMapCellPosition]
    (label jreturn
        (var _LOCATION_CHANGE 1)
        (do (def jswitch _direction)
            (cond
                (or (= jswitch 0)) (do
                (return jreturn (JR/i32 (- (:jm_getColumn _oldGeographicMapCellPosition) _LOCATION_CHANGE))))
                (or (= jswitch 1)) (do
                (return jreturn (JR/i32 (+ (:jm_getColumn _oldGeographicMapCellPosition) _LOCATION_CHANGE))))
                (or (= jswitch 2)) (do
                (return jreturn (:jm_getColumn _oldGeographicMapCellPosition)))
                (or (= jswitch 3)) (do
                (return jreturn (:jm_getColumn _oldGeographicMapCellPosition)))
                (do
                (error (JR/newException "Exception" "Only Four Directions"))))))))
    
(set jm_isSameCellPosition (fn jm_isSameCellPosition [this _fromGeographicMapCellPosition _toGeographicMapCellPosition]
    (label jreturn
        (var _fromColumn (:jm_getColumn _fromGeographicMapCellPosition))
        (var _fromRow (:jm_getRow _fromGeographicMapCellPosition))
        (var _goColumn (:jm_getColumn _toGeographicMapCellPosition))
        (var _goRow (:jm_getRow _toGeographicMapCellPosition))
        (if (and (= _fromColumn _goColumn) (= _fromRow _goRow))
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))
    
(set jm_createAllBinaryTiledLayerArray (fn jm_createAllBinaryTiledLayerArray [this _geographicMapInterfaceArray]
    (label jreturn
        (var _tiledLayerArray (array/new-filled (length _geographicMapInterfaceArray) nil))
        (return jreturn (:jm_getAllBinaryTiledLayerArray this _geographicMapInterfaceArray _tiledLayerArray 0)))))
    
(set jm_getAllBinaryTiledLayerArray (fn jm_getAllBinaryTiledLayerArray [this _geographicMapInterfaceArray _tiledLayerArray _startIndex]
    (label jreturn
        (var _geographicMapInterface nil)
        (var _size (length _geographicMapInterfaceArray))
        (var _count 0)
        (do
            (var _index (JR/i32 (+ _size _startIndex)))
            (while (>= (set _index (JR/i32 (- _index 1))) _startIndex)
                (do
            (set _geographicMapInterface (_geographicMapInterfaceArray _index))
            (set (_tiledLayerArray (do (def jold _count) (set _count (JR/i32 (+ _count 1))) jold)) (:jm_getAllBinaryTiledLayer _geographicMapInterface)))))
        (return jreturn _tiledLayerArray))))
    
(set jm_move (fn jm_move [this _geographicMapInterfaceArray _dx _dy]
        (var _geographicMapInterface nil)
        (var _size (length _geographicMapInterfaceArray))
        (do
            (var _index _size)
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (set _geographicMapInterface (_geographicMapInterfaceArray _index))
            (JR/className (:jm_getAllBinaryTiledLayer _geographicMapInterface)))))))
    
(set jm_setPosition (fn jm_setPosition [this _geographicMapInterfaceArray _x _y]
        (var _geographicMapInterface nil)
        (var _size (length _geographicMapInterfaceArray))
        (do
            (var _index _size)
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (set _geographicMapInterface (_geographicMapInterfaceArray _index))
            (JR/className (:jm_getAllBinaryTiledLayer _geographicMapInterface)))))))

(set jproto @{:jm_getBorderingRow jm_getBorderingRow :jm_getBorderingColumn jm_getBorderingColumn :jm_isSameCellPosition jm_isSameCellPosition :jm_createAllBinaryTiledLayerArray jm_createAllBinaryTiledLayerArray :jm_getAllBinaryTiledLayerArray jm_getAllBinaryTiledLayerArray :jm_move jm_move :jm_setPosition jm_setPosition})


