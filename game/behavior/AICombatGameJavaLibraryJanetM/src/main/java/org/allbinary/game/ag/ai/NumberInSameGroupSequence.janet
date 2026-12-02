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
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(import ../../../../../java/lang/Integer :as Integer)

# Java class NumberInSameGroupSequence
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)

    
(set jm_getInstance (fn jm_getInstance []
        (jnew_0)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "NumberInSameGroupSequence" :jname "org.allbinary.game.ag.ai.NumberInSameGroupSequence" :f_NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO nil :f_NUMBER_ON_SAME_TEAM_SEQUENCE_ONE nil :f_NUMBER_ON_SAME_TEAM_SEQUENCE_TWO nil :f_NUMBER_ON_SAME_TEAM_SEQUENCE_THREE nil :f_NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR nil :f_NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE nil :f_NUMBER_ON_SAME_TEAM_SEQUENCE_SIX nil :f_NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN nil :f_NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT nil :f_NUMBER_ON_SAME_TEAM_SEQUENCE_NINE nil :f_NUMBER_ON_SAME_TEAM_SEQUENCE nil} jproto))
    
    
    
    
    
    
    
    
    
    
    
        (var _smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
        (set (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 100))
        (set (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_ONE) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 101))
        (set (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_TWO) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 102))
        (set (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_THREE) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 103))
        (set (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 104))
        (set (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 105))
        (set (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_SIX) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 106))
        (set (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 107))
        (set (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 108))
        (set (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_NINE) (JR/invoke _smallIntegerSingletonFactory :jm_getAt 109))
        (set (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE) @[(this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO) (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_ONE) (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_THREE) (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR) (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE) (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_SIX) (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN) (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT) (this :f_NUMBER_ON_SAME_TEAM_SEQUENCE_NINE)])
    this))

(set jproto @{:java-type "NumberInSameGroupSequence" :java-interfaces [] })


