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
(import ../../../../../org/allbinary/game/ag/ai/tactical/LurchAI :as LurchAI)

# Java class LurchRotationAI
(var jproto nil)
(var jnew_2 nil)
(var jm_reverse nil)
(var jm_update nil)

    
(set jnew_2 (fn jnew_2 [_ownerLayerInterface _gameInput]
    (var this (JR/constructorTable @{:jclass "LurchRotationAI" :jname "org.allbinary.game.ag.ai.LurchRotationAI" :f_rotationAnimationInterface nil} jproto))
        (JR/initReceiver this LurchAI/jproto LurchAI/jnew_2 _ownerLayerInterface _gameInput)
    
        (var _rotationAnimationInterfaceCompositeInterface (JR/invoke this :jm_getOwnerLayerInterface))
        (set (this :f_rotationAnimationInterface) (JR/invoke _rotationAnimationInterfaceCompositeInterface :jm_getRotationAnimationInterface))
        (JR/invoke this :jm_update)
    this))
    
(set jm_reverse (fn jm_reverse [this]
        (JR/invokeFrom LurchAI/jproto this :jm_reverse)
        (JR/invoke this :jm_update)))
    
(set jm_update (fn jm_update [this]
        (if (= (this :f_currentRelativeAngle) 0)
            (do
            (var _rotationAnimationInterface (this :f_rotationAnimationInterface))
            (var _angleIncrementInfo (JR/invoke (JR/invoke _rotationAnimationInterface :jm_getAngleInfoP) :jm_getAngleIncrementInfo))
            (var _rotationAnimationInterfaceCompositeInterface (JR/invoke this :jm_getOwnerLayerInterface))
            (JR/invoke _rotationAnimationInterfaceCompositeInterface :jm_setFrame (JR/invoke (_angleIncrementInfo :f_RIGHT_FRAME) :jm_intValue)))
            (if (= (this :f_currentRelativeAngle) 180)
            (do
            (var _rotationAnimationInterface (this :f_rotationAnimationInterface))
            (var _angleIncrementInfo (JR/invoke (JR/invoke _rotationAnimationInterface :jm_getAngleInfoP) :jm_getAngleIncrementInfo))
            (var _rotationAnimationInterfaceCompositeInterface (JR/invoke this :jm_getOwnerLayerInterface))
            (JR/invoke _rotationAnimationInterfaceCompositeInterface :jm_setFrame (JR/invoke (_angleIncrementInfo :f_LEFT_FRAME) :jm_intValue)))))))

(set jproto (table/setproto @{:java-type "LurchRotationAI" :java-interfaces [] :jm_reverse jm_reverse :jm_reverse_0 jm_reverse :jm_update jm_update :jm_update_0 jm_update} LurchAI/jproto))


