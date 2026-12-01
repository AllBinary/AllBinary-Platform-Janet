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

# Java class Capital
(var jproto nil)
(var jnew_0 nil)
(var jm_getTotalMoney nil)
(var jm_removeMoney nil)
(var jm_addMoney nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "Capital" :f_value 0} jproto))
    
    this))
    
(set jm_getTotalMoney (fn jm_getTotalMoney [this]
    (label jreturn
        (return jreturn (this :f_value)))))
    
(set jm_removeMoney (fn jm_removeMoney [this _points]
        (set (this :f_value) (JR/i32 (- (this :f_value) _points)))))
    
(set jm_addMoney (fn jm_addMoney [this _points]
        (set (this :f_value) (JR/i32 (+ (this :f_value) _points)))))

(set jproto @{:jm_getTotalMoney jm_getTotalMoney :jm_removeMoney jm_removeMoney :jm_addMoney jm_addMoney})


