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
# package org.allbinary.game.media.graphics.geography.map.racetrack

(import ../../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(import ../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/BasePathFindingInfoFactory :as BasePathFindingInfoFactory)
(defn- RaceTrackRoadsGeographicMapCellHistoryFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory" "jm_getInstance" args))
(defn- PathFindingInfo/jnew_3 [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo" "jnew_3" args))
(defn- PathFindingNodeCostInfoFactoryBase/jnew_0 [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactoryBase" "jnew_0" args))
(defn- BasicArrayListS/jnew_1 [& args] (JR/call jfile "../../../../../../../../org/allbinary/util/BasicArrayListS" "jnew_1" args))

# Java class PathFindingInfoFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getInstancePathFindingInfo nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PathFindingInfoFactory"} jproto))
    (JR/superInit this (BasePathFindingInfoFactory/jnew_0))
    this))
    
(set jm_getInstancePathFindingInfo (fn jm_getInstancePathFindingInfo [this _geographicMapInterface _graphArray]
    (label jreturn
        (var _commonStrings (CommonStrings/jm_getInstance))
        (PreLogUtil/jm_put (_commonStrings :f_START) this (_commonStrings :f_GET_INSTANCE))
        (var _pathFindingInfo (PathFindingInfo/jnew_3 (PathFindingNodeCostInfoFactoryBase/jnew_0) (BasicArrayListS/jnew_1 1) (BasicArrayListS/jnew_1 1)))
        (:jm_init (RaceTrackRoadsGeographicMapCellHistoryFactory/jm_getInstance))
        (:jm_init this _geographicMapInterface _pathFindingInfo _graphArray)
        (return jreturn _pathFindingInfo))))

(set jproto (table/setproto @{:jm_getInstancePathFindingInfo jm_getInstancePathFindingInfo} BasePathFindingInfoFactory/jproto))


