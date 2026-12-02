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
# package org.allbinary.game.paint

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./ColorFillPaintable :as ColorFillPaintable)

# Java class OverScanColorFillPaintable
(var jproto nil)
(var jnew_1 nil)
(var jm_paint nil)

    
(set jnew_1 (fn jnew_1 [_basicColor]
    (var this (JR/constructorTable @{:jclass "OverScanColorFillPaintable" :jname "org.allbinary.game.paint.OverScanColorFillPaintable"} jproto))
        (JR/initReceiver this ColorFillPaintable/jproto ColorFillPaintable/jnew_1 _basicColor)
    this))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke _graphics :jm_setColor (this :f_colorP))
        (JR/invoke _graphics :jm_fillRect (JR/i32 (- (JR/invoke _graphics :jm_getClipX))) (JR/i32 (- (JR/invoke _graphics :jm_getClipY))) (JR/i32 (+ (JR/invoke (this :f_displayInfoSingleton) :jm_getLastWidth) (JR/i32 (* (JR/invoke _graphics :jm_getClipX) 2)))) (JR/i32 (+ (JR/invoke (this :f_displayInfoSingleton) :jm_getLastHeight) (JR/i32 (* (JR/invoke _graphics :jm_getClipY) 2)))))))

(set jproto (table/setproto @{:java-type "OverScanColorFillPaintable" :java-interfaces [] :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint} ColorFillPaintable/jproto))


