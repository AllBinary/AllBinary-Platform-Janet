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
# package org.allbinary.game.midlet

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class DemoSetup
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DemoSetup" :jname "org.allbinary.game.midlet.DemoSetup"} jproto))
    this))

    
(set jm_init (fn jm_init [this _gameMidlet]
    nil))

(set jproto @{:java-type "DemoSetup" :java-interfaces [] :jm_init jm_init :types_jm_init_1 ["Any" "GameMidlet" ]  :jm_init_1 jm_init})


