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
(import ./GameInputInterface :as GameInputInterface)

# Java class PlayerGameInputCompositeInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getPlayerGameInput nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "PlayerGameInputCompositeInterface" :jname "org.allbinary.game.input.PlayerGameInputCompositeInterface"} jproto))
    this))

    
(set jm_getPlayerGameInput (fn jm_getPlayerGameInput [this]
    (error (JR/newException "AbstractMethodError" "getPlayerGameInput"))))

(set jproto @{:java-type "PlayerGameInputCompositeInterface" :java-interfaces ["GameInputInterface" ] :jm_getPlayerGameInput jm_getPlayerGameInput :jm_getPlayerGameInput_0 jm_getPlayerGameInput})


