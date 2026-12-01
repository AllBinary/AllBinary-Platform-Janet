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
(import ../../../../org/allbinary/graphics/form/item/ABCustomItem :as ABCustomItem)

# Java class TileLayerItem
(var jproto nil)
(var jnew_6 nil)
(var jm_setOwner nil)
(var jm_getMinimumWidth nil)
(var jm_getMinimumHeight nil)
(var jm_getMinContentHeight nil)
(var jm_getMinContentWidth nil)
(var jm_getPrefContentHeight nil)
(var jm_getPrefContentWidth nil)
(var jm_paintXY nil)
(var jm_paintUnselected nil)
(var jm_getLabel nil)

    
(set jnew_6 (fn jnew_6 [_label _tiledLayer _layout _altText _backgroundBasicColor _foregroundBasicColor]
    (var this (table/setproto @{:jclass "TileLayerItem" :f_tiledLayer nil} jproto))
    
        (JR/superInit this (ABCustomItem/jnew_3 _label _backgroundBasicColor _foregroundBasicColor))
        (set (this :f_tiledLayer) _tiledLayer)
    this))
    
(set jm_setOwner (fn jm_setOwner [this _owner]
    nil))
    
(set jm_getMinimumWidth (fn jm_getMinimumWidth [this]
    (label jreturn
        (return jreturn (:jm_getWidth (this :f_tiledLayer))))))
    
(set jm_getMinimumHeight (fn jm_getMinimumHeight [this]
    (label jreturn
        (return jreturn (:jm_getHeight (this :f_tiledLayer))))))
    
(set jm_getMinContentHeight (fn jm_getMinContentHeight [this]
    (label jreturn
        (return jreturn (:jm_getHeight (this :f_tiledLayer))))))
    
(set jm_getMinContentWidth (fn jm_getMinContentWidth [this]
    (label jreturn
        (return jreturn (:jm_getWidth (this :f_tiledLayer))))))
    
(set jm_getPrefContentHeight (fn jm_getPrefContentHeight [this _width]
    (label jreturn
        (return jreturn (:jm_getHeight (this :f_tiledLayer))))))
    
(set jm_getPrefContentWidth (fn jm_getPrefContentWidth [this _height]
    (label jreturn
        (return jreturn (:jm_getWidth (this :f_tiledLayer))))))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (:jm_setPosition (this :f_tiledLayer) _x _y (:jm_getZP (this :f_tiledLayer)))
        (:jm_paint (this :f_tiledLayer) _graphics)))
    
(set jm_paintUnselected (fn jm_paintUnselected [this _graphics _x _y]
    nil))
    
(set jm_getLabel (fn jm_getLabel [this]
    (label jreturn
        (return jreturn ((get ABCustomItem/jproto :jm_getLabel) this)))))

(set jproto (table/setproto @{:jm_setOwner jm_setOwner :jm_getMinimumWidth jm_getMinimumWidth :jm_getMinimumHeight jm_getMinimumHeight :jm_getMinContentHeight jm_getMinContentHeight :jm_getMinContentWidth jm_getMinContentWidth :jm_getPrefContentHeight jm_getPrefContentHeight :jm_getPrefContentWidth jm_getPrefContentWidth :jm_paintXY jm_paintXY :jm_paintUnselected jm_paintUnselected :jm_getLabel jm_getLabel} ABCustomItem/jproto))


