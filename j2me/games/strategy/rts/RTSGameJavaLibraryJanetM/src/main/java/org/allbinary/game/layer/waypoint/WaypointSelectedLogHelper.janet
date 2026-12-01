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
# package org.allbinary.game.layer.waypoint

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ./WaypointLogHelper :as WaypointLogHelper)

# Java class WaypointSelectedLogHelper
(var jproto nil)
(var jcell_instanceC :jnone)
(var jstatic_instanceC nil)
(var jsetstatic_instanceC nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_onWaypointEvent nil)
(var jm_addWaypointFromBuilding nil)
(var jm_addWaypointFromBuildingList nil)
(var jm_insertWaypoint nil)
(var jm_insertWaypointList nil)
(var jm_setRandomGeographicMapCellHistoryList nil)
(var jm_moveAwayFromBuilding nil)
(var jm_needToMove nil)
(var jm_setRandomGeographicMapCellHistory nil)
(var jm_setCurrentPathGeographicMapCellPosition nil)
(var jm_setNextUnvisitedPathGeographicMapCellPosition nil)

(set jstatic_instanceC (fn jstatic_instanceC []
  (when (= jcell_instanceC :jnone) (set jcell_instanceC (jnew_0)))
  jcell_instanceC))
(set jsetstatic_instanceC (fn jsetstatic_instanceC [value] (set jcell_instanceC value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "WaypointSelectedLogHelper" :f_logUtil nil :f_commonSeps nil :f_stringUtil nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonSeps (CommonSeps/jm_getInstance))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (JR/superInit this (WaypointLogHelper/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instanceC)))))
    
(set jm_onWaypointEvent (fn jm_onWaypointEvent [this _associatedAdvancedRTSGameLayer _advancedRTSGameLayer]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer " onWaypointEvent: ")
        (:jm_append _stringBuffer (:jm_getName _advancedRTSGameLayer))
        (if (not (nil? (:jm_getParentLayer _advancedRTSGameLayer)))
            (do
            (:jm_append _stringBuffer " With Parent: ")
            (:jm_append _stringBuffer (JR/className (:jm_getParentLayer _advancedRTSGameLayer)))))
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "onWaypointEvent")))
    
(set jm_addWaypointFromBuilding (fn jm_addWaypointFromBuilding [this _associatedAdvancedRTSGameLayer _advancedRTSGameLayer]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer " Adding Waypoint: ")
        (:jm_append _stringBuffer (:jm_getName _advancedRTSGameLayer))
        (if (not (nil? (:jm_getParentLayer _advancedRTSGameLayer)))
            (do
            (:jm_append _stringBuffer " With Parent: ")
            (:jm_append _stringBuffer (JR/className (:jm_getParentLayer _advancedRTSGameLayer)))))
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: onWaypointEvent")))
    
(set jm_addWaypointFromBuildingList (fn jm_addWaypointFromBuildingList [this _associatedAdvancedRTSGameLayer _advancedRTSGameLayer _list]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer " Waypoints: ")
        (:jm_append _stringBuffer (:jm_toString_1 (this :f_stringUtil) _list))
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: onWaypointEvent")))
    
(set jm_insertWaypoint (fn jm_insertWaypoint [this _associatedAdvancedRTSGameLayer _index _rtsLayer _waypointName]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
        (:jm_append _stringBuffer _waypointName)
        (:jm_append _stringBuffer " Insert: ")
        (:jm_append _stringBuffer (:jm_getName _rtsLayer))
        (:jm_append _stringBuffer " for Waypoint: ")
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: insertWaypoint")))
    
(set jm_insertWaypointList (fn jm_insertWaypointList [this _associatedAdvancedRTSGameLayer _index _rtsLayer _waypointName _list]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
        (:jm_append _stringBuffer _waypointName)
        (:jm_append _stringBuffer " Insert: ")
        (:jm_append _stringBuffer (:jm_getName _rtsLayer))
        (:jm_append _stringBuffer " Waypoints: ")
        (:jm_append _stringBuffer (:jm_toString_1 (this :f_stringUtil) _list))
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: insertWaypoint")))
    
(set jm_setRandomGeographicMapCellHistoryList (fn jm_setRandomGeographicMapCellHistoryList [this _associatedAdvancedRTSGameLayer _pathsList]
        (var _size (:jm_size _pathsList))
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
        (:jm_append _stringBuffer ((CommonLabels/jm_getInstance) :f_START))
        (:jm_appendint _stringBuffer _size)
        (:jm_append _stringBuffer " -> ")
        (:jm_append _stringBuffer (:jm_toString_1 (this :f_stringUtil) _pathsList))
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: setRandomGeographicMapCellHistory")))
    
(set jm_moveAwayFromBuilding (fn jm_moveAwayFromBuilding [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " Trying to move away from building")) this "selected: moveAwayFromBuilding")))
    
(set jm_needToMove (fn jm_needToMove [this _associatedAdvancedRTSGameLayer _unitWaypointBehavior]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) (:jm_getMovementLogicAsString _unitWaypointBehavior))) this "needToMove")))
    
(set jm_setRandomGeographicMapCellHistory (fn jm_setRandomGeographicMapCellHistory [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " pathsList is null")) this "setRandomGeographicMapCellHistory")))
    
(set jm_setCurrentPathGeographicMapCellPosition (fn jm_setCurrentPathGeographicMapCellPosition [this _associatedAdvancedRTSGameLayer _existingCurrentPathGeographicMapCellPosition _currentPathGeographicMapCellPosition]
        (if (nil? _existingCurrentPathGeographicMapCellPosition)
            (do
            (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " currentPathGeographicMapCellPosition: ") (:jm_toString_1 (this :f_stringUtil) _currentPathGeographicMapCellPosition))) this "setCurrentPathGeographicMapCellPosition")))))
    
(set jm_setNextUnvisitedPathGeographicMapCellPosition (fn jm_setNextUnvisitedPathGeographicMapCellPosition [this _associatedAdvancedRTSGameLayer _existingNextUnvisitedPathGeographicMapCellPosition _nextUnvisitedPathGeographicMapCellPosition]
        (if (not= _existingNextUnvisitedPathGeographicMapCellPosition _nextUnvisitedPathGeographicMapCellPosition)
            (do
            (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " nextUnvisitedPathGeographicMapCellPosition: ") (:jm_toString_1 (this :f_stringUtil) _nextUnvisitedPathGeographicMapCellPosition))) this "setNextUnvisitedPathGeographicMapCellPosition")))))

(set jproto (table/setproto @{:jm_onWaypointEvent jm_onWaypointEvent :jm_addWaypointFromBuilding jm_addWaypointFromBuilding :jm_addWaypointFromBuildingList jm_addWaypointFromBuildingList :jm_insertWaypoint jm_insertWaypoint :jm_insertWaypointList jm_insertWaypointList :jm_setRandomGeographicMapCellHistoryList jm_setRandomGeographicMapCellHistoryList :jm_moveAwayFromBuilding jm_moveAwayFromBuilding :jm_needToMove jm_needToMove :jm_setRandomGeographicMapCellHistory jm_setRandomGeographicMapCellHistory :jm_setCurrentPathGeographicMapCellPosition jm_setCurrentPathGeographicMapCellPosition :jm_setNextUnvisitedPathGeographicMapCellPosition jm_setNextUnvisitedPathGeographicMapCellPosition} WaypointLogHelper/jproto))


