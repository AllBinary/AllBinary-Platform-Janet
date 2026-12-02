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
# package org.allbinary.game.ai

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(defn- BasicAI/jstatic_ID [& args] (JR/call jfile "./BasicAI" "jstatic_ID" args))

# Java class ArtificialIntelligenceInterfaceFactoryInterfaceFactory
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_clear nil)
(var jm_getInstance nil)
(var jm_getInstanceFromCollection nil)
(var jm_add nil)

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (jnew_0)))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ArtificialIntelligenceInterfaceFactoryInterfaceFactory" :jname "org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory" :f_list nil} jproto))
    (put this :f_list (JR/invoke (BasicArrayListUtil/jm_getInstance) :jm_getImmutableInstance))
    this))

    
(set jm_clear (fn jm_clear [this]
        (set (this :f_list) (BasicArrayListD/jnew_0))))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_SINGLETON)))
    
(set jm_getInstanceFromCollection (fn jm_getInstanceFromCollection [this _hashtable]
        (var _typeInteger (JR/invoke _hashtable :jm_get (BasicAI/jstatic_ID)))
        (var _type (JR/invoke _typeInteger :jm_intValue))
        (var _artificialIntelligenceInterfaceFactoryInterface (((this :f_list) :f_objectArray) (JR/i32 (- _type 1))))
        _artificialIntelligenceInterfaceFactoryInterface))
    
(set jm_add (fn jm_add [this _artificialIntelligenceInterfaceFactoryInterface]
        (JR/invoke (this :f_list) :jm_add _artificialIntelligenceInterfaceFactoryInterface)))

(set jproto @{:java-type "ArtificialIntelligenceInterfaceFactoryInterfaceFactory" :java-interfaces [] :jm_clear jm_clear :jm_clear_0 jm_clear :jm_getInstanceFromCollection jm_getInstanceFromCollection :types_jm_getInstanceFromCollection_1 ["Any" "ABHashtable" ]  :jm_getInstanceFromCollection_1 jm_getInstanceFromCollection :jm_add jm_add :types_jm_add_1 ["Any" "ArtificialIntelligenceInterfaceFactoryInterface" ]  :jm_add_1 jm_add})


