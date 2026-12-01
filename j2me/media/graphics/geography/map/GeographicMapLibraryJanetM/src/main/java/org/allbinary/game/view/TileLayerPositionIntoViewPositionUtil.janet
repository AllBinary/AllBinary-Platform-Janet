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
# package org.allbinary.game.view

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class TileLayerPositionIntoViewPositionUtil
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "TileLayerPositionIntoViewPositionUtil"} jproto))
    this))

    
(set jm_init (fn jm_init [_gameCanvasInterface _viewPosition]
        (var _geographicMapCompositeInterface (:jm_getLayerManager _gameCanvasInterface))
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (var _tiledLayer (:jm_getAllBinaryTiledLayer _geographicMapInterface))
        (:jm_setTiledLayer _viewPosition _tiledLayer)))

(set jproto @{})


