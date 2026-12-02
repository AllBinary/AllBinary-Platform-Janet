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
(defn- HorizontaRotationManeuverAI/jnew_2 [& args] (JR/call jfile "./HorizontaRotationManeuverAI" "jnew_2" args))

# Java class HorizontalRotationManeuverAIFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "HorizontalRotationManeuverAIFactory" :jname "org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance [this _hashtable _ownerLayerInterface _gameInput]
        (HorizontaRotationManeuverAI/jnew_2 _ownerLayerInterface _gameInput)))

(set jproto @{:java-type "HorizontalRotationManeuverAIFactory" :java-interfaces ["ArtificialIntelligenceInterfaceFactoryInterface" ] :jm_getInstance jm_getInstance :types_jm_getInstance_3 ["Any" "ABHashtable" "AllBinaryLayer" "GameInput" ]  :jm_getInstance_3 jm_getInstance})


