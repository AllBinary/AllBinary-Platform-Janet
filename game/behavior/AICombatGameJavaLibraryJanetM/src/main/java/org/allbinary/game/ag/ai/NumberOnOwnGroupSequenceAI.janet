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
(import ../../../../../org/allbinary/game/ag/ai/sequence/SequenceAI :as SequenceAI)
(defn- GroupLayerManagerListener/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener" "jm_getInstance" args))
(import ../../../../../java/lang/Integer :as Integer)

# Java class NumberOnOwnGroupSequenceAI
(var jproto nil)
(var jnew_4 nil)
(var jm_processAI nil)

    
(set jnew_4 (fn jnew_4 [_numberOnSameTeam _artificialIntelligenceInterface _ownerLayerInterface _gameInput]
    (var this (JR/constructorTable @{:jclass "NumberOnOwnGroupSequenceAI" :jname "org.allbinary.game.ag.ai.NumberOnOwnGroupSequenceAI" :f_numberOnSameTeam nil} jproto))
        (JR/initReceiver this SequenceAI/jproto SequenceAI/jnew_3 _artificialIntelligenceInterface _ownerLayerInterface _gameInput)
    
        (set (this :f_numberOnSameTeam) _numberOnSameTeam)
    this))
    
(set jm_processAI (fn jm_processAI [this _allBinaryLayerManager]
        (var _layerInterface (JR/invoke this :jm_getOwnerLayerInterface))
        (var _index (JR/invoke this :jm_getIndex))
        (if (> (length (this :f_numberOnSameTeam)) _index)
            (do
            (var _size (JR/invoke (GroupLayerManagerListener/jm_getInstance) :jm_getGroupSizeFromInterface _layerInterface))
            (if (> (JR/invoke ((this :f_numberOnSameTeam) _index) :jm_intValue) _size)
                (do
                (JR/invoke this :jm_next)))))
        (JR/invokeFrom SequenceAI/jproto this :jm_processAI _allBinaryLayerManager)))

(set jproto (table/setproto @{:java-type "NumberOnOwnGroupSequenceAI" :java-interfaces [] :jm_processAI jm_processAI :types_jm_processAI_1 ["Any" "AllBinaryLayerManager" ]  :jm_processAI_1 jm_processAI} SequenceAI/jproto))


