# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.behavior.topview

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class TopViewCharacterInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_terrainMove nil)
(var jm_terrainEvent nil)
(var jm_move nil)
(var jm_upp nil)
(var jm_leftp nil)
(var jm_rightp nil)
(var jm_reset nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "TopViewCharacterInterface"} jproto))
    this))

    
(set jm_terrainMove (fn jm_terrainMove [this _geographicMapInterfaceArray _geographicMapCellTypeArray _x _y]
    (error (JR/newException "AbstractMethodError" "terrainMove"))))
    
(set jm_terrainEvent (fn jm_terrainEvent [this _x _y _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition]
    (error (JR/newException "AbstractMethodError" "terrainEvent"))))
    
(set jm_move (fn jm_move [this]
    (error (JR/newException "AbstractMethodError" "move"))))
    
(set jm_upp (fn jm_upp [this]
    (error (JR/newException "AbstractMethodError" "upp"))))
    
(set jm_leftp (fn jm_leftp [this]
    (error (JR/newException "AbstractMethodError" "leftp"))))
    
(set jm_rightp (fn jm_rightp [this]
    (error (JR/newException "AbstractMethodError" "rightp"))))
    
(set jm_reset (fn jm_reset [this]
    (error (JR/newException "AbstractMethodError" "reset"))))

(set jproto @{:jm_terrainMove jm_terrainMove :jm_terrainEvent jm_terrainEvent :jm_move jm_move :jm_upp jm_upp :jm_leftp jm_leftp :jm_rightp jm_rightp :jm_reset jm_reset})


