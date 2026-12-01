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
# package org.allbinary.game.layer.geological.resources

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../org/allbinary/game/layer/waypoint/WaypointLayer :as WaypointLayer)
(defn- GeologicalResourceInfoHudPaintableSingleton/jm_getInstance [& args] (JR/call jfile "./GeologicalResourceInfoHudPaintableSingleton" "jm_getInstance" args))

# Java class ResourceWaypointLayer
(var jproto nil)
(var jnew_10 nil)
(var jm_createHudPaintable nil)
(var jm_getHudPaintable nil)

    
(set jnew_10 (fn jnew_10 [_remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y]
    (var this (table/setproto @{:jclass "ResourceWaypointLayer"} jproto))
        (JR/superInit this (WaypointLayer/jnew_10 _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y))
    this))
    
(set jm_createHudPaintable (fn jm_createHudPaintable [this]
    (label jreturn
        (var _rtsLayerHudPaintable (GeologicalResourceInfoHudPaintableSingleton/jm_getInstance))
        (:jm_setBasicColorP _rtsLayerHudPaintable (JR/className (this :f_allBinaryGameLayerManagerP)))
        (:jm_setRtsLayer _rtsLayerHudPaintable this)
        (return jreturn _rtsLayerHudPaintable))))
    
(set jm_getHudPaintable (fn jm_getHudPaintable [this]
    (label jreturn
        (var _rtsLayerHudPaintable (GeologicalResourceInfoHudPaintableSingleton/jm_getInstance))
        (return jreturn _rtsLayerHudPaintable))))

(set jproto (table/setproto @{:jm_createHudPaintable jm_createHudPaintable :jm_getHudPaintable jm_getHudPaintable} WaypointLayer/jproto))


