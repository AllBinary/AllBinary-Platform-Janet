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
# package org.allbinary.game.ag.life

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class LifeInterfaceCompositeInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getLifeInterface nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "LifeInterfaceCompositeInterface" :jname "org.allbinary.game.ag.life.LifeInterfaceCompositeInterface"} jproto))
    this))

    
(set jm_getLifeInterface (fn jm_getLifeInterface [this]
    (error (JR/newException "AbstractMethodError" "getLifeInterface"))))

(set jproto @{:java-type "LifeInterfaceCompositeInterface" :java-interfaces [] :jm_getLifeInterface jm_getLifeInterface :jm_getLifeInterface_0 jm_getLifeInterface})


