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
# package org.allbinary.game.input

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AssignWaypointsUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/input/form/AssignWaypointsUtil" "jm_getInstance" args))
(defn- BuildingLayer/jm_getStaticType [& args] (JR/call jfile "../../../../org/allbinary/game/layer/building/BuildingLayer" "jm_getStaticType" args))
(defn- CollidableDestroyableDamageableLayer/jm_getNullInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" "jm_getNullInstance" args))
(defn- UnitLayer/jm_getStaticType [& args] (JR/call jfile "../../../../org/allbinary/game/layer/unit/UnitLayer" "jm_getStaticType" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(import ../../../../org/allbinary/logic/util/visitor/Visitor :as Visitor)

# Java class SelectAdvancedRTSLayerVisitor
(var jproto nil)
(var jnew_1 nil)
(var jm_visit nil)

    
(set jnew_1 (fn jnew_1 [_selectedRTSLayersPlayerGameInput]
    (var this (table/setproto @{:jclass "SelectAdvancedRTSLayerVisitor" :f_selectedRTSLayersPlayerGameInput nil} jproto))
    
    (JR/superInit this (Visitor/jnew_0))
        (set (this :f_selectedRTSLayersPlayerGameInput) _selectedRTSLayersPlayerGameInput)
    this))
    
(set jm_visit (fn jm_visit [this _anyType]
    (label jreturn
        (var _selectedLayer _anyType)
        (if (and (not= _selectedLayer (CollidableDestroyableDamageableLayer/jm_getNullInstance)) (= (:jm_getType _selectedLayer) (BuildingLayer/jm_getStaticType)))
            (do
            (var _rtsGameLayer _selectedLayer)
            (var _assignWaypointsUtil (AssignWaypointsUtil/jm_getInstance))
            (var _list (:jm_getSelectedBasicArrayList (this :f_selectedRTSLayersPlayerGameInput)))
            (var _currentRTSLayer nil)
            (var _unitLayer nil)
            (do
                (var _index (JR/i32 (- (:jm_size _list) 1)))
                (while (>= _index 0)
                    (do
                (set _currentRTSLayer (:jm_get _list _index))
                (if (= (:jm_getType _currentRTSLayer) (UnitLayer/jm_getStaticType))
                    (do
                    (set _unitLayer _currentRTSLayer)
                    (:jm_setParentLayer _unitLayer _rtsGameLayer)
                    (:jm_set _assignWaypointsUtil _unitLayer _rtsGameLayer))))
                    (do (set _index (JR/i32 (- _index 1))))))))
        (return jreturn ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))))

(set jproto (table/setproto @{:jm_visit jm_visit} Visitor/jproto))


