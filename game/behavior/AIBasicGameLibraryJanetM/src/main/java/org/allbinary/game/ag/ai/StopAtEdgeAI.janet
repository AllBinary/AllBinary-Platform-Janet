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
# package org.allbinary.game.ag.ai

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/game/ai/BasicAI :as BasicAI)
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))

# Java class StopAtEdgeAI
(var jproto nil)
(var jnew_2 nil)
(var jm_processAI nil)

    
(set jnew_2 (fn jnew_2 [_ownerLayerInterface _gameInput]
    (var this (JR/constructorTable @{:jclass "StopAtEdgeAI" :jname "org.allbinary.game.ag.ai.StopAtEdgeAI"} jproto))
        (JR/initReceiver this BasicAI/jproto BasicAI/jnew_2 _ownerLayerInterface _gameInput)
    this))
    
(set jm_processAI (fn jm_processAI [this _allBinaryLayerManager]
        (var _ownerLayerInterface (JR/invoke this :jm_getOwnerLayerInterface))
        (var _velocityInterfaceCompositeInterface _ownerLayerInterface)
        (var _velocityProperties (JR/invoke _velocityInterfaceCompositeInterface :jm_getVelocityProperties))
        (var _x (JR/invoke _ownerLayerInterface :jm_getXP))
        (var _y (JR/invoke _ownerLayerInterface :jm_getYP))
        (var _x2 (JR/invoke _ownerLayerInterface :jm_getX2))
        (var _y2 (JR/invoke _ownerLayerInterface :jm_getY2))
        (var _width (JR/invoke _ownerLayerInterface :jm_getWidth))
        (var _height (JR/invoke _ownerLayerInterface :jm_getHeight))
        (var _displayInfo (DisplayInfoSingleton/jm_getInstance))
        (if (> (JR/i32 (+ _x2 (JR/invoke (JR/invoke _velocityProperties :jm_getVelocityXBasicDecimalP) :jm_getScaled))) (JR/invoke _displayInfo :jm_getLastWidth))
            (do
            (JR/invoke _ownerLayerInterface :jm_setPosition (JR/i32 (- (JR/invoke _displayInfo :jm_getLastWidth) _width)) _y (JR/invoke _ownerLayerInterface :jm_getZP))
            (JR/invoke (JR/invoke _velocityProperties :jm_getVelocityYBasicDecimalP) :jm_setint 0)))
        (if (> (JR/i32 (+ _y2 (JR/invoke (JR/invoke _velocityProperties :jm_getVelocityYBasicDecimalP) :jm_getScaled))) (JR/invoke _displayInfo :jm_getLastHeight))
            (do
            (JR/invoke _ownerLayerInterface :jm_setPosition _x (JR/i32 (- (JR/invoke _displayInfo :jm_getLastHeight) _height)) (JR/invoke _ownerLayerInterface :jm_getZP))
            (JR/invoke (JR/invoke _velocityProperties :jm_getVelocityXBasicDecimalP) :jm_setint 0)))
        (if (< (JR/i32 (+ _x (JR/invoke (JR/invoke _velocityProperties :jm_getVelocityXBasicDecimalP) :jm_getScaled))) 0)
            (do
            (JR/invoke _ownerLayerInterface :jm_setPosition 0 _y (JR/invoke _ownerLayerInterface :jm_getZP))
            (JR/invoke (JR/invoke _velocityProperties :jm_getVelocityYBasicDecimalP) :jm_setint 0)))
        (if (< (JR/i32 (+ _y (JR/invoke (JR/invoke _velocityProperties :jm_getVelocityYBasicDecimalP) :jm_getScaled))) 0)
            (do
            (JR/invoke _ownerLayerInterface :jm_setPosition _x 0 (JR/invoke _ownerLayerInterface :jm_getZP))
            (JR/invoke (JR/invoke _velocityProperties :jm_getVelocityXBasicDecimalP) :jm_setint 0)))))

(set jproto (table/setproto @{:java-type "StopAtEdgeAI" :java-interfaces [] :jm_processAI jm_processAI :types_jm_processAI_1 ["Any" "AllBinaryLayerManager" ]  :jm_processAI_1 jm_processAI} BasicAI/jproto))


