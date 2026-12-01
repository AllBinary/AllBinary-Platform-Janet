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
# package org.allbinary.media.graphics.geography.map.racetrack

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- GeographicMapCellTypeFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory" "jm_getInstance" args))
(defn- PathFindingNode/jnew_2 [& args] (JR/call jfile "../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingNode" "jnew_2" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- RaceTrackRoadsGeographicMapCellHistoryFactory/jm_getInstance [& args] (JR/call jfile "./RaceTrackRoadsGeographicMapCellHistoryFactory" "jm_getInstance" args))

# Java class BasePathFindingInfoFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_addStartPathFindingNode nil)
(var jm_addEndPathFindingNode nil)
(var jm_getInstancePathFindingInfo nil)
(JR/aliasClass (curenv) "BasePathFindingInfoFactory/")
(var RaceTrackGeographicMapCellPositionFactoryInitVisitor/jproto nil)
(var RaceTrackGeographicMapCellPositionFactoryInitVisitor/jnew_4 nil)
(var RaceTrackGeographicMapCellPositionFactoryInitVisitor/jm_visit nil)

# Java member class RaceTrackGeographicMapCellPositionFactoryInitVisitor
(def- jenv_RaceTrackGeographicMapCellPositionFactoryInitVisitor (make-env (curenv)))
(each jform '[
# Java class RaceTrackGeographicMapCellPositionFactoryInitVisitor
(var jproto nil)
(var jnew_4 nil)
(var jm_visit nil)

            
(set jnew_4 (fn jnew_4 [_pathFindingInfoFactory _geographicMapInterface _pathFindingInfo _mapArray]
    (var this (table/setproto @{:jclass "RaceTrackGeographicMapCellPositionFactoryInitVisitor" :f_startLineId 0 :f_finishLineId 0 :f_pathFindingInfoFactory nil :f_geographicMapInterface nil :f_pathFindingInfo nil :f_mapArray nil} jproto))
            
            
            
            
            
            
                (set (this :f_pathFindingInfoFactory) _pathFindingInfoFactory)
                (set (this :f_geographicMapInterface) _geographicMapInterface)
                (set (this :f_pathFindingInfo) _pathFindingInfo)
                (set (this :f_mapArray) _mapArray)
                (var _raceTrackGeographicMapCellTypeFactory (:jm_getGeographicMapCellTypeFactory _geographicMapInterface))
                (set (this :f_startLineId) (:jm_getStartType _raceTrackGeographicMapCellTypeFactory))
                (set (this :f_finishLineId) (:jm_getEndType _raceTrackGeographicMapCellTypeFactory))
    this))
            
(set jm_visit (fn jm_visit [this _tiledLayer _cellPosition]
                (var _row (:jm_getRow _cellPosition))
                (var _column (:jm_getColumn _cellPosition))
                (try
                    (do
                    (var _cellTypeId (((this :f_mapArray) _row) _column))
                    (var _geographicCellType (:jm_getCellTypeFromMapCellTypeInt (this :f_geographicMapInterface) _cellTypeId))
                    (if (= _geographicCellType (this :f_startLineId))
                        (do
                        (:jm_addStartPathFindingNode (this :f_pathFindingInfoFactory) (this :f_pathFindingInfo) _cellPosition)))
                    (if (= _geographicCellType (this :f_finishLineId))
                        (do
                        (if (= _geographicCellType (this :f_startLineId))
                            (do
                            (:jm_addEndPathFindingNode (this :f_pathFindingInfoFactory) (this :f_pathFindingInfo) (JR/className (:jm_getGeographicMapCellPositionFactoryInterface (this :f_geographicMapInterface)))))
                            (do
                            (:jm_addEndPathFindingNode (this :f_pathFindingInfoFactory) (this :f_pathFindingInfo) _cellPosition)))))
                    (var _raceTrackGeographicMapCellTypeFactory (:jm_getGeographicMapCellTypeFactory (this :f_geographicMapInterface)))
                    (var _geographicMapCellTypeFactory (GeographicMapCellTypeFactory/jm_getInstance))
                    (if (:jm_isPath _raceTrackGeographicMapCellTypeFactory (:jm_get _geographicMapCellTypeFactory _geographicCellType))
                        (do
                        (:jm_track (RaceTrackRoadsGeographicMapCellHistoryFactory/jm_getInstance) _cellPosition))
                        (do
                        nil)))
                    ([_e] (do
                    (var _commonSeps (CommonSeps/jm_getInstance))
                    (JR/className ((this :f_pathFindingInfoFactory) :f_logUtil))
                    (error _e))))))

(set jproto @{:jm_visit jm_visit})

] (eval jform jenv_RaceTrackGeographicMapCellPositionFactoryInitVisitor))
(JR/mergeClass (curenv) jenv_RaceTrackGeographicMapCellPositionFactoryInitVisitor "RaceTrackGeographicMapCellPositionFactoryInitVisitor/")

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "BasePathFindingInfoFactory" :f_logUtil nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    this))

    
(set jm_init (fn jm_init [this _geographicMapInterface _pathFindingInfo _mapArray]
        nil
        (JR/className (:jm_getGeographicMapCellPositionFactory _geographicMapInterface))))
    
(set jm_addStartPathFindingNode (fn jm_addStartPathFindingNode [this _pathFindingInfo _startGeographicMapCellPosition]
        (:jm_addStartPathFindingNode _pathFindingInfo (PathFindingNode/jnew_2 ((NullUtil/jm_getInstance) :f_NULL_OBJECT) _startGeographicMapCellPosition))))
    
(set jm_addEndPathFindingNode (fn jm_addEndPathFindingNode [this _pathFindingInfo _endGeographicMapCellPosition]
        (:jm_addEndPathFindingNode _pathFindingInfo (PathFindingNode/jnew_2 ((NullUtil/jm_getInstance) :f_NULL_OBJECT) _endGeographicMapCellPosition))))
    
(set jm_getInstancePathFindingInfo (fn jm_getInstancePathFindingInfo [this _geographicMapInterface _graphArray]
        (error (JR/newException "RuntimeException"))))

(set jproto @{:jm_init jm_init :jm_addStartPathFindingNode jm_addStartPathFindingNode :jm_addEndPathFindingNode jm_addEndPathFindingNode :jm_getInstancePathFindingInfo jm_getInstancePathFindingInfo})


