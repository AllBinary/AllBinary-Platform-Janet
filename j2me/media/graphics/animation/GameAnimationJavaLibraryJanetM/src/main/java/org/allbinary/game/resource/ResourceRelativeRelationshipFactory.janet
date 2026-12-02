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
# package org.allbinary.game.resource

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))

# Java class ResourceRelativeRelationshipFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_getResourceRelativeRelationshipList nil)
(var jm_addResourceRelativeRelationship nil)
(var jm_isLoadingLevel nil)
(var jm_isFeature nil)
(var jm_setInitialized nil)
(var jm_isInitialized nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ResourceRelativeRelationshipFactory" :jname "org.allbinary.game.resource.ResourceRelativeRelationshipFactory" :f_basicArrayListUtil nil :f_hashtable nil :f_initialized false} jproto))
    (put this :f_basicArrayListUtil (BasicArrayListUtil/jm_getInstance))
    (put this :f_hashtable (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable))
    
    this))

    
(set jm_init (fn jm_init [this _level]
        (JR/invoke this :jm_setInitialized true)))
    
(set jm_getResourceRelativeRelationshipList (fn jm_getResourceRelativeRelationshipList [this _resource]
        (var _listCanBeNull (JR/invoke (this :f_hashtable) :jm_get _resource))
        (if (nil? _listCanBeNull)
            (do
            (break (JR/invoke (this :f_basicArrayListUtil) :jm_getImmutableInstance))))
        (break _listCanBeNull)))
    
(set jm_addResourceRelativeRelationship (fn jm_addResourceRelativeRelationship [this _resource _hardPoint]
        (var _list (JR/invoke this :jm_getResourceRelativeRelationshipList _resource))
        (if (= _list (JR/invoke (this :f_basicArrayListUtil) :jm_getImmutableInstance))
            (do
            (set _list (BasicArrayListD/jnew_0))))
        (JR/invoke _list :jm_add _hardPoint)
        (JR/invoke (this :f_hashtable) :jm_put _resource _list)))
    
(set jm_isLoadingLevel (fn jm_isLoadingLevel [this _level]
        false))
    
(set jm_isFeature (fn jm_isFeature [this]
        false))
    
(set jm_setInitialized (fn jm_setInitialized [this _initialized]
        (set (this :f_initialized) _initialized)))
    
(set jm_isInitialized (fn jm_isInitialized [this]
        (this :f_initialized)))

(set jproto @{:java-type "ResourceRelativeRelationshipFactory" :java-interfaces ["ResourceRelativeRelationshipFactoryInterface" ] :jm_init jm_init :jm_init_1 jm_init :jm_getResourceRelativeRelationshipList jm_getResourceRelativeRelationshipList :types_jm_getResourceRelativeRelationshipList_1 ["Any" "String" ]  :jm_getResourceRelativeRelationshipList_1 jm_getResourceRelativeRelationshipList :jm_addResourceRelativeRelationship jm_addResourceRelativeRelationship :types_jm_addResourceRelativeRelationship_2 ["Any" "String" "RelativeRelationship" ]  :jm_addResourceRelativeRelationship_2 jm_addResourceRelativeRelationship :jm_isLoadingLevel jm_isLoadingLevel :jm_isLoadingLevel_1 jm_isLoadingLevel :jm_isFeature jm_isFeature :jm_isFeature_0 jm_isFeature :jm_setInitialized jm_setInitialized :jm_setInitialized_1 jm_setInitialized :jm_isInitialized jm_isInitialized :jm_isInitialized_0 jm_isInitialized})


