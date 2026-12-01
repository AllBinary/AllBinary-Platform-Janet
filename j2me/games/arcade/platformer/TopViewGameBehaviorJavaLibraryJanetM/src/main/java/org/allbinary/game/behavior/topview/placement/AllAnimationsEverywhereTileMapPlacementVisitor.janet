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
# package org.allbinary.game.behavior.topview.placement

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./TileMapPlacementVisitor :as TileMapPlacementVisitor)

# Java class AllAnimationsEverywhereTileMapPlacementVisitor
(var jproto nil)
(var jnew_0 nil)
(var jm_visit nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "AllAnimationsEverywhereTileMapPlacementVisitor"} jproto))
    (JR/superInit this (TileMapPlacementVisitor/jnew_0))
    this))

    
(set jm_visit (fn jm_visit [this _lastMap _mapData]
        (var _size (length _mapData))
        (var _size2 (JR/i32 (- (length (_mapData 0)) 7)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (do
                (var _index2 0)
                (while (< _index2 _size2)
                    (do
                (set ((_mapData _index) _index2) 1)
                (set ((_mapData _index) (JR/i32 (+ _index2 1))) 17)
                (set ((_mapData _index) (JR/i32 (+ _index2 2))) 33)
                (set ((_mapData _index) (JR/i32 (+ _index2 3))) 49)
                (set ((_mapData _index) (JR/i32 (+ _index2 4))) 65)
                (set ((_mapData _index) (JR/i32 (+ _index2 5))) 81)
                (set ((_mapData _index) (JR/i32 (+ _index2 6))) 97))
                    (do (set _index2 (JR/i32 (+ _index2 7)))))))
                (do (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:jm_visit jm_visit} TileMapPlacementVisitor/jproto))


