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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/layer/LayerInterfaceFactoryInterface :as LayerInterfaceFactoryInterface)

# Java class CostLayerInterfaceFactoryInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getCost nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "CostLayerInterfaceFactoryInterface"} jproto))
    this))

    
(set jm_getCost (fn jm_getCost [this]
    (error (JR/newException "AbstractMethodError" "getCost"))))

(set jproto @{:jm_getCost jm_getCost})


