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

# Java class ArtificialIntelligenceFactoryInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ArtificialIntelligenceFactoryInterface" :jname "org.allbinary.ai.ArtificialIntelligenceFactoryInterface"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance [this _anyType]
    (error (JR/newException "AbstractMethodError" "getInstance"))))

(set jproto @{:java-type "ArtificialIntelligenceFactoryInterface" :java-interfaces [] :jm_getInstance jm_getInstance :types_jm_getInstance_1 ["Any" "Any" ]  :jm_getInstance_1 jm_getInstance})


