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
# package org.allbinary.game.layer.pickup

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))

# Java class CountedPickedUpLayerInterfaceFactoryPool
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_getList nil)
(var jm_getInstance nil)
(var jm_init nil)

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (jnew_0)))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "CountedPickedUpLayerInterfaceFactoryPool" :jname "org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryPool" :f_list nil} jproto))
    
        (set (this :f_list) (BasicArrayListD/jnew_0))
    this))
    
(set jm_getList (fn jm_getList [this]
        (this :f_list)))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_SINGLETON)))
    
(set jm_init (fn jm_init []
        (set jcell_SINGLETON (jnew_0))))

(set jproto @{:java-type "CountedPickedUpLayerInterfaceFactoryPool" :java-interfaces [] :jm_getList jm_getList :jm_getList_0 jm_getList})


