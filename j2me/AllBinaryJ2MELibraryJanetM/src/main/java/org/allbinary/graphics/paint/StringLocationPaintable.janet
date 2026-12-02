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
# package org.allbinary.graphics.paint

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./LocationPaintable :as LocationPaintable)

# Java class StringLocationPaintable
(var jproto nil)
(var jnew_1 nil)
(var jm_paintXY nil)

    
(set jnew_1 (fn jnew_1 [_value]
    (var this (JR/constructorTable @{:jclass "StringLocationPaintable" :jname "org.allbinary.graphics.paint.StringLocationPaintable" :f_value nil} jproto))
    (JR/initReceiver this LocationPaintable/jproto LocationPaintable/jnew_0)
    
        (set (this :f_value) _value)
    this))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (JR/invoke _graphics :jm_drawString (this :f_value) _x _y 0)))

(set jproto (table/setproto @{:java-type "StringLocationPaintable" :java-interfaces [] :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY} LocationPaintable/jproto))


