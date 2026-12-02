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
# package org.allbinary.ai

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class ArtificialIntelligenceTransitionInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_transition nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ArtificialIntelligenceTransitionInterface" :jname "org.allbinary.ai.ArtificialIntelligenceTransitionInterface"} jproto))
    this))

    
(set jm_transition (fn jm_transition [this]
    (error (JR/newException "AbstractMethodError" "transition"))))

(set jproto @{:java-type "ArtificialIntelligenceTransitionInterface" :java-interfaces [] :jm_transition jm_transition :jm_transition_0 jm_transition})


