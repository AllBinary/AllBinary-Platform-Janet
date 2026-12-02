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
# package org.allbinary.graphics.form

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./ItemPaintable :as ItemPaintable)

# Java class ItemPaintableFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getInstanceItemPaintable nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ItemPaintableFactory" :jname "org.allbinary.graphics.form.ItemPaintableFactory"} jproto))
    (JR/initReceiver this ItemPaintable/jproto ItemPaintable/jnew_0)
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_getInstanceItemPaintable (fn jm_getInstanceItemPaintable [this _paintableForm]
        (jstatic_instance)))

(set jproto (table/setproto @{:java-type "ItemPaintableFactory" :java-interfaces [] :jm_getInstanceItemPaintable jm_getInstanceItemPaintable :types_jm_getInstanceItemPaintable_1 ["Any" "PaintableForm" ]  :jm_getInstanceItemPaintable_1 jm_getInstanceItemPaintable} ItemPaintable/jproto))


