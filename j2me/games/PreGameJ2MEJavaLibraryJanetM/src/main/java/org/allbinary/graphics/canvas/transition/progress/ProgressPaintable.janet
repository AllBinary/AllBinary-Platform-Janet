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
# package org.allbinary.graphics.canvas.transition.progress

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../org/allbinary/graphics/paint/Paintable :as Paintable)

# Java class ProgressPaintable
(var jproto nil)
(var jnew_1 nil)
(var jm_paint nil)

    
(set jnew_1 (fn jnew_1 [_progressCanvas]
    (var this (JR/constructorTable @{:jclass "ProgressPaintable" :jname "org.allbinary.graphics.canvas.transition.progress.ProgressPaintable" :f_progressCanvas nil} jproto))
    (JR/initReceiver this Paintable/jproto Paintable/jnew_0)
    
        (set (this :f_progressCanvas) _progressCanvas)
    this))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_progressCanvas) :jm_paint2 _graphics)))

(set jproto (table/setproto @{:java-type "ProgressPaintable" :java-interfaces [] :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint} Paintable/jproto))


