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
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ../../../../org/allbinary/graphics/paint/Paintable :as Paintable)
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))

# Java class RTSLayerCompositePaintable
(var jproto nil)
(var jnew_1 nil)
(var jm_update nil)
(var jm_paint nil)
(var jm_setUpgradeCost nil)
(var jm_getUpgradeCost nil)
(var jm_setDownGradeCost nil)
(var jm_getDownGradeCost nil)

    
(set jnew_1 (fn jnew_1 [_upgradableRTSLayerHudPaintable]
    (var this (table/setproto @{:jclass "RTSLayerCompositePaintable" :f_upgradeCost nil :f_downGradeCost nil :f_UPGRADE nil :f_DOWNGRADE nil :f_upgradableRTSLayerHudPaintable nil} jproto))
    (put this :f_upgradeCost ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_downGradeCost ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_UPGRADE "Up: $")
    (put this :f_DOWNGRADE "Down: $-")
    
    (JR/superInit this (Paintable/jnew_0))
        (set (this :f_upgradableRTSLayerHudPaintable) _upgradableRTSLayerHudPaintable)
    this))
    
(set jm_update (fn jm_update [this _rtsLayer]
        (if (:jm_isUpgradeable _rtsLayer)
            (do
            (:jm_setUpgradeCost this (:jm_toString (:jm_appendint (:jm_append (StringMaker/jnew_0) (this :f_UPGRADE)) (:jm_getUpgradeCost _rtsLayer)))))
            (do
            (:jm_setUpgradeCost this ((StringUtil/jm_getInstance) :f_EMPTY_STRING))))
        (if (:jm_isDowngradeable _rtsLayer)
            (do
            (:jm_setDownGradeCost this (:jm_toString (:jm_appendint (:jm_append (StringMaker/jnew_0) (this :f_DOWNGRADE)) (:jm_getDowngradeCost _rtsLayer)))))
            (do
            (:jm_setDownGradeCost this ((StringUtil/jm_getInstance) :f_EMPTY_STRING))))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (:jm_drawString _graphics (:jm_getDownGradeCost this) ((this :f_upgradableRTSLayerHudPaintable) :f_textX) ((this :f_upgradableRTSLayerHudPaintable) :f_costY1) 0)
        (:jm_drawString _graphics (:jm_getUpgradeCost this) ((this :f_upgradableRTSLayerHudPaintable) :f_textX) ((this :f_upgradableRTSLayerHudPaintable) :f_costY) 0)))
    
(set jm_setUpgradeCost (fn jm_setUpgradeCost [this _upgradeCost]
        (set (this :f_upgradeCost) _upgradeCost)))
    
(set jm_getUpgradeCost (fn jm_getUpgradeCost [this]
    (label jreturn
        (return jreturn (this :f_upgradeCost)))))
    
(set jm_setDownGradeCost (fn jm_setDownGradeCost [this _downGradeCost]
        (set (this :f_downGradeCost) _downGradeCost)))
    
(set jm_getDownGradeCost (fn jm_getDownGradeCost [this]
    (label jreturn
        (return jreturn (this :f_downGradeCost)))))

(set jproto (table/setproto @{:jm_update jm_update :jm_paint jm_paint :jm_setUpgradeCost jm_setUpgradeCost :jm_getUpgradeCost jm_getUpgradeCost :jm_setDownGradeCost jm_setDownGradeCost :jm_getDownGradeCost jm_getDownGradeCost} Paintable/jproto))


