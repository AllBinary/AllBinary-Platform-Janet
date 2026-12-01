# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- WorkWaypoint/jstatic_ID [& args] (JR/call jfile "../../../../org/allbinary/game/layer/waypoint/WorkWaypoint" "jstatic_ID" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- RTSLayerUtil/jm_getInstance [& args] (JR/call jfile "./RTSLayerUtil" "jm_getInstance" args))

# Java class AdvancedRTSLayerUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_createFakeRTSLayerHashtable nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "AdvancedRTSLayerUtil"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_createFakeRTSLayerHashtable (fn jm_createFakeRTSLayerHashtable [this _baseRaceTrackGeographicMap]
    (label jreturn
        (var _hashtable (:jm_createFakeRTSLayerHashtable (RTSLayerUtil/jm_getInstance) _baseRaceTrackGeographicMap))
        (:jm_put _hashtable (WorkWaypoint/jstatic_ID) (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) 50))
        (return jreturn _hashtable))))

(set jproto @{:jm_createFakeRTSLayerHashtable jm_createFakeRTSLayerHashtable})


