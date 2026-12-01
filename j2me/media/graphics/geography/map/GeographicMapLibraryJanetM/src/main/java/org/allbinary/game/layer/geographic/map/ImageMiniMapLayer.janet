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
(defn- NullImage/jstatic_NULL_IMAGE [& args] (JR/call jfile "../../../../../../javax/microedition/lcdui/NullImage" "jstatic_NULL_IMAGE" args))
(defn- Anchor/jstatic_TOP_LEFT [& args] (JR/call jfile "../../../../../../org/allbinary/graphics/Anchor" "jstatic_TOP_LEFT" args))
(defn- PaintableToImageUtil/jm_getImage [& args] (JR/call jfile "../../../../../../org/allbinary/image/PaintableToImageUtil" "jm_getImage" args))
(import ./MiniMapLayer :as MiniMapLayer)

# Java class ImageMiniMapLayer
(var jproto nil)
(var jnew_2 nil)
(var jm_init nil)
(var jm_paint nil)

    
(set jnew_2 (fn jnew_2 [_geographicMapInterface _viewPosition]
    (var this (table/setproto @{:jclass "ImageMiniMapLayer" :f_image nil :f_anchor 0} jproto))
    (put this :f_image (NullImage/jstatic_NULL_IMAGE))
    (put this :f_anchor (Anchor/jstatic_TOP_LEFT))
        (JR/superInit this (MiniMapLayer/jnew_2 _geographicMapInterface _viewPosition))
    this))
    
(set jm_init (fn jm_init [this]
        (var _aWidth (JR/className (this :f_allBinaryTiledLayer)))
        (var _aHeight (JR/className (this :f_allBinaryTiledLayer)))
        (set (this :f_image) (PaintableToImageUtil/jm_getImage (this :f_allBinaryTiledLayer) _aWidth _aHeight))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (:jm_drawImage _graphics (this :f_image) (this :f_x) (this :f_y) (this :f_anchor))
        (:jm_paintDots this _graphics)))

(set jproto (table/setproto @{:jm_init jm_init :jm_paint jm_paint} MiniMapLayer/jproto))


