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
# package org.allbinary.layer.relationship

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(import ./RelativeLayerRelationship :as RelativeLayerRelationship)

# Java class MiddleRelativeLayerRelationship
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_layer]
    (var this (JR/constructorTable @{:jclass "MiddleRelativeLayerRelationship" :jname "org.allbinary.layer.relationship.MiddleRelativeLayerRelationship"} jproto))
        (JR/initReceiver this RelativeLayerRelationship/jproto RelativeLayerRelationship/jnew_3 _layer (JR/invoke (PointFactory/jm_getInstance) :jm_createXY (JR/invoke _layer :jm_getHalfWidth) (JR/invoke _layer :jm_getHalfHeight)) (JR/invoke (BasicArrayListUtil/jm_getInstance) :jm_getImmutableInstance))
    this))

(set jproto (table/setproto @{:java-type "MiddleRelativeLayerRelationship" :java-interfaces [] } RelativeLayerRelationship/jproto))


