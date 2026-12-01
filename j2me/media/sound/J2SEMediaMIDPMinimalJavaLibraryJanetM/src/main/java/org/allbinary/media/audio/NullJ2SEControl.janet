# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.media.audio

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class NullJ2SEControl
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_type]
    (var this (table/setproto @{:jclass "NullJ2SEControl"} jproto))
        (JR/superInit this (Control/jnew_1 _type))
    this))

(set jproto (table/setproto @{} Control/jproto))


