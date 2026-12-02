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
(defn- Canvas/jstatic_UP [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Canvas" "jstatic_UP" args))
(defn- Canvas/jstatic_KEY_POUND [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Canvas" "jstatic_KEY_POUND" args))
(defn- Canvas/jstatic_KEY_NUM0 [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Canvas" "jstatic_KEY_NUM0" args))
(defn- ArtificialIntelligence/jstatic_AI_ID [& args] (JR/call jfile "../../../../../org/allbinary/ai/ArtificialIntelligence" "jstatic_AI_ID" args))
(import ../../../../../org/allbinary/game/ai/BasicAI :as BasicAI)
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- CircularIndexUtil/jm_createInstanceAt [& args] (JR/call jfile "../../../../../org/allbinary/util/CircularIndexUtil" "jm_createInstanceAt" args))
(import ../../../../../java/lang/Integer :as Integer)

# Java class HorizontaRotationManeuverAI
(var jproto nil)
(var jnew_2 nil)
(var jm_transition nil)
(var jm_processAI nil)
(var jm_reverse nil)
(var jm_accelerate nil)
(var jm_drop nil)
(var jm_getId nil)

    
(set jnew_2 (fn jnew_2 [_ownerLayerInterface _gameInput]
    (var this (JR/constructorTable @{:jclass "HorizontaRotationManeuverAI" :jname "org.allbinary.game.ag.ai.HorizontaRotationManeuverAI" :f_circularIndexUtil nil :f_currentSpeedDivisor 0 :f_rotationAnimationInterface nil :f_baseVelocityInterface nil :f_velocityInterface nil} jproto))
        (JR/initReceiver this BasicAI/jproto BasicAI/jnew_2 _ownerLayerInterface _gameInput)
    (put this :f_circularIndexUtil (CircularIndexUtil/jm_createInstanceAt 10 (Integer/jstatic_MAX_VALUE)))
    (put this :f_currentSpeedDivisor 5)
    
    
    
        (var _rotationAnimationInterfaceCompositeInterface (JR/invoke this :jm_getOwnerLayerInterface))
        (set (this :f_rotationAnimationInterface) (JR/invoke _rotationAnimationInterfaceCompositeInterface :jm_getRotationAnimationInterface))
        (var _velocityInterfaceCompositeInterface (JR/invoke this :jm_getOwnerLayerInterface))
        (set (this :f_baseVelocityInterface) (JR/invoke _velocityInterfaceCompositeInterface :jm_getVelocityProperties))
        (set (this :f_velocityInterface) (this :f_baseVelocityInterface))
        (var _rotationAnimationInterface (this :f_rotationAnimationInterface))
        (var _angleIncrementInfo (JR/invoke (JR/invoke _rotationAnimationInterface :jm_getAngleInfoP) :jm_getAngleIncrementInfo))
        (JR/invoke _rotationAnimationInterfaceCompositeInterface :jm_setFrame (JR/invoke (_angleIncrementInfo :f_RIGHT_FRAME) :jm_intValue))
    this))
    
(set jm_transition (fn jm_transition [this]
        (var _rotationAnimationInterface (this :f_rotationAnimationInterface))
        (var _angleIncrementInfo (JR/invoke (JR/invoke _rotationAnimationInterface :jm_getAngleInfoP) :jm_getAngleIncrementInfo))
        (var _rotationAnimationInterfaceCompositeInterface (JR/invoke this :jm_getOwnerLayerInterface))
        (JR/invoke _rotationAnimationInterfaceCompositeInterface :jm_setFrame (JR/invoke (_angleIncrementInfo :f_RIGHT_FRAME) :jm_intValue))
        (var _allbinaryLayer (JR/invoke this :jm_getOwnerLayerInterface))
        (JR/invoke _allbinaryLayer :jm_setPosition (JR/invoke _allbinaryLayer :jm_getXP) 1 (JR/invoke _allbinaryLayer :jm_getZP))))
    
(set jm_processAI (fn jm_processAI [this _allBinaryLayerManager]
        (var _rotationAnimationInterface (this :f_rotationAnimationInterface))
        (var _angleIncrementInfo (JR/invoke (JR/invoke _rotationAnimationInterface :jm_getAngleInfoP) :jm_getAngleIncrementInfo))
        (var _frame (JR/invoke (this :f_rotationAnimationInterface) :jm_getFrame))
        (var _ownerLayerInterface (JR/invoke this :jm_getOwnerLayerInterface))
        (if (and (<= (JR/i32 (- (JR/invoke _ownerLayerInterface :jm_getXP) (JR/invoke _ownerLayerInterface :jm_getWidth))) 0) (= _frame (JR/invoke (_angleIncrementInfo :f_LEFT_FRAME) :jm_intValue)))
            (do
            (JR/invoke this :jm_reverse)
            (JR/invoke this :jm_drop)))
        (var _displayInfo (DisplayInfoSingleton/jm_getInstance))
        (if (and (> (JR/i32 (+ (JR/invoke _ownerLayerInterface :jm_getX2) (JR/invoke _ownerLayerInterface :jm_getWidth))) (JR/invoke _displayInfo :jm_getLastWidth)) (= _frame (JR/invoke (_angleIncrementInfo :f_RIGHT_FRAME) :jm_intValue)))
            (do
            (JR/invoke this :jm_reverse)
            (JR/invoke this :jm_accelerate)
            (JR/invoke this :jm_drop)))
        (var _index (JR/invoke (this :f_circularIndexUtil) :jm_getIndex))
        (if (and (= (% _index (this :f_currentSpeedDivisor)) 0) (= (% _index 2) 0))
            (do
            (JR/invokeFrom BasicAI/jproto this :jm_processKeyAI (Canvas/jstatic_UP))
            (JR/invoke (this :f_velocityInterface) :jm_limitMaxXYVelocity (JR/idiv (JR/invoke (this :f_velocityInterface) :jm_getMaxForwardVelocity) (this :f_currentSpeedDivisor)))))
        (JR/invoke (this :f_circularIndexUtil) :jm_next)
        (if (= _frame (JR/invoke (_angleIncrementInfo :f_LEFT_FRAME) :jm_intValue))
            (do
            (JR/invokeFrom BasicAI/jproto this :jm_processKeyAI (Canvas/jstatic_KEY_NUM0)))
            (if (= _frame (JR/invoke (_angleIncrementInfo :f_RIGHT_FRAME) :jm_intValue))
            (do
            (JR/invokeFrom BasicAI/jproto this :jm_processKeyAI (Canvas/jstatic_KEY_POUND)))))))
    
(set jm_reverse (fn jm_reverse [this]
        (var _rotationAnimationInterface (this :f_rotationAnimationInterface))
        (var _angleIncrementInfo (JR/invoke (JR/invoke _rotationAnimationInterface :jm_getAngleInfoP) :jm_getAngleIncrementInfo))
        (var _frame (JR/invoke (this :f_rotationAnimationInterface) :jm_getFrame))
        (if (= _frame (JR/invoke (_angleIncrementInfo :f_LEFT_FRAME) :jm_intValue))
            (do
            (var _rotationAnimationInterfaceCompositeInterface (JR/invoke this :jm_getOwnerLayerInterface))
            (JR/invoke _rotationAnimationInterfaceCompositeInterface :jm_setFrame (JR/invoke (_angleIncrementInfo :f_RIGHT_FRAME) :jm_intValue))
            (JR/invoke (this :f_baseVelocityInterface) :jm_zero))
            (if (= _frame (JR/invoke (_angleIncrementInfo :f_RIGHT_FRAME) :jm_intValue))
            (do
            (var _rotationAnimationInterfaceCompositeInterface (JR/invoke this :jm_getOwnerLayerInterface))
            (JR/invoke _rotationAnimationInterfaceCompositeInterface :jm_setFrame (JR/invoke (_angleIncrementInfo :f_LEFT_FRAME) :jm_intValue))
            (JR/invoke (this :f_baseVelocityInterface) :jm_zero))))))
    
(set jm_accelerate (fn jm_accelerate [this]
        (if (> (this :f_currentSpeedDivisor) 1)
            (do
            (set (this :f_currentSpeedDivisor) (JR/i32 (- (this :f_currentSpeedDivisor) 1)))))))
    
(set jm_drop (fn jm_drop [this]
        (var _displayInfo (DisplayInfoSingleton/jm_getInstance))
        (var _ownerLayerInterface (JR/invoke this :jm_getOwnerLayerInterface))
        (var _y (JR/invoke _ownerLayerInterface :jm_getYP))
        (if (> (JR/i32 (+ (JR/invoke _ownerLayerInterface :jm_getY2) (JR/invoke _ownerLayerInterface :jm_getHeight))) (JR/invoke _displayInfo :jm_getLastHeight))
            (do
            (set _y 0))
            (do
            (set _y (JR/i32 (+ _y (JR/i32 (+ (JR/invoke _ownerLayerInterface :jm_getHeight) 1)))))))
        (JR/invoke _ownerLayerInterface :jm_setPosition (JR/invoke _ownerLayerInterface :jm_getXP) _y (JR/invoke _ownerLayerInterface :jm_getZP))))
    
(set jm_getId (fn jm_getId [this]
        (ArtificialIntelligence/jstatic_AI_ID)))

(set jproto (table/setproto @{:java-type "HorizontaRotationManeuverAI" :java-interfaces ["ArtificialIntelligenceTransitionInterface" ] :jm_transition jm_transition :jm_transition_0 jm_transition :jm_processAI jm_processAI :types_jm_processAI_1 ["Any" "AllBinaryLayerManager" ]  :jm_processAI_1 jm_processAI :jm_reverse jm_reverse :jm_reverse_0 jm_reverse :jm_accelerate jm_accelerate :jm_accelerate_0 jm_accelerate :jm_drop jm_drop :jm_drop_0 jm_drop :jm_getId jm_getId :jm_getId_0 jm_getId} BasicAI/jproto))


