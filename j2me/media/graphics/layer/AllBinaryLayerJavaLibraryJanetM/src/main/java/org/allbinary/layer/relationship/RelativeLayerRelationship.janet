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
(import ../../../../org/allbinary/graphics/RelativeRelationship :as RelativeRelationship)
(defn- AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER [& args] (JR/call jfile "../../../../org/allbinary/layer/AllBinaryLayer" "jstatic_NULL_ALLBINARY_LAYER" args))

# Java class RelativeLayerRelationship
(var jproto nil)
(var jnew_3 nil)
(var jm_getX nil)
(var jm_getY nil)
(var jm_getZ nil)

    
(set jnew_3 (fn jnew_3 [_layer _point _typesAllowedList]
    (var this (JR/constructorTable @{:jclass "RelativeLayerRelationship" :jname "org.allbinary.layer.relationship.RelativeLayerRelationship" :f_layer nil} jproto))
        (JR/initReceiver this RelativeRelationship/jproto RelativeRelationship/jnew_2 _point _typesAllowedList)
    (put this :f_layer (AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER))
        (set (this :f_layer) _layer)
    this))
    
(set jm_getX (fn jm_getX [this]
        (JR/add (JR/invoke (this :f_layer) :jm_getXP) (JR/invokeFrom RelativeRelationship/jproto this :jm_getX) true)))
    
(set jm_getY (fn jm_getY [this]
        (JR/add (JR/invoke (this :f_layer) :jm_getYP) (JR/invokeFrom RelativeRelationship/jproto this :jm_getY) true)))
    
(set jm_getZ (fn jm_getZ [this]
        (JR/add (JR/invoke (this :f_layer) :jm_getZP) (JR/invokeFrom RelativeRelationship/jproto this :jm_getZ) true)))

(set jproto (table/setproto @{:java-type "RelativeLayerRelationship" :java-interfaces [] :jm_getX jm_getX :jm_getX_0 jm_getX :jm_getY jm_getY :jm_getY_0 jm_getY :jm_getZ jm_getZ :jm_getZ_0 jm_getZ} RelativeRelationship/jproto))


