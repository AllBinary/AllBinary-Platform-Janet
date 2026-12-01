# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
(import ./LinePathAnimation :as LinePathAnimation)

# Java class LinePathRelativeAnimation
(var jproto nil)
(var jcell_instanceC :jnone)
(var jstatic_instanceC nil)
(var jsetstatic_instanceC nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_paint nil)

(set jstatic_instanceC (fn jstatic_instanceC []
  (when (= jcell_instanceC :jnone) (set jcell_instanceC (jnew_0)))
  jcell_instanceC))
(set jsetstatic_instanceC (fn jsetstatic_instanceC [value] (set jcell_instanceC value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "LinePathRelativeAnimation"} jproto))
    (JR/superInit this (LinePathAnimation/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instanceC)))))
    
(set jm_paint (fn jm_paint [this _graphics _point _nextPoint _tiledLayer]
        (:jm_drawLine _graphics (JR/i32 (- (:jm_getX _nextPoint) (:jm_getXP _tiledLayer))) (JR/i32 (- (:jm_getY _nextPoint) (:jm_getYP _tiledLayer))) (JR/i32 (- (:jm_getX _point) (:jm_getXP _tiledLayer))) (JR/i32 (- (:jm_getY _point) (:jm_getYP _tiledLayer))))))

(set jproto (table/setproto @{:jm_paint jm_paint} LinePathAnimation/jproto))


