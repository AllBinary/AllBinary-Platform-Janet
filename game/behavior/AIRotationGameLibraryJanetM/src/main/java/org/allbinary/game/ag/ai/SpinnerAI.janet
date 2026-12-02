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
(defn- Canvas/jstatic_KEY_NUM1 [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Canvas" "jstatic_KEY_NUM1" args))
(import ../../../../../org/allbinary/game/ai/BasicAI :as BasicAI)

# Java class SpinnerAI
(var jproto nil)
(var jnew_3 nil)
(var jm_processAI nil)

    
(set jnew_3 (fn jnew_3 [_direction _ownerLayerInterface _gameInput]
    (var this (JR/constructorTable @{:jclass "SpinnerAI" :jname "org.allbinary.game.ag.ai.SpinnerAI" :f_isEven false :f_direction nil} jproto))
        (JR/initReceiver this BasicAI/jproto BasicAI/jnew_2 _ownerLayerInterface _gameInput)
    
    
        (set (this :f_direction) _direction)
    this))
    
(set jm_processAI (fn jm_processAI [this _allBinaryLayerManager]
        (if (this :f_isEven)
            (do
            (JR/invokeFrom BasicAI/jproto this :jm_processKeyAI ((this :f_direction) 0))
            (set (this :f_isEven) false))
            (do
            (JR/invokeFrom BasicAI/jproto this :jm_processKeyAI (Canvas/jstatic_KEY_NUM1))
            (set (this :f_isEven) true)))))

(set jproto (table/setproto @{:java-type "SpinnerAI" :java-interfaces [] :jm_processAI jm_processAI :types_jm_processAI_1 ["Any" "AllBinaryLayerManager" ]  :jm_processAI_1 jm_processAI} BasicAI/jproto))


