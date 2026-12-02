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
# package org.allbinary.animation.resource

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class ResourceAnimationInterfaceFactoryInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getBasicAnimationInterfaceFactoryInstance nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ResourceAnimationInterfaceFactoryInterface" :jname "org.allbinary.animation.resource.ResourceAnimationInterfaceFactoryInterface"} jproto))
    this))

    
(set jm_getBasicAnimationInterfaceFactoryInstance (fn jm_getBasicAnimationInterfaceFactoryInstance [this _resource]
    (error (JR/newException "AbstractMethodError" "getBasicAnimationInterfaceFactoryInstance"))))

(set jproto @{:java-type "ResourceAnimationInterfaceFactoryInterface" :java-interfaces [] :jm_getBasicAnimationInterfaceFactoryInstance jm_getBasicAnimationInterfaceFactoryInstance :types_jm_getBasicAnimationInterfaceFactoryInstance_1 ["Any" "String" ]  :jm_getBasicAnimationInterfaceFactoryInstance_1 jm_getBasicAnimationInterfaceFactoryInstance})


