# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.game.layer.capital

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./Capital :as Capital)

# Java class HudCapital
(var jproto nil)
(var jnew_1 nil)
(var jm_removeMoney nil)
(var jm_getTotalMoney nil)
(var jm_addMoney nil)

    
(set jnew_1 (fn jnew_1 [_moneyGraphic]
    (var this (table/setproto @{:jclass "HudCapital" :f_capitalGraphic nil} jproto))
    
    (JR/superInit this (Capital/jnew_0))
        (set (this :f_capitalGraphic) _moneyGraphic)
    this))
    
(set jm_removeMoney (fn jm_removeMoney [this _points]
        ((get Capital/jproto :jm_removeMoney) this _points)
        (:jm_reduce (this :f_capitalGraphic) _points)))
    
(set jm_getTotalMoney (fn jm_getTotalMoney [this]
    (label jreturn
        (return jreturn (:jm_get (this :f_capitalGraphic))))))
    
(set jm_addMoney (fn jm_addMoney [this _points]
        ((get Capital/jproto :jm_addMoney) this _points)
        (:jm_add (this :f_capitalGraphic) _points)))

(set jproto (table/setproto @{:jm_removeMoney jm_removeMoney :jm_getTotalMoney jm_getTotalMoney :jm_addMoney jm_addMoney} Capital/jproto))


