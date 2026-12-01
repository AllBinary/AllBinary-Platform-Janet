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

# Java class TiledLayerUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_keepOnBorderdMapX nil)
(var jm_keepOnBorderdMapY nil)
(var jm_keepOnMapX nil)
(var jm_keepOnMapY nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "TiledLayerUtil"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_keepOnBorderdMapX (fn jm_keepOnBorderdMapX [this _terrainTiledLayer _x _width _mapBorderBufferWidth]
    (label jreturn
        (var _newX _x)
        (var _maxRight (JR/i32 (- (JR/i32 (- (:jm_getWidth _terrainTiledLayer) _width)) _mapBorderBufferWidth)))
        (if (> (JR/i32 (+ _x _width)) _maxRight)
            (do
            (set _newX _maxRight)))
        (if (< _x _mapBorderBufferWidth)
            (do
            (set _newX _mapBorderBufferWidth)))
        (return jreturn _newX))))
    
(set jm_keepOnBorderdMapY (fn jm_keepOnBorderdMapY [this _terrainTiledLayer _y _height _mapBorderBufferHeight]
    (label jreturn
        (var _newY _y)
        (var _maxBottom (JR/i32 (- (JR/i32 (- (:jm_getHeight _terrainTiledLayer) _height)) _mapBorderBufferHeight)))
        (if (> (JR/i32 (+ _y _height)) _maxBottom)
            (do
            (set _newY _maxBottom)))
        (if (< _y _mapBorderBufferHeight)
            (do
            (set _newY _mapBorderBufferHeight)))
        (return jreturn _newY))))
    
(set jm_keepOnMapX (fn jm_keepOnMapX [this _terrainTiledLayer _x _width]
    (label jreturn
        (var _newX _x)
        (var _maxRight (JR/i32 (- (:jm_getWidth _terrainTiledLayer) _width)))
        (if (>= _x _maxRight)
            (do
            (set _newX _maxRight)))
        (if (< _x 0)
            (do
            (set _newX 0)))
        (return jreturn _newX))))
    
(set jm_keepOnMapY (fn jm_keepOnMapY [this _terrainTiledLayer _y _height]
    (label jreturn
        (var _newY _y)
        (var _maxBottom (JR/i32 (- (:jm_getHeight _terrainTiledLayer) _height)))
        (if (>= _y _maxBottom)
            (do
            (set _newY _maxBottom)))
        (if (< _y 0)
            (do
            (set _newY 0)))
        (return jreturn _newY))))

(set jproto @{:jm_keepOnBorderdMapX jm_keepOnBorderdMapX :jm_keepOnBorderdMapY jm_keepOnBorderdMapY :jm_keepOnMapX jm_keepOnMapX :jm_keepOnMapY jm_keepOnMapY})


