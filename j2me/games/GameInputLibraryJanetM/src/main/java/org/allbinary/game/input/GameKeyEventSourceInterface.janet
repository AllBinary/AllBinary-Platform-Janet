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

# Java class GameKeyEventSourceInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getSourceId nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GameKeyEventSourceInterface" :jname "org.allbinary.game.input.GameKeyEventSourceInterface"} jproto))
    this))

    
(set jm_getSourceId (fn jm_getSourceId [this]
    (error (JR/newException "AbstractMethodError" "getSourceId"))))

(set jproto @{:java-type "GameKeyEventSourceInterface" :java-interfaces [] :jm_getSourceId jm_getSourceId :jm_getSourceId_0 jm_getSourceId})


