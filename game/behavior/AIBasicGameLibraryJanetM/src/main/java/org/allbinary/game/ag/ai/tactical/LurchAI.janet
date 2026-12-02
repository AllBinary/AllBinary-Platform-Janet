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
# package org.allbinary.game.ag.ai.tactical

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Canvas/jstatic_KEY_POUND [& args] (JR/call jfile "../../../../../../javax/microedition/lcdui/Canvas" "jstatic_KEY_POUND" args))
(defn- Canvas/jstatic_KEY_NUM0 [& args] (JR/call jfile "../../../../../../javax/microedition/lcdui/Canvas" "jstatic_KEY_NUM0" args))
(import ../../../../../../org/allbinary/game/ai/BasicAI :as BasicAI)
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))

# Java class LurchAI
(var jproto nil)
(var jnew_2 nil)
(var jm_processAI nil)
(var jm_reverse nil)
(var jm_accelerate nil)
(var jm_drop nil)

    
(set jnew_2 (fn jnew_2 [_ownerLayerInterface _gameInput]
    (var this (JR/constructorTable @{:jclass "LurchAI" :jname "org.allbinary.game.ag.ai.tactical.LurchAI" :f_currentRelativeAngle 0 :f_currentSpeed 0} jproto))
        (JR/initReceiver this BasicAI/jproto BasicAI/jnew_2 _ownerLayerInterface _gameInput)
    (put this :f_currentRelativeAngle 0)
    
    this))
    
(set jm_processAI (fn jm_processAI [this _allBinaryLayerManager]
        (if (= (this :f_currentSpeed) (JR/i32 (- 1)))
            (do
            (set (this :f_currentSpeed) 5))
            (do
            (set (this :f_currentSpeed) (JR/i32 (- 1)))))
        (var _ownerLayerInterface (JR/invoke this :jm_getOwnerLayerInterface))
        (var _x (JR/invoke _ownerLayerInterface :jm_getXP))
        (if (<= (JR/i32 (- (JR/invoke _ownerLayerInterface :jm_getXP) (this :f_currentSpeed))) 0)
            (do
            (JR/invoke this :jm_reverse)
            (JR/invoke this :jm_drop)))
        (if (> (JR/i32 (+ (JR/invoke _ownerLayerInterface :jm_getX2) (this :f_currentSpeed))) (JR/invoke (DisplayInfoSingleton/jm_getInstance) :jm_getLastWidth))
            (do
            (JR/invoke this :jm_reverse)
            (JR/invoke this :jm_accelerate)
            (JR/invoke this :jm_drop)))
        (if (= (this :f_currentRelativeAngle) 0)
            (do
            (set _x (JR/i32 (+ _x (this :f_currentSpeed)))))
            (if (= (this :f_currentRelativeAngle) 180)
            (do
            (set _x (JR/i32 (- _x (this :f_currentSpeed)))))))
        (JR/invoke _ownerLayerInterface :jm_setPosition _x (JR/invoke _ownerLayerInterface :jm_getYP) (JR/invoke _ownerLayerInterface :jm_getZP))
        (if (= (this :f_currentRelativeAngle) 0)
            (do
            (JR/invokeFrom BasicAI/jproto this :jm_processKeyAI (Canvas/jstatic_KEY_NUM0)))
            (if (= (this :f_currentRelativeAngle) 180)
            (do
            (JR/invokeFrom BasicAI/jproto this :jm_processKeyAI (Canvas/jstatic_KEY_POUND)))))))
    
(set jm_reverse (fn jm_reverse [this]
        (if (= (this :f_currentRelativeAngle) 180)
            (do
            (set (this :f_currentRelativeAngle) 0))
            (if (= (this :f_currentRelativeAngle) 0)
            (do
            (set (this :f_currentRelativeAngle) 180))))))
    
(set jm_accelerate (fn jm_accelerate [this]
        (if (< (this :f_currentSpeed) 20)
            (do
            (set (this :f_currentSpeed) (JR/i32 (+ (this :f_currentSpeed) 1)))))))
    
(set jm_drop (fn jm_drop [this]
        (var _ownerLayerInterface (JR/invoke this :jm_getOwnerLayerInterface))
        (var _y (JR/invoke _ownerLayerInterface :jm_getYP))
        (if (> (JR/i32 (+ (JR/invoke _ownerLayerInterface :jm_getY2) (JR/invoke _ownerLayerInterface :jm_getHeight))) (JR/invoke (DisplayInfoSingleton/jm_getInstance) :jm_getLastHeight))
            (do
            (set _y 0))
            (do
            (set _y (JR/i32 (+ _y (JR/i32 (+ (JR/invoke _ownerLayerInterface :jm_getHeight) 1)))))))
        (JR/invoke _ownerLayerInterface :jm_setPosition (JR/invoke _ownerLayerInterface :jm_getXP) _y (JR/invoke _ownerLayerInterface :jm_getZP))))

(set jproto (table/setproto @{:java-type "LurchAI" :java-interfaces [] :jm_processAI jm_processAI :types_jm_processAI_1 ["Any" "AllBinaryLayerManager" ]  :jm_processAI_1 jm_processAI :jm_reverse jm_reverse :jm_reverse_0 jm_reverse :jm_accelerate jm_accelerate :jm_accelerate_0 jm_accelerate :jm_drop jm_drop :jm_drop_0 jm_drop} BasicAI/jproto))


