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

# Java class UpDownVectorAI
(var jproto nil)
(var jnew_2 nil)
(var jm_processAI nil)

    
(set jnew_2 (fn jnew_2 [_ownerLayerInterface _gameInput]
    (var this (JR/constructorTable @{:jclass "UpDownVectorAI" :jname "org.allbinary.game.ag.ai.UpDownVectorAI" :f_velocityInterface nil :f_index 0} jproto))
        (JR/initReceiver this BasicAI/jproto BasicAI/jnew_2 _ownerLayerInterface _gameInput)
    
    (put this :f_index 0)
        (var _velocityInterfaceCompositeInterface (JR/invoke this :jm_getOwnerLayerInterface))
        (set (this :f_velocityInterface) (JR/invoke _velocityInterfaceCompositeInterface :jm_getVelocityProperties))
        (JR/invoke (JR/invoke (this :f_velocityInterface) :jm_getVelocityYBasicDecimalP) :jm_setint 0)
    this))
    
(set jm_processAI (fn jm_processAI [this _allBinaryLayerManager]
        (var _y (JR/i32 (* (JR/invoke (JR/invoke this :jm_getOwnerLayerInterface) :jm_getHeight) 270)))
        (if (< (this :f_index) 5)
            (do
            (var _basicDecimal (JR/invoke (this :f_velocityInterface) :jm_getVelocityYBasicDecimalP))
            (JR/invoke _basicDecimal :jm_setint 0)
            (JR/invoke _basicDecimal :jm_addint _y)
            (set (this :f_index) (JR/i32 (+ (this :f_index) 1))))
            (if (< (this :f_index) 10)
            (do
            (var _basicDecimal (JR/invoke (this :f_velocityInterface) :jm_getVelocityYBasicDecimalP))
            (JR/invoke _basicDecimal :jm_setint 0)
            (JR/invoke _basicDecimal :jm_subtractint _y)
            (set (this :f_index) (JR/i32 (+ (this :f_index) 1))))
            (do
            (set (this :f_index) 0)
            (JR/invoke this :jm_processAI _allBinaryLayerManager))))))

(set jproto (table/setproto @{:java-type "UpDownVectorAI" :java-interfaces [] :jm_processAI jm_processAI :types_jm_processAI_1 ["Any" "AllBinaryLayerManager" ]  :jm_processAI_1 jm_processAI} BasicAI/jproto))


