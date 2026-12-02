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
# package org.allbinary.game.health

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class HealthVisitorInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_visit nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "HealthVisitorInterface" :jname "org.allbinary.game.health.HealthVisitorInterface"} jproto))
    this))

    
(set jm_visit (fn jm_visit [this _healthInterface]
    (error (JR/newException "AbstractMethodError" "visit"))))

(set jproto @{:java-type "HealthVisitorInterface" :java-interfaces [] :jm_visit jm_visit :types_jm_visit_1 ["Any" "HealthInterface" ]  :jm_visit_1 jm_visit})


