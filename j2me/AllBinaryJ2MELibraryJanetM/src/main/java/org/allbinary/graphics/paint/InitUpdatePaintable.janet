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

# Java class InitUpdatePaintable
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_update nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "InitUpdatePaintable" :jname "org.allbinary.graphics.paint.InitUpdatePaintable"} jproto))
    (JR/initReceiver this Paintable/jproto Paintable/jnew_0)
    this))
    
(set jm_init (fn jm_init [this]
    nil))
    
(set jm_update (fn jm_update [this]
    nil))

(set jproto (table/setproto @{:java-type "InitUpdatePaintable" :java-interfaces ["InitUpdatePaintableInterface" ] :jm_init jm_init :jm_init_0 jm_init :jm_update jm_update :jm_update_0 jm_update} Paintable/jproto))


