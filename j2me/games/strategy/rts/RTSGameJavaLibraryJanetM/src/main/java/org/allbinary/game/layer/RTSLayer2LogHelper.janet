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

# Java class RTSLayer2LogHelper
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_steeringUp nil)
(var jm_steeringFireOrStop nil)
(var jm_buildingAbove nil)
(var jm_buildingChaseLeft nil)
(var jm_buildingChaseRight nil)
(var jm_buildingDown nil)
(var jm_buildingChaseDown nil)
(var jm_buildingChaseUp nil)
(var jm_buildingLeft nil)
(var jm_buildingRight nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RTSLayer2LogHelper"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_steeringUp (fn jm_steeringUp [this _pathFindingLayerInterface]
    nil))
    
(set jm_steeringFireOrStop (fn jm_steeringFireOrStop [this _pathFindingLayerInterface]
    nil))
    
(set jm_buildingAbove (fn jm_buildingAbove [this _pathFindingLayerInterface]
    nil))
    
(set jm_buildingChaseLeft (fn jm_buildingChaseLeft [this _pathFindingLayerInterface _angle]
    nil))
    
(set jm_buildingChaseRight (fn jm_buildingChaseRight [this _pathFindingLayerInterface _angle]
    nil))
    
(set jm_buildingDown (fn jm_buildingDown [this _pathFindingLayerInterface]
    nil))
    
(set jm_buildingChaseDown (fn jm_buildingChaseDown [this _pathFindingLayerInterface _angle]
    nil))
    
(set jm_buildingChaseUp (fn jm_buildingChaseUp [this _pathFindingLayerInterface _angle]
    nil))
    
(set jm_buildingLeft (fn jm_buildingLeft [this]
    nil))
    
(set jm_buildingRight (fn jm_buildingRight [this]
    nil))

(set jproto @{:jm_steeringUp jm_steeringUp :jm_steeringFireOrStop jm_steeringFireOrStop :jm_buildingAbove jm_buildingAbove :jm_buildingChaseLeft jm_buildingChaseLeft :jm_buildingChaseRight jm_buildingChaseRight :jm_buildingDown jm_buildingDown :jm_buildingChaseDown jm_buildingChaseDown :jm_buildingChaseUp jm_buildingChaseUp :jm_buildingLeft jm_buildingLeft :jm_buildingRight jm_buildingRight})


