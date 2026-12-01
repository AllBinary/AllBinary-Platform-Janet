# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
(defn- WorkSound/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/WorkSound" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(import ../../../../../java/lang/Integer :as Integer)
(import ./Waypoint :as Waypoint)

# Java class WorkWaypoint
(var jproto nil)
(var jcell_ID :jnone)
(var jstatic_ID nil)
(var jsetstatic_ID nil)
(var jnew_1 nil)
(var jm_visit nil)
(var jm_getType nil)

(set jstatic_ID (fn jstatic_ID []
  (when (= jcell_ID :jnone) (set jcell_ID (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) 25)))
  jcell_ID))
(set jsetstatic_ID (fn jsetstatic_ID [value] (set jcell_ID value)))

    
(set jnew_1 (fn jnew_1 [_ownerLayer]
    (var this (table/setproto @{:jclass "WorkWaypoint"} jproto))
        (JR/superInit this (Waypoint/jnew_2 _ownerLayer (WorkSound/jm_getInstance)))
    this))
    
(set jm_visit (fn jm_visit [this _unitLayer]
    (label jreturn
        (if (not= ((:jm_getGroupInterface _unitLayer) 0) ((JR/className (this :f_ownerLayer)) 0))
            (do
            (return jreturn)))
        (var _size (JR/className (:jm_getConnectedWaypointList this)))
        (if (> _size 0)
            (do
            (var _occupyList (JR/className (JR/className (this :f_ownerLayer))))
            (var _outOfResources true)
            (var _geologicalGeographicMapCellPosition nil)
            (var _geologicalResource nil)
            (do
                (var _index (:jm_size _occupyList))
                (while (>= (set _index (JR/i32 (- _index 1))) 0)
                    (do
                (set _geologicalGeographicMapCellPosition (:jm_get _occupyList _index))
                (set _geologicalResource (:jm_getGeologicalResource _geologicalGeographicMapCellPosition))
                (if (>= (:jm_getTotal _geologicalResource) 1)
                    (do
                    (set _outOfResources false)
                    (var _maxResourceLoad (:jm_getMaxResourceLoad _unitLayer))
                    (:jm_remove _geologicalResource _maxResourceLoad)
                    (:jm_setLoad _unitLayer _maxResourceLoad))))))
            (var _waypointInfoHudPaintable (JR/className (this :f_ownerLayer)))
            (if (= (this :f_ownerLayer) (:jm_getRtsLayer _waypointInfoHudPaintable))
                (do
                (:jm_updateSelectionInfo _waypointInfoHudPaintable)))
            (if (not _outOfResources)
                (do
                (var _unitWaypointBehavior (:jm_getWaypointBehavior _unitLayer))
                (var _rtsLayer nil)
                (do
                    (var jbreak false)
                    (while (and (not jbreak) (> (JR/className (:jm_getConnectedWaypointList this)) 0))
                        (label jcontinue
                    (set _rtsLayer (JR/className (:jm_getConnectedWaypointList this)))
                    (if (:jm_isDestroyed _rtsLayer)
                        (do
                        (JR/className (:jm_getConnectedWaypointList this)))
                        (do
                        (:jm_insertWaypoint _unitWaypointBehavior 0 _rtsLayer)
                        (do (set jbreak true) (return jcontinue))))))))))))))
    
(set jm_getType (fn jm_getType [this]
    (label jreturn
        (return jreturn 2))))

(set jproto (table/setproto @{:jm_visit jm_visit :jm_getType jm_getType} Waypoint/jproto))


