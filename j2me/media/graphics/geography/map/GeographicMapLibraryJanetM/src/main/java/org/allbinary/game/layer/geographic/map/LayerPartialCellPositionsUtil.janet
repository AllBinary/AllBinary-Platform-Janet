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
# package org.allbinary.game.layer.geographic.map

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [& args] (JR/call jfile "../../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION" args))

# Java class LayerPartialCellPositionsUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getAll nil)
(var jm_getAllDXY nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "LayerPartialCellPositionsUtil"} jproto))
    this))

    
(set jm_getAll (fn jm_getAll [this _geographicMapInterface _layerInterface _reusableList]
    (label jreturn
        (:jm_clear _reusableList)
        (var _topLeftGeographicMapCellPosition (:jm_getCellPositionAtXYNoThrow _geographicMapInterface (:jm_getXP _layerInterface) (:jm_getYP _layerInterface)))
        (var _topRightGeographicMapCellPosition (:jm_getCellPositionAtXYNoThrow _geographicMapInterface (JR/i32 (+ (:jm_getXP _layerInterface) (:jm_getWidth _layerInterface))) (:jm_getYP _layerInterface)))
        (var _bottomLeftGeographicMapCellPosition (:jm_getCellPositionAtXYNoThrow _geographicMapInterface (:jm_getXP _layerInterface) (JR/i32 (+ (:jm_getYP _layerInterface) (:jm_getHeight _layerInterface)))))
        (var _bottomRightGeographicMapCellPosition (:jm_getCellPositionAtXYNoThrow _geographicMapInterface (JR/i32 (+ (:jm_getXP _layerInterface) (:jm_getWidth _layerInterface))) (JR/i32 (+ (:jm_getYP _layerInterface) (:jm_getHeight _layerInterface)))))
        (if (not= _topLeftGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (:jm_add _reusableList _topLeftGeographicMapCellPosition)))
        (if (and (not= _topRightGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) (not= _topLeftGeographicMapCellPosition _topRightGeographicMapCellPosition))
            (do
            (:jm_add _reusableList _topRightGeographicMapCellPosition)))
        (if (and (not= _bottomLeftGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) (not (:jm_contains _reusableList _bottomLeftGeographicMapCellPosition)))
            (do
            (:jm_add _reusableList _bottomLeftGeographicMapCellPosition)))
        (if (and (not= _bottomRightGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) (not (:jm_contains _reusableList _bottomRightGeographicMapCellPosition)))
            (do
            (:jm_add _reusableList _bottomRightGeographicMapCellPosition)))
        (return jreturn _reusableList))))
    
(set jm_getAllDXY (fn jm_getAllDXY [this _geographicMapInterface _layerInterface _dx _dy _reusableList]
    (label jreturn
        (:jm_clear _reusableList)
        (var _topLeftGeographicMapCellPosition (:jm_getCellPositionAtXYNoThrow _geographicMapInterface (JR/i32 (+ (:jm_getXP _layerInterface) _dx)) (JR/i32 (+ (:jm_getYP _layerInterface) _dy))))
        (var _topRightGeographicMapCellPosition (:jm_getCellPositionAtXYNoThrow _geographicMapInterface (JR/i32 (+ (JR/i32 (+ (:jm_getXP _layerInterface) (:jm_getWidth _layerInterface))) _dx)) (JR/i32 (+ (:jm_getYP _layerInterface) _dy))))
        (var _bottomLeftGeographicMapCellPosition (:jm_getCellPositionAtXYNoThrow _geographicMapInterface (JR/i32 (+ (:jm_getXP _layerInterface) _dx)) (JR/i32 (+ (JR/i32 (+ (:jm_getYP _layerInterface) (:jm_getHeight _layerInterface))) _dy))))
        (var _bottomRightGeographicMapCellPosition (:jm_getCellPositionAtXYNoThrow _geographicMapInterface (JR/i32 (+ (JR/i32 (+ (:jm_getXP _layerInterface) (:jm_getWidth _layerInterface))) _dx)) (JR/i32 (+ (JR/i32 (+ (:jm_getYP _layerInterface) (:jm_getHeight _layerInterface))) _dy))))
        (if (not= _topLeftGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (:jm_add _reusableList _topLeftGeographicMapCellPosition)))
        (if (and (not= _topRightGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) (not= _topLeftGeographicMapCellPosition _topRightGeographicMapCellPosition))
            (do
            (:jm_add _reusableList _topRightGeographicMapCellPosition)))
        (if (and (not= _bottomLeftGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) (not (:jm_contains _reusableList _bottomLeftGeographicMapCellPosition)))
            (do
            (:jm_add _reusableList _bottomLeftGeographicMapCellPosition)))
        (if (and (not= _bottomRightGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) (not (:jm_contains _reusableList _bottomRightGeographicMapCellPosition)))
            (do
            (:jm_add _reusableList _bottomRightGeographicMapCellPosition)))
        (return jreturn _reusableList))))
    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))

(set jproto @{:jm_getAll jm_getAll :jm_getAllDXY jm_getAllDXY})


