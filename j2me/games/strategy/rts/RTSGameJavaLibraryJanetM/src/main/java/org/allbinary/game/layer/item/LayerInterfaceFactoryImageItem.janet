# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer.item

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/graphics/form/item/ABCustomImageItem :as ABCustomImageItem)

# Java class LayerInterfaceFactoryImageItem
(var jproto nil)
(var jnew_7 nil)
(var jm_getLayerInterfaceFactoryInterface nil)
(var jm_paintXY nil)

    
(set jnew_7 (fn jnew_7 [_label _img _layout _altText _basicColor _animationArray _layerInterfaceFactoryInterface]
    (var this (table/setproto @{:jclass "LayerInterfaceFactoryImageItem" :f_animationArray nil :f_layerInterfaceFactoryInterface nil} jproto))
    
    
        (JR/superInit this (ABCustomImageItem/jnew_6 _label _img _layout _altText _basicColor 0))
        (set (this :f_animationArray) _animationArray)
        (set (this :f_layerInterfaceFactoryInterface) _layerInterfaceFactoryInterface)
    this))
    
(set jm_getLayerInterfaceFactoryInterface (fn jm_getLayerInterfaceFactoryInterface [this]
    (label jreturn
        (return jreturn (this :f_layerInterfaceFactoryInterface)))))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        ((get ABCustomImageItem/jproto :jm_paintXY) this _graphics _x _y)
        (do
            (var _index (length (this :f_animationArray)))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (JR/className ((this :f_animationArray) _index)))))))

(set jproto (table/setproto @{:jm_getLayerInterfaceFactoryInterface jm_getLayerInterfaceFactoryInterface :jm_paintXY jm_paintXY} ABCustomImageItem/jproto))


