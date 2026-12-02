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
(import ./ItemIndexDx :as ItemIndexDx)

# Java class TempHorizontalItemIndexDx
(var jproto nil)
(var jnew_1 nil)
(var jm_getDx nil)

    
(set jnew_1 (fn jnew_1 [_scrollCurrentSelectionForm]
    (var this (JR/constructorTable @{:jclass "TempHorizontalItemIndexDx" :jname "org.allbinary.graphics.form.TempHorizontalItemIndexDx" :f_scrollCurrentSelectionForm nil} jproto))
    (JR/initReceiver this ItemIndexDx/jproto ItemIndexDx/jnew_0)
    
        (set (this :f_scrollCurrentSelectionForm) _scrollCurrentSelectionForm)
    this))
    
(set jm_getDx (fn jm_getDx [this _index _item _dx _dy]
        (JR/invoke (this :f_scrollCurrentSelectionForm) :jm_getXTempHorizontalForm _index _item _dx _dy)))

(set jproto (table/setproto @{:java-type "TempHorizontalItemIndexDx" :java-interfaces [] :jm_getDx jm_getDx :types_jm_getDx_4 ["Any" "INT" "ABCustomItem" "INT" "INT" ]  :jm_getDx_4 jm_getDx} ItemIndexDx/jproto))


