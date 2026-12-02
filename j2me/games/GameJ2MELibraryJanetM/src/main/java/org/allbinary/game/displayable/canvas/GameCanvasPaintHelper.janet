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
# package org.allbinary.game.displayable.canvas

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/graphics/paint/ProcessPaintable :as ProcessPaintable)

# Java class GameCanvasPaintHelper
(var jproto nil)
(var jnew_1 nil)
(var jm_process nil)
(var jm_paint nil)

    
(set jnew_1 (fn jnew_1 [_gameCanvas]
    (var this (JR/constructorTable @{:jclass "GameCanvasPaintHelper" :jname "org.allbinary.game.displayable.canvas.GameCanvasPaintHelper" :f_gameCanvas nil} jproto))
    (JR/initReceiver this ProcessPaintable/jproto ProcessPaintable/jnew_0)
    
        (set (this :f_gameCanvas) _gameCanvas)
    this))
    
(set jm_process (fn jm_process [this]
    nil))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_gameCanvas) :jm_draw _graphics)))

(set jproto (table/setproto @{:java-type "GameCanvasPaintHelper" :java-interfaces [] :jm_process jm_process :jm_process_0 jm_process :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint} ProcessPaintable/jproto))


