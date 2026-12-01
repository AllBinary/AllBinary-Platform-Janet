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
# package org.allbinary.game.layer.unit

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ImageItem/jstatic_LAYOUT_DEFAULT [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/ImageItem" "jstatic_LAYOUT_DEFAULT" args))
(defn- RTSGameStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/RTSGameStrings" "jm_getInstance" args))
(defn- LayerInterfaceFactoryImageItem/jnew_7 [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/item/LayerInterfaceFactoryImageItem" "jnew_7" args))
(defn- RTSLayerTextAnimation/jnew_2 [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/item/RTSLayerTextAnimation" "jnew_2" args))
(defn- GameFeatureImageCacheFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/image/GameFeatureImageCacheFactory" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- CustomItemUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/form/item/CustomItemUtil" "jm_getInstance" args))

# Java class UnitItemArrayFactory
(var jproto nil)
(var jcell_ITEMS :jnone)
(var jstatic_ITEMS nil)
(var jsetstatic_ITEMS nil)
(var jnew_1 nil)
(var jm_createFlagItem nil)
(var jm_createNamedFlagItem nil)
(var jm_getItems nil)
(var jm_getResources nil)
(var jm_indexOf nil)

(set jstatic_ITEMS (fn jstatic_ITEMS []
  (when (= jcell_ITEMS :jnone) (set jcell_ITEMS ((CustomItemUtil/jm_getInstance) :f_CUSTOM_ITEM_ARRAY)))
  jcell_ITEMS))
(set jsetstatic_ITEMS (fn jsetstatic_ITEMS [value] (set jcell_ITEMS value)))

    
(set jnew_1 (fn jnew_1 [_resources]
    (var this (table/setproto @{:jclass "UnitItemArrayFactory" :f_commonSeps nil :f_basicColor nil :f_resources nil} jproto))
    (put this :f_commonSeps (CommonSeps/jm_getInstance))
    (put this :f_basicColor ((BasicColorFactory/jm_getInstance) :f_WHITE))
    
        (set (this :f_resources) _resources)
    this))
    
(set jm_createFlagItem (fn jm_createFlagItem [this _flagResources _layerInterfaceFactoryInterface]
    (label jreturn
        (var _name (_flagResources :f_NAME))
        (var _index (JR/indexOf _name ((this :f_commonSeps) :f_SPACE)))
        (if (>= _index 0)
            (do
            (set _name (JR/substring _name _index))))
        (return jreturn (:jm_createNamedFlagItem this _flagResources _name _layerInterfaceFactoryInterface)))))
    
(set jm_createNamedFlagItem (fn jm_createNamedFlagItem [this _flagResources _name _layerInterfaceFactoryInterface]
    (label jreturn
        (var _IMAGE_CACHE (GameFeatureImageCacheFactory/jm_getInstance))
        (var _image (:jm_getWithKey _IMAGE_CACHE (_flagResources :f_RESOURCE_ICON)))
        (var _item (LayerInterfaceFactoryImageItem/jnew_7 _name _image (ImageItem/jstatic_LAYOUT_DEFAULT) (_flagResources :f_NAME) (this :f_basicColor) @[(RTSLayerTextAnimation/jnew_2 ((RTSGameStrings/jm_getInstance) :f_DRAGGABLE) _image)] _layerInterfaceFactoryInterface))
        (return jreturn _item))))
    
(set jm_getItems (fn jm_getItems [this]
    (label jreturn
        (return jreturn (jstatic_ITEMS)))))
    
(set jm_getResources (fn jm_getResources [this]
    (label jreturn
        (return jreturn (this :f_resources)))))
    
(set jm_indexOf (fn jm_indexOf [this _basicGameResources]
    (label jreturn
        (do
            (var _index (JR/i32 (- (length (this :f_resources)) 1)))
            (while (>= _index 0)
                (do
            (if (= ((this :f_resources) _index) _basicGameResources)
                (do
                (return jreturn _index))))
                (do (set _index (JR/i32 (- _index 1))))))
        (return jreturn (JR/i32 (- 1))))))

(set jproto @{:jm_createFlagItem jm_createFlagItem :jm_createNamedFlagItem jm_createNamedFlagItem :jm_getItems jm_getItems :jm_getResources jm_getResources :jm_indexOf jm_indexOf})


