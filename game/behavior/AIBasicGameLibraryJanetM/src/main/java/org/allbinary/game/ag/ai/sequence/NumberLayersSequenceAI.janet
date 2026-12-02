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
# package org.allbinary.game.ag.ai.sequence

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./SequenceAI :as SequenceAI)

# Java class NumberLayersSequenceAI
(var jproto nil)
(var jnew_4 nil)
(var jm_processAI nil)

    
(set jnew_4 (fn jnew_4 [_numberOfEnemiesLeft _artificialIntelligenceInterface _ownerLayerInterface _gameInput]
    (var this (JR/constructorTable @{:jclass "NumberLayersSequenceAI" :jname "org.allbinary.game.ag.ai.sequence.NumberLayersSequenceAI" :f_numberOfLayersLeft 0} jproto))
        (JR/initReceiver this SequenceAI/jproto SequenceAI/jnew_3 _artificialIntelligenceInterface _ownerLayerInterface _gameInput)
    
        (set (this :f_numberOfLayersLeft) _numberOfEnemiesLeft)
    this))
    
(set jm_processAI (fn jm_processAI [this _allBinaryLayerManager]
        (if (= (JR/invoke this :jm_getIndex) 0)
            (do
            (if (< (JR/invoke _allBinaryLayerManager :jm_getSize) (this :f_numberOfLayersLeft))
                (do
                (JR/invoke this :jm_setIndex 1)))))
        (JR/invokeFrom SequenceAI/jproto this :jm_processAI _allBinaryLayerManager)))

(set jproto (table/setproto @{:java-type "NumberLayersSequenceAI" :java-interfaces [] :jm_processAI jm_processAI :types_jm_processAI_1 ["Any" "AllBinaryLayerManager" ]  :jm_processAI_1 jm_processAI} SequenceAI/jproto))


