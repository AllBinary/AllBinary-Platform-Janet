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
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(import ./RTSLayer2LogHelper :as RTSLayer2LogHelper)

# Java class RTSLayer2SelectedLogHelper
(var jproto nil)
(var jcell_instanceC :jnone)
(var jstatic_instanceC nil)
(var jsetstatic_instanceC nil)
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

(set jstatic_instanceC (fn jstatic_instanceC []
  (when (= jcell_instanceC :jnone) (set jcell_instanceC (jnew_0)))
  jcell_instanceC))
(set jsetstatic_instanceC (fn jsetstatic_instanceC [value] (set jcell_instanceC value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RTSLayer2SelectedLogHelper" :f_logUtil nil :f_TRACK_TO_FIRE_OR_MOVE nil :f_BUILDING_CHASE nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_TRACK_TO_FIRE_OR_MOVE "trackTo:fireOrMove")
    (put this :f_BUILDING_CHASE "buildingChase")
    (JR/superInit this (RTSLayer2LogHelper/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instanceC)))))
    
(set jm_steeringUp (fn jm_steeringUp [this _pathFindingLayerInterface]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _pathFindingLayerInterface)) " steering - Up")) this (this :f_TRACK_TO_FIRE_OR_MOVE))))
    
(set jm_steeringFireOrStop (fn jm_steeringFireOrStop [this _pathFindingLayerInterface]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _pathFindingLayerInterface)) " steering - Fire/All Stop")) this (this :f_TRACK_TO_FIRE_OR_MOVE))))
    
(set jm_buildingAbove (fn jm_buildingAbove [this _pathFindingLayerInterface]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _pathFindingLayerInterface)) " Building Above")) this (this :f_BUILDING_CHASE))))
    
(set jm_buildingChaseLeft (fn jm_buildingChaseLeft [this _pathFindingLayerInterface _angle]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_appendint (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _pathFindingLayerInterface)) " steering - Going Left: ") _angle)) this (this :f_BUILDING_CHASE))))
    
(set jm_buildingChaseRight (fn jm_buildingChaseRight [this _pathFindingLayerInterface _angle]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_appendint (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _pathFindingLayerInterface)) " steering - Going Right: ") _angle)) this (this :f_BUILDING_CHASE))))
    
(set jm_buildingDown (fn jm_buildingDown [this _pathFindingLayerInterface]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _pathFindingLayerInterface)) " Building Below")) this (this :f_BUILDING_CHASE))))
    
(set jm_buildingChaseDown (fn jm_buildingChaseDown [this _pathFindingLayerInterface _angle]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_appendint (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _pathFindingLayerInterface)) " steering - Going Down: ") _angle)) this (this :f_BUILDING_CHASE))))
    
(set jm_buildingChaseUp (fn jm_buildingChaseUp [this _pathFindingLayerInterface _angle]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_appendint (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _pathFindingLayerInterface)) " steering - Going Up: ") _angle)) this (this :f_BUILDING_CHASE))))
    
(set jm_buildingLeft (fn jm_buildingLeft [this _pathFindingLayerInterface]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _pathFindingLayerInterface)) " Building Left")) this (this :f_BUILDING_CHASE))))
    
(set jm_buildingRight (fn jm_buildingRight [this _pathFindingLayerInterface]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _pathFindingLayerInterface)) " Building Right")) this (this :f_BUILDING_CHASE))))

(set jproto (table/setproto @{:jm_steeringUp jm_steeringUp :jm_steeringFireOrStop jm_steeringFireOrStop :jm_buildingAbove jm_buildingAbove :jm_buildingChaseLeft jm_buildingChaseLeft :jm_buildingChaseRight jm_buildingChaseRight :jm_buildingDown jm_buildingDown :jm_buildingChaseDown jm_buildingChaseDown :jm_buildingChaseUp jm_buildingChaseUp :jm_buildingLeft jm_buildingLeft :jm_buildingRight jm_buildingRight} RTSLayer2LogHelper/jproto))


