# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(import ../../../../org/allbinary/layer/Layer :as Layer)
(import ../../../../java/lang/Integer :as Integer)

# Java class AllBinaryTiledLayer
(var jproto nil)
(var jnew_5 nil)
(var jm_setCells nil)
(var jm_updateCells nil)
(var jm_getName nil)
(var jm_paint nil)
(var jm_paintThreed nil)
(var jm_getX2 nil)
(var jm_getY2 nil)
(var jm_getZ2 nil)
(var jm_getCellWidth nil)
(var jm_getCellHeight nil)
(var jm_getCell nil)
(var jm_getColumns nil)
(var jm_getRows nil)
(var jm_setCell nil)
(var jm_getHalfWidth nil)
(var jm_getHalfHeight nil)
(var jm_getDataId nil)
(var jm_getHalfCellWidth nil)
(var jm_getHalfCellHeight nil)
(var jm_isOnTileLayer nil)
(var jm_getAnimatedTile nil)

    
(set jnew_5 (fn jnew_5 [_dataId _width _height _cellWidth _cellHeight]
    (var this (table/setproto @{:jclass "AllBinaryTiledLayer" :f_cellWidth 0 :f_cellHeight 0 :f_halfWidth 0 :f_halfHeight 0 :f_halfCellWidth 0 :f_halfCellHeight 0 :f_dataId nil} jproto))
    
    
    
    
    
    
    
        (JR/superInit this (Layer/jnew_2 0 0))
        (set (this :f_dataId) _dataId)
        (:jm_setLayerWidth this _width)
        (:jm_setLayerHeight this _height)
        ((get Layer/jproto :jm_setPosition) this 0 0 0)
        (set (this :f_cellWidth) _cellWidth)
        (set (this :f_cellHeight) _cellHeight)
        (set (this :f_halfWidth) (brshift (:jm_getWidth this) 1))
        (set (this :f_halfHeight) (brshift (:jm_getHeight this) 1))
        (set (this :f_halfCellWidth) (brshift _cellWidth 1))
        (set (this :f_halfCellHeight) (brshift _cellHeight 1))
    this))
    
(set jm_setCells (fn jm_setCells [this _mapTwoDArray]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer "Start: r: ")
        (:jm_appendint _stringBuffer (length _mapTwoDArray))
        (:jm_append _stringBuffer " c: ")
        (:jm_appendint _stringBuffer (length (_mapTwoDArray 0)))
        (:jm_append _stringBuffer " rows: ")
        (:jm_appendint _stringBuffer (:jm_getRows this))
        (:jm_append _stringBuffer " columns: ")
        (:jm_appendint _stringBuffer (:jm_getColumns this))
        (JR/className (this :f_logUtil))
        (var _rows (:jm_getRows this))
        (var _columns (:jm_getColumns this))
        (do
            (var _col 0)
            (while (< _col _columns)
                (do
            (do
                (var _row 0)
                (while (< _row _rows)
                    (do
                (:jm_setCell this _col _row ((_mapTwoDArray _row) _col)))
                    (do (set _row (JR/i32 (+ _row 1)))))))
                (do (set _col (JR/i32 (+ _col 1))))))))
    
(set jm_updateCells (fn jm_updateCells [this _mapTwoDArray _fromTileId _toTileId]
        (var _rows (:jm_getRows this))
        (var _columns (:jm_getColumns this))
        (do
            (var _col 0)
            (while (< _col _columns)
                (do
            (do
                (var _row 0)
                (while (< _row _rows)
                    (do
                (if (= _fromTileId ((_mapTwoDArray _row) _col))
                    (do
                    (set ((_mapTwoDArray _row) _col) _toTileId)
                    (:jm_setCell this _col _row ((_mapTwoDArray _row) _col)))))
                    (do (set _row (JR/i32 (+ _row 1)))))))
                (do (set _col (JR/i32 (+ _col 1))))))))
    
(set jm_getName (fn jm_getName [this]
    (label jreturn
        (return jreturn (JR/className this)))))
    
(set jm_paint (fn jm_paint [this _graphics]
    nil))
    
(set jm_paintThreed (fn jm_paintThreed [this _graphics]
    nil))
    
(set jm_getX2 (fn jm_getX2 [this]
    (label jreturn
        (return jreturn (JR/i32 (+ (this :f_x) (:jm_getWidth this)))))))
    
(set jm_getY2 (fn jm_getY2 [this]
    (label jreturn
        (return jreturn (JR/i32 (+ (this :f_y) (:jm_getHeight this)))))))
    
(set jm_getZ2 (fn jm_getZ2 [this]
    (label jreturn
        (return jreturn (JR/i32 (+ (this :f_z) (:jm_getDepth this)))))))
    
(set jm_getCellWidth (fn jm_getCellWidth [this]
    (label jreturn
        (return jreturn (this :f_cellWidth)))))
    
(set jm_getCellHeight (fn jm_getCellHeight [this]
    (label jreturn
        (return jreturn (this :f_cellHeight)))))
    
(set jm_getCell (fn jm_getCell [this _col _row]
    (label jreturn
        (return jreturn (JR/i32 (- 1))))))
    
(set jm_getColumns (fn jm_getColumns [this]
    (label jreturn
        (return jreturn (JR/i32 (- 1))))))
    
(set jm_getRows (fn jm_getRows [this]
    (label jreturn
        (return jreturn (JR/i32 (- 1))))))
    
(set jm_setCell (fn jm_setCell [this _col _row _tileIndex]
    nil))
    
(set jm_getHalfWidth (fn jm_getHalfWidth [this]
    (label jreturn
        (return jreturn (this :f_halfWidth)))))
    
(set jm_getHalfHeight (fn jm_getHalfHeight [this]
    (label jreturn
        (return jreturn (this :f_halfHeight)))))
    
(set jm_getDataId (fn jm_getDataId [this]
    (label jreturn
        (return jreturn (this :f_dataId)))))
    
(set jm_getHalfCellWidth (fn jm_getHalfCellWidth [this]
    (label jreturn
        (return jreturn (this :f_halfCellWidth)))))
    
(set jm_getHalfCellHeight (fn jm_getHalfCellHeight [this]
    (label jreturn
        (return jreturn (this :f_halfCellHeight)))))
    
(set jm_isOnTileLayer (fn jm_isOnTileLayer [this _column _row]
    (label jreturn
        (if (and (and (and (> (:jm_getColumns this) _column) (> (:jm_getRows this) _row)) (>= _row 0)) (>= _column 0))
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))
    
(set jm_getAnimatedTile (fn jm_getAnimatedTile [this _animationTileIndex]
    (label jreturn
        (return jreturn _animationTileIndex))))

(set jproto (table/setproto @{:jm_setCells jm_setCells :jm_updateCells jm_updateCells :jm_getName jm_getName :jm_paint jm_paint :jm_paintThreed jm_paintThreed :jm_getX2 jm_getX2 :jm_getY2 jm_getY2 :jm_getZ2 jm_getZ2 :jm_getCellWidth jm_getCellWidth :jm_getCellHeight jm_getCellHeight :jm_getCell jm_getCell :jm_getColumns jm_getColumns :jm_getRows jm_getRows :jm_setCell jm_setCell :jm_getHalfWidth jm_getHalfWidth :jm_getHalfHeight jm_getHalfHeight :jm_getDataId jm_getDataId :jm_getHalfCellWidth jm_getHalfCellWidth :jm_getHalfCellHeight jm_getHalfCellHeight :jm_isOnTileLayer jm_isOnTileLayer :jm_getAnimatedTile jm_getAnimatedTile} Layer/jproto))


