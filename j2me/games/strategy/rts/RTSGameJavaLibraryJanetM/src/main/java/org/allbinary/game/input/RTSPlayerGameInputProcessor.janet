# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
(import ./GameInputProcessor :as GameInputProcessor)

# Java class RTSPlayerGameInputProcessor
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_rtsPlayerGameInput]
    (var this (table/setproto @{:jclass "RTSPlayerGameInputProcessor" :f_rtsPlayerGameInput nil} jproto))
    
    (JR/superInit this (GameInputProcessor/jnew_0))
        (set (this :f_rtsPlayerGameInput) _rtsPlayerGameInput)
    this))

(set jproto (table/setproto @{} GameInputProcessor/jproto))


