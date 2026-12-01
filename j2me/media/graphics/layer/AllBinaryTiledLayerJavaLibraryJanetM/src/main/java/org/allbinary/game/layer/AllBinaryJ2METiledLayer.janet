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
(defn- Font/jm_getFont [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jm_getFont" args))
(defn- Font/jstatic_FACE_SYSTEM [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_FACE_SYSTEM" args))
(defn- Font/jstatic_STYLE_PLAIN [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_STYLE_PLAIN" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(import ../../../../java/lang/Integer :as Integer)
(import ./AllBinaryTiledLayer :as AllBinaryTiledLayer)

# Java class AllBinaryJ2METiledLayer
(var jproto nil)
(var jnew_4 nil)
(var jm_paint nil)
(var jm_paintDebug nil)
(var jm_moveDXY nil)
(var jm_setPosition nil)
(var jm_getTiledLayer nil)
(var jm_getCellWidth nil)
(var jm_getCellHeight nil)
(var jm_getCell nil)
(var jm_getColumns nil)
(var jm_getRows nil)
(var jm_setCell nil)
(var jm_getAnimatedTile nil)

    
(set jnew_4 (fn jnew_4 [_dataId _tiledLayer _mapTwoDArray _debugColor]
    (var this (table/setproto @{:jclass "AllBinaryJ2METiledLayer" :f_tiledLayerP nil :f_debugColor 0 :f_font2 nil} jproto))
    
    
    (put this :f_font2 (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_PLAIN) 4))
        (JR/superInit this (AllBinaryTiledLayer/jnew_5 _dataId (:jm_getWidth _tiledLayer) (:jm_getHeight _tiledLayer) (:jm_getCellWidth _tiledLayer) (:jm_getCellHeight _tiledLayer)))
        (set (this :f_tiledLayerP) _tiledLayer)
        (set (this :f_debugColor) _debugColor)
        (:jm_setCells this _mapTwoDArray)
    this))
    
(set jm_paint (fn jm_paint [this _graphics]
        (:jm_paint (this :f_tiledLayerP) _graphics)))
    
(set jm_paintDebug (fn jm_paintDebug [this _graphics]
        (var _font (:jm_getFont _graphics))
        (:jm_setFont _graphics (this :f_font2))
        (:jm_setColor _graphics (this :f_debugColor))
        (var _x (:jm_getX (this :f_tiledLayerP)))
        (var _y (:jm_getY (this :f_tiledLayerP)))
        (var _firstColumn 0)
        (var _firstRow 0)
        (var _totalColumns (:jm_getColumns (this :f_tiledLayerP)))
        (var _totalRows (:jm_getRows (this :f_tiledLayerP)))
        (var _x0 _x)
        (var _tile 0)
        (var _tileHeight (:jm_getCellHeight (this :f_tiledLayerP)))
        (var _tileWidth (:jm_getCellWidth (this :f_tiledLayerP)))
        (var _commonSeps (CommonSeps/jm_getInstance))
        (var _stringMaker (StringMaker/jnew_0))
        (do
            (var _rowIndex _firstRow)
            (while (< _rowIndex _totalRows)
                (do
            (set _x _x0)
            (do
                (var _columnIndex _firstColumn)
                (while (< _columnIndex _totalColumns)
                    (label jcontinue
                (set _tile (:jm_getCell (this :f_tiledLayerP) _columnIndex _rowIndex))
                (if (< _tile 0)
                    (do
                    (set _tile (:jm_getAnimatedTile (this :f_tiledLayerP) _tile))))
                (if (= _tile 0)
                    (do
                    (return jcontinue)))
                (set _tile (JR/i32 (- _tile 1)))
                (:jm_delete _stringMaker 0 (:jm_length _stringMaker))
                (:jm_drawString _graphics (:jm_toString (:jm_appendint (:jm_append (:jm_appendint (:jm_append (:jm_appendint _stringMaker _columnIndex) (_commonSeps :f_COMMA)) _rowIndex) (_commonSeps :f_COLON)) _tile)) (JR/i32 (+ _x 5)) (JR/i32 (+ _y 10)) 0))
                    (do (set _columnIndex (JR/i32 (+ _columnIndex 1))) (set _x (JR/i32 (+ _x _tileWidth)))))))
                (do (set _rowIndex (JR/i32 (+ _rowIndex 1))) (set _y (JR/i32 (+ _y _tileHeight))))))
        (:jm_setFont _graphics _font)))
    
(set jm_moveDXY (fn jm_moveDXY [this _dx _dy]
        (:jm_move (this :f_tiledLayerP) _dx _dy)
        ((get AllBinaryTiledLayer/jproto :jm_moveDXY) this (JR/i32 (- _dx)) (JR/i32 (- _dy)))))
    
(set jm_setPosition (fn jm_setPosition [this _x _y _z]
        (:jm_setPosition (this :f_tiledLayerP) _x _y)
        ((get AllBinaryTiledLayer/jproto :jm_setPosition) this (JR/i32 (- _x)) (JR/i32 (- _y)) _z)))
    
(set jm_getTiledLayer (fn jm_getTiledLayer [this]
    (label jreturn
        (return jreturn (this :f_tiledLayerP)))))
    
(set jm_getCellWidth (fn jm_getCellWidth [this]
    (label jreturn
        (return jreturn (:jm_getCellWidth (this :f_tiledLayerP))))))
    
(set jm_getCellHeight (fn jm_getCellHeight [this]
    (label jreturn
        (return jreturn (:jm_getCellHeight (this :f_tiledLayerP))))))
    
(set jm_getCell (fn jm_getCell [this _col _row]
    (label jreturn
        (return jreturn (:jm_getCell (this :f_tiledLayerP) _col _row)))))
    
(set jm_getColumns (fn jm_getColumns [this]
    (label jreturn
        (return jreturn (:jm_getColumns (this :f_tiledLayerP))))))
    
(set jm_getRows (fn jm_getRows [this]
    (label jreturn
        (return jreturn (:jm_getRows (this :f_tiledLayerP))))))
    
(set jm_setCell (fn jm_setCell [this _col _row _index]
        (:jm_setCell (this :f_tiledLayerP) _col _row _index)))
    
(set jm_getAnimatedTile (fn jm_getAnimatedTile [this _animationTileIndex]
    (label jreturn
        (return jreturn (:jm_getAnimatedTile (this :f_tiledLayerP) _animationTileIndex)))))

(set jproto (table/setproto @{:jm_paint jm_paint :jm_paintDebug jm_paintDebug :jm_moveDXY jm_moveDXY :jm_setPosition jm_setPosition :jm_getTiledLayer jm_getTiledLayer :jm_getCellWidth jm_getCellWidth :jm_getCellHeight jm_getCellHeight :jm_getCell jm_getCell :jm_getColumns jm_getColumns :jm_getRows jm_getRows :jm_setCell jm_setCell :jm_getAnimatedTile jm_getAnimatedTile} AllBinaryTiledLayer/jproto))


