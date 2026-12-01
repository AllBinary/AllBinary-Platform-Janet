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
# package org.allbinary.game.behavior.topview

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/game/layer/behavior/GameLayerBehavior :as GameLayerBehavior)

# Java class TopViewGameLayerBehavior
(var jproto nil)
(var jnew_1 nil)
(var jm_gravity nil)
(var jm_land nil)
(var jm_landReset nil)
(var jm_up nil)
(var jm_inputFrames nil)

    
(set jnew_1 (fn jnew_1 [_maxGravityActionIndex]
    (var this (table/setproto @{:jclass "TopViewGameLayerBehavior" :f_maxGravityActionIndex 0 :f_isJumpAction false :f_isJumpOver false :f_isFallingWithoutJumpAttempt false :f_gravityActionIndex 0} jproto))
    
    (put this :f_isJumpAction true)
    (put this :f_isJumpOver false)
    (put this :f_isFallingWithoutJumpAttempt false)
    (put this :f_gravityActionIndex 0)
    (JR/superInit this (GameLayerBehavior/jnew_0))
        (set (this :f_maxGravityActionIndex) _maxGravityActionIndex)
    this))
    
(set jm_gravity (fn jm_gravity [this]
        (if (= (this :f_gravityActionIndex) 0)
            (do
            (set (this :f_gravityActionIndex) (JR/i32 (+ (this :f_gravityActionIndex) 1)))
            (set (this :f_isFallingWithoutJumpAttempt) true)))))
    
(set jm_land (fn jm_land [this _velocityProperties]
        (JR/className (:jm_getVelocityYBasicDecimalP _velocityProperties))
        (:jm_landReset this)))
    
(set jm_landReset (fn jm_landReset [this]
        (set (this :f_gravityActionIndex) 0)
        (set (this :f_isFallingWithoutJumpAttempt) false)
        (set (this :f_isJumpAction) true)
        (set (this :f_isJumpOver) false)))
    
(set jm_up (fn jm_up [this _velocityProperties _acceleration _jumpBehavior _accelerationMultiplier]
        (if (not (this :f_isJumpOver))
            (do
            (if (< (this :f_gravityActionIndex) (this :f_maxGravityActionIndex))
                (do
                (var _acceleration2 (JR/i32 (* (JR/i32 (- (:jm_getForward _acceleration))) _accelerationMultiplier)))
                (JR/className (:jm_getVelocityYBasicDecimalP _velocityProperties))
                (:jm_limitXYToForwardAndReverseMaxVelocity _velocityProperties)
                (set (this :f_gravityActionIndex) (JR/i32 (+ (this :f_gravityActionIndex) 1))))
                (do
                nil)))
            (do
            nil))
        (if (this :f_isJumpAction)
            (do
            (:jm_process _jumpBehavior)
            (set (this :f_isJumpAction) false)))))
    
(set jm_inputFrames (fn jm_inputFrames [this _velocityProperties]
        (if (and (> (this :f_gravityActionIndex) 0) (> (JR/className (:jm_getVelocityYBasicDecimalP _velocityProperties)) 0))
            (do
            (set (this :f_isJumpOver) true)))))

(set jproto (table/setproto @{:jm_gravity jm_gravity :jm_land jm_land :jm_landReset jm_landReset :jm_up jm_up :jm_inputFrames jm_inputFrames} GameLayerBehavior/jproto))


