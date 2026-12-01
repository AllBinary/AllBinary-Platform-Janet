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

# Java class LayerPositionFinderInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getLayerInterface nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "LayerPositionFinderInterface"} jproto))
    this))

    
(set jm_getLayerInterface (fn jm_getLayerInterface [this _geographicMapCellPosition]
    (error (JR/newException "AbstractMethodError" "getLayerInterface"))))

(set jproto @{:jm_getLayerInterface jm_getLayerInterface})


