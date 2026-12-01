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
(defn- MathUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/math/MathUtil" "jm_getInstance" args))
(import ../../../../../../java/lang/Integer :as Integer)
(import ./SimpleGeographicMap :as SimpleGeographicMap)
(defn- SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [& args] (JR/call jfile "./SimpleGeographicMapCellPositionFactory" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION" args))

# Java class BasicGeographicMap
(var jproto nil)
(var jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY :jnone)
(var jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY nil)
(var jsetstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY nil)
(var jnew_9 nil)
(var jm_getCellPosition nil)
(var jm_getCellPositionNoThrow nil)
(var jm_isOfFourDirections nil)
(var jm_getCellPositionAtXY nil)
(var jm_getCellPositionAtXYNoThrow nil)
(var jm_isOnMap nil)
(var jm_getCellPositionAtNoThrow nil)
(var jm_getCellPositionsAt nil)
(var jm_getCellTypeAtXY nil)
(var jm_getGeographicMapCellPositionFactory nil)
(var jm_getGeographicMapCellPositionFactoryInterface nil)
(var jm_getGeographicMapCellTypeFactory nil)
(var jm_getId nil)
(var jm_getName nil)
(var jm_reset nil)
(var jm_getAllBinaryTiledLayer nil)
(var jm_getCellTypeFromMapCellTypeInt nil)
(var jm_getCellTypeAt nil)
(var jm_getForegroundBasicColor nil)
(var jm_getBackgroundBasicColor nil)

(set jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY (fn jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY []
  (when (= jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY :jnone) (set jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY (array/new-filled 0 nil)))
  jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY))
(set jsetstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY (fn jsetstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY [value] (set jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY value)))

    
(set jnew_9 (fn jnew_9 [_id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory]
    (var this (table/setproto @{:jclass "BasicGeographicMap" :f_mathUtil nil :f_geographicMapCellPositionFactory nil :f_geographicMapCellPositionFactoryInterface nil :f_geographicMapCellTypeFactory nil} jproto))
    (put this :f_mathUtil (MathUtil/jm_getInstance))
    
    
    
        (JR/superInit this (SimpleGeographicMap/jnew_6 _id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor))
        (set (this :f_geographicMapCellPositionFactoryInterface) _geographicMapCellPositionFactoryInterface)
        (set (this :f_geographicMapCellPositionFactory) (:jm_getInstance _geographicMapCellPositionBaseFactory this))
        (set (this :f_geographicMapCellTypeFactory) _geographicMapCellTypeFactory)
    this))
    
(set jm_getCellPosition (fn jm_getCellPosition [this _direction _oldGeographicMapCellPosition]
    (label jreturn
        (do (def jswitch _direction)
            (cond
                (or (= jswitch 0)) (do
                (return jreturn (:jm_getAt (this :f_geographicMapCellPositionFactory) (JR/i32 (- (:jm_getColumn _oldGeographicMapCellPosition) 1)) (:jm_getRow _oldGeographicMapCellPosition))))
                (or (= jswitch 1)) (do
                (return jreturn (:jm_getAt (this :f_geographicMapCellPositionFactory) (JR/i32 (+ (:jm_getColumn _oldGeographicMapCellPosition) 1)) (:jm_getRow _oldGeographicMapCellPosition))))
                (or (= jswitch 2)) (do
                (return jreturn (:jm_getAt (this :f_geographicMapCellPositionFactory) (:jm_getColumn _oldGeographicMapCellPosition) (JR/i32 (- (:jm_getRow _oldGeographicMapCellPosition) 1)))))
                (or (= jswitch 3)) (do
                (return jreturn (:jm_getAt (this :f_geographicMapCellPositionFactory) (:jm_getColumn _oldGeographicMapCellPosition) (JR/i32 (+ (:jm_getRow _oldGeographicMapCellPosition) 1)))))
                (do
                (error (JR/newException "Exception" "Only Four Directions"))))))))
    
(set jm_getCellPositionNoThrow (fn jm_getCellPositionNoThrow [this _direction _oldGeographicMapCellPosition]
    (label jreturn
        (do (def jswitch _direction)
            (cond
                (or (= jswitch 0)) (do
                (if (>= (JR/i32 (- (:jm_getColumn _oldGeographicMapCellPosition) 1)) 0)
                    (do
                    (return jreturn (:jm_getAt (this :f_geographicMapCellPositionFactory) (JR/i32 (- (:jm_getColumn _oldGeographicMapCellPosition) 1)) (:jm_getRow _oldGeographicMapCellPosition))))
                    (do
                    (return jreturn (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                (or (= jswitch 1)) (do
                (if (< (JR/i32 (+ (:jm_getColumn _oldGeographicMapCellPosition) 1)) (:jm_getColumns (:jm_getAllBinaryTiledLayer this)))
                    (do
                    (return jreturn (:jm_getAt (this :f_geographicMapCellPositionFactory) (JR/i32 (+ (:jm_getColumn _oldGeographicMapCellPosition) 1)) (:jm_getRow _oldGeographicMapCellPosition))))
                    (do
                    (return jreturn (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                (or (= jswitch 2)) (do
                (if (>= (JR/i32 (- (:jm_getRow _oldGeographicMapCellPosition) 1)) 0)
                    (do
                    (return jreturn (:jm_getAt (this :f_geographicMapCellPositionFactory) (:jm_getColumn _oldGeographicMapCellPosition) (JR/i32 (- (:jm_getRow _oldGeographicMapCellPosition) 1)))))
                    (do
                    (return jreturn (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                (or (= jswitch 3)) (do
                (if (< (JR/i32 (+ (:jm_getRow _oldGeographicMapCellPosition) 1)) (:jm_getRows (:jm_getAllBinaryTiledLayer this)))
                    (do
                    (return jreturn (:jm_getAt (this :f_geographicMapCellPositionFactory) (:jm_getColumn _oldGeographicMapCellPosition) (JR/i32 (+ (:jm_getRow _oldGeographicMapCellPosition) 1)))))
                    (do
                    (return jreturn (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                (do
                (return jreturn (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))))))
    
(set jm_isOfFourDirections (fn jm_isOfFourDirections [this _oldGeographicMapCellPosition _newGeographicMapCellPosition]
    (label jreturn
        (do
            (var _index 0)
            (while (< _index 4)
                (do
            (if (= _newGeographicMapCellPosition (:jm_getCellPositionNoThrow this _index _oldGeographicMapCellPosition))
                (do
                (return jreturn true))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn false))))
    
(set jm_getCellPositionAtXY (fn jm_getCellPositionAtXY [this _x _y]
    (label jreturn
        (var _allBinaryTiledLayer (:jm_getAllBinaryTiledLayer this))
        (var _i_column (:jm_abs (this :f_mathUtil) (JR/idiv _x (:jm_getCellHeight _allBinaryTiledLayer))))
        (var _i_row (:jm_abs (this :f_mathUtil) (JR/idiv _y (:jm_getCellWidth _allBinaryTiledLayer))))
        (return jreturn (:jm_getAt (this :f_geographicMapCellPositionFactory) _i_column _i_row)))))
    
(set jm_getCellPositionAtXYNoThrow (fn jm_getCellPositionAtXYNoThrow [this _x _y]
    (label jreturn
        (var _allBinaryTiledLayer (:jm_getAllBinaryTiledLayer this))
        (var _i_column (:jm_abs (this :f_mathUtil) (JR/idiv _x (:jm_getCellHeight _allBinaryTiledLayer))))
        (var _i_row (:jm_abs (this :f_mathUtil) (JR/idiv _y (:jm_getCellWidth _allBinaryTiledLayer))))
        (if (and (> (:jm_getColumns _allBinaryTiledLayer) _i_column) (> (:jm_getRows _allBinaryTiledLayer) _i_row))
            (do
            (try
                (do
                (return jreturn (:jm_getAt (this :f_geographicMapCellPositionFactory) _i_column _i_row)))
                ([_e] (do
                (return jreturn (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))))
            (do
            (return jreturn (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))))
    
(set jm_isOnMap (fn jm_isOnMap [this _geographicMapCellPosition]
    (label jreturn
        (var _allBinaryTiledLayer (:jm_getAllBinaryTiledLayer this))
        (var _i_column (:jm_getColumn _geographicMapCellPosition))
        (var _i_row (:jm_getRow _geographicMapCellPosition))
        (if (and (> (:jm_getColumns _allBinaryTiledLayer) _i_column) (> (:jm_getRows _allBinaryTiledLayer) _i_row))
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))
    
(set jm_getCellPositionAtNoThrow (fn jm_getCellPositionAtNoThrow [this _x _y _x2 _y2 _geographicMapCellPositionList]
    (label jreturn
        (:jm_clear _geographicMapCellPositionList)
        (var _allBinaryTiledLayer (:jm_getAllBinaryTiledLayer this))
        (var _i_columnMin (:jm_abs (this :f_mathUtil) (JR/idiv _x (:jm_getCellHeight _allBinaryTiledLayer))))
        (var _i_rowMin (:jm_abs (this :f_mathUtil) (JR/idiv _y (:jm_getCellWidth _allBinaryTiledLayer))))
        (var _i_columnMax (JR/i32 (+ (:jm_abs (this :f_mathUtil) (JR/idiv _x2 (:jm_getCellHeight _allBinaryTiledLayer))) 1)))
        (var _i_rowMax (JR/i32 (+ (:jm_abs (this :f_mathUtil) (JR/idiv _y2 (:jm_getCellWidth _allBinaryTiledLayer))) 1)))
        (do
            (var _columnIndex _i_columnMin)
            (while (< _columnIndex _i_columnMax)
                (do
            (do
                (var _rowIndex _i_rowMin)
                (while (< _rowIndex _i_rowMax)
                    (do
                (if (and (> (:jm_getColumns _allBinaryTiledLayer) _columnIndex) (> (:jm_getRows _allBinaryTiledLayer) _rowIndex))
                    (do
                    (:jm_add _geographicMapCellPositionList (:jm_getAt (this :f_geographicMapCellPositionFactory) _columnIndex _rowIndex)))))
                    (do (set _rowIndex (JR/i32 (+ _rowIndex 1)))))))
                (do (set _columnIndex (JR/i32 (+ _columnIndex 1))))))
        (return jreturn _geographicMapCellPositionList))))
    
(set jm_getCellPositionsAt (fn jm_getCellPositionsAt [this _layer _currentCellPositionArray _cellPositionArray]
    (label jreturn
        (var _hasChanged false)
        (var _size (length _cellPositionArray))
        (var _size2 (length (_cellPositionArray 0)))
        (var _xPortion (JR/idiv (:jm_getXP _layer) (JR/i32 (- _size 1))))
        (var _yPortion (JR/idiv (:jm_getYP _layer) (JR/i32 (- _size 1))))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (do
                (var _index2 0)
                (while (< _index2 _size2)
                    (do
                (var _x (JR/i32 (* _xPortion _index)))
                (var _y (JR/i32 (* _yPortion _index)))
                (set ((_cellPositionArray _index) _index2) (:jm_getCellPositionAtXY this _x _y))
                (if (not= ((_currentCellPositionArray _index) _index2) ((_cellPositionArray _index) _index2))
                    (do
                    (set _hasChanged true))))
                    (do (set _index2 (JR/i32 (+ _index2 1)))))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn _hasChanged))))
    
(set jm_getCellTypeAtXY (fn jm_getCellTypeAtXY [this _x _y]
    (label jreturn
        (var _cellPosition (:jm_getCellPositionAtXY this _x _y))
        (return jreturn (:jm_getCellTypeAt this _cellPosition)))))
    
(set jm_getGeographicMapCellPositionFactory (fn jm_getGeographicMapCellPositionFactory [this]
    (label jreturn
        (return jreturn (this :f_geographicMapCellPositionFactory)))))
    
(set jm_getGeographicMapCellPositionFactoryInterface (fn jm_getGeographicMapCellPositionFactoryInterface [this]
    (label jreturn
        (return jreturn (this :f_geographicMapCellPositionFactoryInterface)))))
    
(set jm_getGeographicMapCellTypeFactory (fn jm_getGeographicMapCellTypeFactory [this]
    (label jreturn
        (return jreturn (this :f_geographicMapCellTypeFactory)))))
    
(set jm_getId (fn jm_getId [this]
    (label jreturn
        (return jreturn ((get SimpleGeographicMap/jproto :jm_getId) this)))))
    
(set jm_getName (fn jm_getName [this]
    (label jreturn
        (return jreturn ((get SimpleGeographicMap/jproto :jm_getName) this)))))
    
(set jm_reset (fn jm_reset [this]
        ((get SimpleGeographicMap/jproto :jm_reset) this)))
    
(set jm_getAllBinaryTiledLayer (fn jm_getAllBinaryTiledLayer [this]
    (label jreturn
        (return jreturn ((get SimpleGeographicMap/jproto :jm_getAllBinaryTiledLayer) this)))))
    
(set jm_getCellTypeFromMapCellTypeInt (fn jm_getCellTypeFromMapCellTypeInt [this _cellTypeId]
    (label jreturn
        (return jreturn ((get SimpleGeographicMap/jproto :jm_getCellTypeFromMapCellTypeInt) this _cellTypeId)))))
    
(set jm_getCellTypeAt (fn jm_getCellTypeAt [this _cellPosition]
    (label jreturn
        (return jreturn ((get SimpleGeographicMap/jproto :jm_getCellTypeAt) this _cellPosition)))))
    
(set jm_getForegroundBasicColor (fn jm_getForegroundBasicColor [this]
    (label jreturn
        (return jreturn ((get SimpleGeographicMap/jproto :jm_getForegroundBasicColor) this)))))
    
(set jm_getBackgroundBasicColor (fn jm_getBackgroundBasicColor [this]
    (label jreturn
        (return jreturn ((get SimpleGeographicMap/jproto :jm_getBackgroundBasicColor) this)))))

(set jproto (table/setproto @{:jm_getCellPosition jm_getCellPosition :jm_getCellPositionNoThrow jm_getCellPositionNoThrow :jm_isOfFourDirections jm_isOfFourDirections :jm_getCellPositionAtXY jm_getCellPositionAtXY :jm_getCellPositionAtXYNoThrow jm_getCellPositionAtXYNoThrow :jm_isOnMap jm_isOnMap :jm_getCellPositionAtNoThrow jm_getCellPositionAtNoThrow :jm_getCellPositionsAt jm_getCellPositionsAt :jm_getCellTypeAtXY jm_getCellTypeAtXY :jm_getGeographicMapCellPositionFactory jm_getGeographicMapCellPositionFactory :jm_getGeographicMapCellPositionFactoryInterface jm_getGeographicMapCellPositionFactoryInterface :jm_getGeographicMapCellTypeFactory jm_getGeographicMapCellTypeFactory :jm_getId jm_getId :jm_getName jm_getName :jm_reset jm_reset :jm_getAllBinaryTiledLayer jm_getAllBinaryTiledLayer :jm_getCellTypeFromMapCellTypeInt jm_getCellTypeFromMapCellTypeInt :jm_getCellTypeAt jm_getCellTypeAt :jm_getForegroundBasicColor jm_getForegroundBasicColor :jm_getBackgroundBasicColor jm_getBackgroundBasicColor} SimpleGeographicMap/jproto))


