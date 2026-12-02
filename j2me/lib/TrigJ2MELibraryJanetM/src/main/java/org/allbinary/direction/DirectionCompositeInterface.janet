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
# package org.allbinary.direction

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class DirectionCompositeInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getDirection nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DirectionCompositeInterface" :jname "org.allbinary.direction.DirectionCompositeInterface"} jproto))
    this))

    
(set jm_getDirection (fn jm_getDirection [this]
    (error (JR/newException "AbstractMethodError" "getDirection"))))

(set jproto @{:java-type "DirectionCompositeInterface" :java-interfaces [] :jm_getDirection jm_getDirection :jm_getDirection_0 jm_getDirection})


