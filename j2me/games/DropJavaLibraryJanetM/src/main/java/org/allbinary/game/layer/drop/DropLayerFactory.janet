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
# package org.allbinary.game.layer.drop

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))

# Java class DropLayerFactory
(var jproto nil)
(var jcell_DROP_LAYER_FACTORY :jnone)
(var jstatic_DROP_LAYER_FACTORY nil)
(var jsetstatic_DROP_LAYER_FACTORY nil)
(var jnew_0 nil)
(var jm_clear nil)
(var jm_getInstance nil)
(var jm_getSize nil)
(var jm_getRandomInstance nil)
(var jm_add nil)
(var jm_getList nil)

(set jstatic_DROP_LAYER_FACTORY (fn jstatic_DROP_LAYER_FACTORY []
  (when (= jcell_DROP_LAYER_FACTORY :jnone) (set jcell_DROP_LAYER_FACTORY (jnew_0)))
  jcell_DROP_LAYER_FACTORY))
(set jsetstatic_DROP_LAYER_FACTORY (fn jsetstatic_DROP_LAYER_FACTORY [value] (set jcell_DROP_LAYER_FACTORY value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DropLayerFactory" :jname "org.allbinary.game.layer.drop.DropLayerFactory" :f_list nil :f_basicArrayListUtil nil} jproto))
    (put this :f_list (BasicArrayListD/jnew_0))
    (put this :f_basicArrayListUtil (BasicArrayListUtil/jm_getInstance))
    this))
    
(set jm_clear (fn jm_clear [this]
        (JR/invoke (this :f_list) :jm_clear)))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_DROP_LAYER_FACTORY)))
    
(set jm_getSize (fn jm_getSize [this]
        (JR/invoke (this :f_list) :jm_size)))
    
(set jm_getRandomInstance (fn jm_getRandomInstance [this]
        (JR/invoke (this :f_basicArrayListUtil) :jm_getRandom (this :f_list))))
    
(set jm_add (fn jm_add [this _layerInterfaceFactoryInterface]
        (JR/invoke (this :f_list) :jm_add _layerInterfaceFactoryInterface)))
    
(set jm_getList (fn jm_getList [this]
        (this :f_list)))

(set jproto @{:java-type "DropLayerFactory" :java-interfaces [] :jm_clear jm_clear :jm_clear_0 jm_clear :jm_getSize jm_getSize :jm_getSize_0 jm_getSize :jm_getRandomInstance jm_getRandomInstance :jm_getRandomInstance_0 jm_getRandomInstance :jm_add jm_add :types_jm_add_1 ["Any" "PickedUpLayerInterfaceFactoryInterface" ]  :jm_add_1 jm_add :jm_getList jm_getList :jm_getList_0 jm_getList})


