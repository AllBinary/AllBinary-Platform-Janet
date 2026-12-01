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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ./RTSLayerCompositePaintable :as RTSLayerCompositePaintable)

# Java class UpgradableWideRTSLayerPaintable
(var jproto nil)
(var jnew_1 nil)
(var jm_update nil)
(var jm_paint nil)
(var jm_setCost nil)
(var jm_getCost nil)

    
(set jnew_1 (fn jnew_1 [_upgradableRTSLayerHudPaintable]
    (var this (table/setproto @{:jclass "UpgradableWideRTSLayerPaintable" :f_cost nil} jproto))
    (put this :f_cost ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
        (JR/superInit this (RTSLayerCompositePaintable/jnew_1 _upgradableRTSLayerHudPaintable))
    this))
    
(set jm_update (fn jm_update [this _rtsLayer]
        ((get RTSLayerCompositePaintable/jproto :jm_update) this _rtsLayer)
        (:jm_setCost this (:jm_toString (:jm_append (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getUpgradeCost this)) ((CommonSeps/jm_getInstance) :f_SPACE)) (:jm_getDownGradeCost this))))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (:jm_drawString _graphics (:jm_getCost this) ((this :f_upgradableRTSLayerHudPaintable) :f_textX) ((this :f_upgradableRTSLayerHudPaintable) :f_costY) 0)))
    
(set jm_setCost (fn jm_setCost [this _cost]
        (set (this :f_cost) _cost)))
    
(set jm_getCost (fn jm_getCost [this]
    (label jreturn
        (return jreturn (this :f_cost)))))

(set jproto (table/setproto @{:jm_update jm_update :jm_paint jm_paint :jm_setCost jm_setCost :jm_getCost jm_getCost} RTSLayerCompositePaintable/jproto))


