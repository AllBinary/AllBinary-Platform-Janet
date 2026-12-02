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
# package org.allbinary.graphics.paint

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/init/InitInterface :as InitInterface)
(import ../../../../org/allbinary/init/UpdateInterface :as UpdateInterface)
(import ./PaintableInterface :as PaintableInterface)

# Java class InitUpdatePaintableInterface
(var jproto nil)
(var jnew_0 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "InitUpdatePaintableInterface" :jname "org.allbinary.graphics.paint.InitUpdatePaintableInterface"} jproto))
    this))


(set jproto @{:java-type "InitUpdatePaintableInterface" :java-interfaces ["InitInterface" "UpdateInterface" "PaintableInterface" ] })


