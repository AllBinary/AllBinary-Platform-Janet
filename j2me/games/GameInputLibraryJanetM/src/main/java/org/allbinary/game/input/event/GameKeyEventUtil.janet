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

# Java class GameKeyEventUtil
(var jproto nil)
(var jnew_0 nil)
(var jm_getKey nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GameKeyEventUtil" :jname "org.allbinary.game.input.event.GameKeyEventUtil"} jproto))
    this))
    
(set jm_getKey (fn jm_getKey [_anyType]
        (var _gameKeyEvent _anyType)
        (JR/invoke _gameKeyEvent :jm_getKey)))

(set jproto @{:java-type "GameKeyEventUtil" :java-interfaces [] })


