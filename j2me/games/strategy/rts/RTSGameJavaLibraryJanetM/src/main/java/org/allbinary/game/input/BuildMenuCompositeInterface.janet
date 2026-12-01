# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.input

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class BuildMenuCompositeInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getCurrentScrollSelectionForm nil)
(var jm_setCurrentScrollSelectionForm nil)
(var jm_getBuildingScrollSelectionForm nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "BuildMenuCompositeInterface"} jproto))
    this))

    
(set jm_getCurrentScrollSelectionForm (fn jm_getCurrentScrollSelectionForm [this]
    (error (JR/newException "AbstractMethodError" "getCurrentScrollSelectionForm"))))
    
(set jm_setCurrentScrollSelectionForm (fn jm_setCurrentScrollSelectionForm [this _currentScrollSelectionForm]
    (error (JR/newException "AbstractMethodError" "setCurrentScrollSelectionForm"))))
    
(set jm_getBuildingScrollSelectionForm (fn jm_getBuildingScrollSelectionForm [this]
    (error (JR/newException "AbstractMethodError" "getBuildingScrollSelectionForm"))))

(set jproto @{:jm_getCurrentScrollSelectionForm jm_getCurrentScrollSelectionForm :jm_setCurrentScrollSelectionForm jm_setCurrentScrollSelectionForm :jm_getBuildingScrollSelectionForm jm_getBuildingScrollSelectionForm})


