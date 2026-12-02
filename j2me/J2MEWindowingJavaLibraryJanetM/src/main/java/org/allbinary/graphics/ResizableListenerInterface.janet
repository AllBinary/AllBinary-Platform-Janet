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
# package org.allbinary.graphics

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class ResizableListenerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_onResizable nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ResizableListenerInterface" :jname "org.allbinary.graphics.ResizableListenerInterface"} jproto))
    this))

    
(set jm_onResizable (fn jm_onResizable [this _isResizable]
    (error (JR/newException "AbstractMethodError" "onResizable"))))

(set jproto @{:java-type "ResizableListenerInterface" :java-interfaces [] :jm_onResizable jm_onResizable :jm_onResizable_1 jm_onResizable})


