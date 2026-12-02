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
# package org.allbinary.game.input

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/layer/NamedInterface :as NamedInterface)

# Java class GameInputInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_processInput nil)
(var jm_initInputProcessors nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GameInputInterface" :jname "org.allbinary.game.input.GameInputInterface"} jproto))
    this))

    
(set jm_processInput (fn jm_processInput [this _layerManager]
    (error (JR/newException "AbstractMethodError" "processInput"))))
    
(set jm_initInputProcessors (fn jm_initInputProcessors [this]
    (error (JR/newException "AbstractMethodError" "initInputProcessors"))))

(set jproto @{:java-type "GameInputInterface" :java-interfaces ["NamedInterface" ] :jm_processInput jm_processInput :types_jm_processInput_1 ["Any" "AllBinaryLayerManager" ]  :jm_processInput_1 jm_processInput :jm_initInputProcessors jm_initInputProcessors :jm_initInputProcessors_0 jm_initInputProcessors})


