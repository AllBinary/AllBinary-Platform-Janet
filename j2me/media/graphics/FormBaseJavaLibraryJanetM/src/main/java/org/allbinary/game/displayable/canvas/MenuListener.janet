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
# package org.allbinary.game.displayable.canvas

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/game/input/GameKeyEventSourceInterface :as GameKeyEventSourceInterface)

# Java class MenuListener
(var jproto nil)
(var jnew_0 nil)
(var jm_open nil)
(var jm_close nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "MenuListener" :jname "org.allbinary.game.displayable.canvas.MenuListener"} jproto))
    this))

    
(set jm_open (fn jm_open [this]
    (error (JR/newException "AbstractMethodError" "open"))))
    
(set jm_close (fn jm_close [this]
    (error (JR/newException "AbstractMethodError" "close"))))

(set jproto @{:java-type "MenuListener" :java-interfaces ["GameKeyEventSourceInterface" ] :jm_open jm_open :jm_open_0 jm_open :jm_close jm_close :jm_close_0 jm_close})


