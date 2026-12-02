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
# package org.allbinary.game.ag.layer.pickup.points

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class PointsResources
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (jnew_0)))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "PointsResources" :jname "org.allbinary.game.ag.layer.pickup.points.PointsResources" :f_RESOURCE nil :f_RESOURCE_2 nil :f_RESOURCE_3 nil :f_RESOURCE_4 nil} jproto))
    (put this :f_RESOURCE "points_drop_20_by_20.png")
    (put this :f_RESOURCE_2 "points_2_drop_20_by_20.png")
    (put this :f_RESOURCE_3 "points_3_drop_20_by_20.png")
    (put this :f_RESOURCE_4 "points_4_drop_20_by_20.png")
    this))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_SINGLETON)))

(set jproto @{:java-type "PointsResources" :java-interfaces [] })


