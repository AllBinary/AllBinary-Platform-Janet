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
(import ./Paintable :as Paintable)

# Java class StatePaintable
(var jproto nil)
(var jnew_0 nil)
(var jm_setState nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "StatePaintable" :jname "org.allbinary.graphics.paint.StatePaintable"} jproto))
    (JR/initReceiver this Paintable/jproto Paintable/jnew_0)
    this))
    
(set jm_setState (fn jm_setState [this _state]
    nil))

(set jproto (table/setproto @{:java-type "StatePaintable" :java-interfaces ["StateControlledInterface" ] :jm_setState jm_setState :jm_setState_1 jm_setState} Paintable/jproto))


