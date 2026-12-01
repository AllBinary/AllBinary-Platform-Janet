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
# package org.allbinary.game.layer.unit

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Canvas/jstatic_RIGHT [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Canvas" "jstatic_RIGHT" args))
(import ../../../../../org/allbinary/game/layer/SteeringVisitor :as SteeringVisitor)
(import ../../../../../org/allbinary/game/layer/CollidableRTSBehavior :as CollidableRTSBehavior)
(defn- GameKeyEventFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/event/GameKeyEventFactory" "jm_getInstance" args))
(defn- TiledLayerUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/TiledLayerUtil" "jm_getInstance" args))
(defn- LayerPartialCellPositionsUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/geographic/map/LayerPartialCellPositionsUtil" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BooleanFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/java/bool/BooleanFactory" "jm_getInstance" args))
(defn- DropCellPositionHistory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- UnitLayer/jm_getStaticType [& args] (JR/call jfile "./UnitLayer" "jm_getStaticType" args))
(defn- UnitLayer/jm_getPartialpositionlist [& args] (JR/call jfile "./UnitLayer" "jm_getPartialpositionlist" args))

# Java class CollidableUnitBehavior
(var jproto nil)
(var jnew_1 nil)
(var jm_collideNone nil)
(var jm_steer nil)
(var jm_chase nil)
(var jm_collideUnit nil)
(JR/aliasClass (curenv) "CollidableUnitBehavior/")
(var SimpleSteeringVisitor/jproto nil)
(var SimpleSteeringVisitor/jnew_0 nil)
(var SimpleSteeringVisitor/jm_visit nil)

# Java member class SimpleSteeringVisitor
(def- jenv_SimpleSteeringVisitor (make-env (curenv)))
(each jform '[
# Java class SimpleSteeringVisitor
(var jproto nil)
(var jnew_0 nil)
(var jm_visit nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "SimpleSteeringVisitor"} jproto))
    (JR/superInit this (SteeringVisitor/jnew_0))
    this))

        
(set jm_visit (fn jm_visit [this _anyType]
    (label jreturn
            (var _logUtil (LogUtil/jm_getInstance))
            (try
                (do
                (var _ownerLayer _anyType)
                (if (> (JR/className (:jm_getList this)) 0)
                    (do
                    (var _allbinaryLayer (JR/className (:jm_getList this)))
                    (var _clear (:jm_steer this _ownerLayer _allbinaryLayer))
                    (if _clear
                        (do
                        (JR/className (:jm_getList this))
                        (return jreturn ((NullUtil/jm_getInstance) :f_NULL_OBJECT))))
                    (return jreturn ((BooleanFactory/jm_getInstance) :f_TRUE))))
                (return jreturn ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
                ([_e] (do
                (var _commonStrings (CommonStrings/jm_getInstance))
                (:jm_put _logUtil (_commonStrings :f_EXCEPTION) this "visit" _e)
                (return jreturn ((NullUtil/jm_getInstance) :f_NULL_OBJECT))))))))

(set jproto (table/setproto @{:jm_visit jm_visit} SteeringVisitor/jproto))

] (eval jform jenv_SimpleSteeringVisitor))
(JR/mergeClass (curenv) jenv_SimpleSteeringVisitor "SimpleSteeringVisitor/")

    
(set jnew_1 (fn jnew_1 [_collidable]
    (var this (table/setproto @{:jclass "CollidableUnitBehavior" :f_layerPartialCellPositionsUtil nil :f_simpleSteeringVisitor nil} jproto))
    (put this :f_layerPartialCellPositionsUtil (LayerPartialCellPositionsUtil/jm_getInstance))
    (put this :f_simpleSteeringVisitor (SimpleSteeringVisitor/jnew_0))
        (JR/superInit this (CollidableRTSBehavior/jnew_1 _collidable))
    this))
    
(set jm_collideNone (fn jm_collideNone [this _ownerLayer _collidableInterfaceCompositeInterface]
        (:jm_chase this _ownerLayer _collidableInterfaceCompositeInterface)
        (var _rtsLayer _collidableInterfaceCompositeInterface)
        (if (= (:jm_getType _rtsLayer) (UnitLayer/jm_getStaticType))
            (do
            (:jm_collideUnit this _ownerLayer _rtsLayer)))))
    
(set jm_steer (fn jm_steer [this _ownerLayer _collidableInterfaceCompositeInterface]
    (label jreturn
        (var _ownerUnitLayer _ownerLayer)
        (var _unitLayer _collidableInterfaceCompositeInterface)
        (var _angleInfo2 (JR/className (:jm_getRotationAnimationInterface _unitLayer)))
        (var _angleInfo (JR/className (:jm_getRotationAnimationInterface _ownerUnitLayer)))
        (var _angle (JR/i32 (- (:jm_getAngle _angleInfo) (:jm_getAngle _angleInfo2))))
        (if (or (< _angle 90) (> _angle 270))
            (do
            (return jreturn true))
            (if (or (>= _angle 90) (<= _angle 270))
            (do
            (JR/className (:jm_getGameKeyEventList _ownerUnitLayer))
            (return jreturn false))))
        (error (JR/newException "Exception" "Error")))))
    
(set jm_chase (fn jm_chase [this _ownerLayer _collidableInterfaceCompositeInterface]
        (var _rtsLayer _collidableInterfaceCompositeInterface)
        (if (= (:jm_getType _rtsLayer) (UnitLayer/jm_getStaticType))
            (do
            (if (not (JR/className (:jm_getList (this :f_simpleSteeringVisitor))))
                (do
                (JR/className (:jm_getList (this :f_simpleSteeringVisitor)))))
            (var _ownerUnitLayer _ownerLayer)
            (var _list (JR/className (:jm_getUnitWaypointBehavior _ownerUnitLayer)))
            (if (not (:jm_contains _list (this :f_simpleSteeringVisitor)))
                (do
                (:jm_add _list (this :f_simpleSteeringVisitor))))))))
    
(set jm_collideUnit (fn jm_collideUnit [this _ownerLayer _unitLayer]
        (var _ownerUnitLayer _ownerLayer)
        (var _partialPositionList (UnitLayer/jm_getPartialpositionlist))
        (var _geographicMapCompositeInterface (_ownerUnitLayer :f_allBinaryGameLayerManagerP))
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (var _basicGeographicMap _geographicMapInterface)
        (var _dropCellPositionHistory (DropCellPositionHistory/jm_getInstance))
        (var _tiledLayerUtil (TiledLayerUtil/jm_getInstance))
        (var _tiledLayer (:jm_getAllBinaryTiledLayer _basicGeographicMap))
        (if (and (< (:jm_getXP _ownerLayer) (:jm_getXP _unitLayer)) (> (:jm_getX2 _ownerLayer) (:jm_getXP _unitLayer)))
            (do
            (var _diff (JR/i32 (+ (:jm_getWidth _ownerLayer) 1)))
            (:jm_getAllDXY (this :f_layerPartialCellPositionsUtil) _basicGeographicMap _ownerLayer (JR/i32 (- _diff)) 0 _partialPositionList)
            (if (not (:jm_anyCellPositionWithDrop _dropCellPositionHistory _partialPositionList))
                (do
                (var _x (JR/i32 (- (:jm_getXP _unitLayer) _diff)))
                (var _y (:jm_getYP _ownerLayer))
                (set _x (:jm_keepOnMapX _tiledLayerUtil _tiledLayer _x (:jm_getWidth _ownerLayer)))
                (set _y (:jm_keepOnMapY _tiledLayerUtil _tiledLayer _y (:jm_getHeight _ownerLayer)))
                (:jm_setPosition _ownerLayer _x _y (:jm_getZP _ownerLayer))))
            (:jm_getAllDXY (this :f_layerPartialCellPositionsUtil) _basicGeographicMap _unitLayer _diff 0 _partialPositionList)
            (if (not (:jm_anyCellPositionWithDrop _dropCellPositionHistory _partialPositionList))
                (do
                (var _x (JR/i32 (+ (:jm_getXP _unitLayer) _diff)))
                (var _y (:jm_getYP _unitLayer))
                (set _x (:jm_keepOnMapX _tiledLayerUtil _tiledLayer _x (:jm_getWidth _unitLayer)))
                (set _y (:jm_keepOnMapY _tiledLayerUtil _tiledLayer _y (:jm_getHeight _unitLayer)))
                (:jm_setPosition _unitLayer _x _y (:jm_getZP _unitLayer))))))
        (if (and (< (:jm_getYP _ownerLayer) (:jm_getYP _unitLayer)) (> (:jm_getY2 _ownerLayer) (:jm_getYP _unitLayer)))
            (do
            (var _diff (JR/i32 (+ (:jm_getHeight _ownerLayer) 1)))
            (:jm_getAllDXY (this :f_layerPartialCellPositionsUtil) _basicGeographicMap _ownerLayer 0 (JR/i32 (- _diff)) _partialPositionList)
            (if (not (:jm_anyCellPositionWithDrop _dropCellPositionHistory _partialPositionList))
                (do
                (var _x (:jm_getXP _ownerLayer))
                (var _y (JR/i32 (- (:jm_getYP _unitLayer) _diff)))
                (set _x (:jm_keepOnMapX _tiledLayerUtil _tiledLayer _x (:jm_getWidth _ownerLayer)))
                (set _y (:jm_keepOnMapY _tiledLayerUtil _tiledLayer _y (:jm_getHeight _ownerLayer)))
                (:jm_setPosition _ownerLayer _x _y (:jm_getZP _ownerLayer))))
            (:jm_getAllDXY (this :f_layerPartialCellPositionsUtil) _basicGeographicMap _unitLayer 0 _diff _partialPositionList)
            (if (not (:jm_anyCellPositionWithDrop _dropCellPositionHistory _partialPositionList))
                (do
                (var _x (:jm_getXP _unitLayer))
                (var _y (JR/i32 (+ (:jm_getYP _unitLayer) _diff)))
                (set _x (:jm_keepOnMapX _tiledLayerUtil _tiledLayer _x (:jm_getWidth _unitLayer)))
                (set _y (:jm_keepOnMapY _tiledLayerUtil _tiledLayer _y (:jm_getHeight _unitLayer)))
                (:jm_setPosition _unitLayer _x _y (:jm_getZP _unitLayer))))))))

(set jproto (table/setproto @{:jm_collideNone jm_collideNone :jm_steer jm_steer :jm_chase jm_chase :jm_collideUnit jm_collideUnit} CollidableRTSBehavior/jproto))


