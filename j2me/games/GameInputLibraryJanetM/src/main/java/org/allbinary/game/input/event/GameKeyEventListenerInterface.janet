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
# package org.allbinary.game.input.event

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./DownGameKeyEventListenerInterface :as DownGameKeyEventListenerInterface)
(import ./UpGameKeyEventListenerInterface :as UpGameKeyEventListenerInterface)
(import ./PressGameKeyEventListenerInterface :as PressGameKeyEventListenerInterface)

# Java class GameKeyEventListenerInterface
(var jproto nil)
(var jnew_0 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GameKeyEventListenerInterface" :jname "org.allbinary.game.input.event.GameKeyEventListenerInterface"} jproto))
    this))


(set jproto @{:java-type "GameKeyEventListenerInterface" :java-interfaces ["DownGameKeyEventListenerInterface" "UpGameKeyEventListenerInterface" "PressGameKeyEventListenerInterface" ] })


