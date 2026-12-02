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
# package org.allbinary.logic.util.cache

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./CacheInterface :as CacheInterface)

# Java class AutomaticCacheInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_get nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "AutomaticCacheInterface" :jname "org.allbinary.logic.util.cache.AutomaticCacheInterface"} jproto))
    this))

    
(set jm_get (fn jm_get [this _key]
    (error (JR/newException "AbstractMethodError" "get"))))

(set jproto @{:java-type "AutomaticCacheInterface" :java-interfaces ["CacheInterface" ] :jm_get jm_get :types_jm_get_1 ["Any" "Any" ]  :jm_get_1 jm_get})


