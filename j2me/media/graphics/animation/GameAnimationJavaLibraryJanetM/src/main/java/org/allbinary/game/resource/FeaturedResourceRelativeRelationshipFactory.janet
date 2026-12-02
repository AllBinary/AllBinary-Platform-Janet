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
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- RelativeLayerRelationship/jnew_3 [& args] (JR/call jfile "../../../../org/allbinary/layer/relationship/RelativeLayerRelationship" "jnew_3" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(import ./FeaturedResourceFactory :as FeaturedResourceFactory)

# Java class FeaturedResourceRelativeRelationshipFactory
(var jproto nil)
(var jcell_INSTANCE :jnone)
(var jstatic_INSTANCE nil)
(var jsetstatic_INSTANCE nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getRelativeRelationshipList nil)
(var jm_duplicate nil)

(set jstatic_INSTANCE (fn jstatic_INSTANCE []
  (when (= jcell_INSTANCE :jnone) (set jcell_INSTANCE (jnew_0)))
  jcell_INSTANCE))
(set jsetstatic_INSTANCE (fn jsetstatic_INSTANCE [value] (set jcell_INSTANCE value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "FeaturedResourceRelativeRelationshipFactory" :jname "org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory" :f_basicArrayListUtil nil} jproto))
    (JR/initReceiver this FeaturedResourceFactory/jproto FeaturedResourceFactory/jnew_0)
    (put this :f_basicArrayListUtil (BasicArrayListUtil/jm_getInstance))
    this))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_INSTANCE)))
    
(set jm_getRelativeRelationshipList (fn jm_getRelativeRelationshipList [this _resource _layer]
    (label jreturn
        (var _featureReleaseList (JR/invoke this :jm_getList))
        (var _size (JR/invoke (JR/invoke this :jm_getList) :jm_size))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (var _featureInterface ((_featureReleaseList :f_objectArray) _index))
            (if (JR/invoke _featureInterface :jm_isFeature)
                (do
                (var _list (JR/invoke _featureInterface :jm_getResourceRelativeRelationshipList _resource))
                (if (not= _list (JR/invoke (this :f_basicArrayListUtil) :jm_getImmutableInstance))
                    (do
                    (return jreturn (JR/invoke this :jm_duplicate _list _layer)))))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (error (JR/newException "Exception" (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Not available for current feature selection or Resource: ") :jm_append _resource) :jm_toString))))))
    
(set jm_duplicate (fn jm_duplicate [this _list _layer]
        (var _pointFactory (PointFactory/jm_getInstance))
        (var _newList (BasicArrayListD/jnew_0))
        (var _size (JR/invoke _list :jm_size))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (var _relativeRelationship ((_list :f_objectArray) _index))
            (JR/invoke _newList :jm_add (RelativeLayerRelationship/jnew_3 _layer (JR/invoke _pointFactory :jm_createXY (JR/invoke _relativeRelationship :jm_getX) (JR/invoke _relativeRelationship :jm_getY)) (JR/invoke (BasicArrayListUtil/jm_getInstance) :jm_getImmutableInstance))))
                (do (set _index (JR/i32 (+ _index 1))))))
        _newList))

(set jproto (table/setproto @{:java-type "FeaturedResourceRelativeRelationshipFactory" :java-interfaces [] :jm_getRelativeRelationshipList jm_getRelativeRelationshipList :types_jm_getRelativeRelationshipList_2 ["Any" "String" "AllBinaryLayer" ]  :jm_getRelativeRelationshipList_2 jm_getRelativeRelationshipList :jm_duplicate jm_duplicate :types_jm_duplicate_2 ["Any" "BasicArrayList" "AllBinaryLayer" ]  :jm_duplicate_2 jm_duplicate} FeaturedResourceFactory/jproto))


