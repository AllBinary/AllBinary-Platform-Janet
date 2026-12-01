# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.input.form

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class PlayersSingletonFactory
(var jproto nil)
(var jcell_total :jnone)
(var jstatic_total nil)
(var jsetstatic_total nil)
(var jnew_0 nil)

(set jstatic_total (fn jstatic_total []
  (when (= jcell_total :jnone) (set jcell_total 0))
  jcell_total))
(set jsetstatic_total (fn jsetstatic_total [value] (set jcell_total value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PlayersSingletonFactory"} jproto))
    this))


(set jproto @{})


