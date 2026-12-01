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
(defn- MyRandomFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/game/rand/MyRandomFactory" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ./TileMapPlacementVisitor :as TileMapPlacementVisitor)

# Java class PropsTileMapPlacementVisitor
(var jproto nil)
(var jnew_0 nil)
(var jm_visit nil)
(var jm_visit2 nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PropsTileMapPlacementVisitor" :f_logUtil nil :f_randomFactory nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_randomFactory (MyRandomFactory/jm_getInstance))
    (JR/superInit this (TileMapPlacementVisitor/jnew_0))
    this))

    
(set jm_visit (fn jm_visit [this _lastMap _mapData]
        (var _layerIndex 0)
        (var _tileLayer (:jm_getLayer _lastMap _layerIndex))
        (var _mapArray (:jm_getMapArray _tileLayer))
        (var _size (length _mapData))
        (var _size2 (length (_mapData 0)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (do
                (var _index2 0)
                (while (< _index2 _size2)
                    (do
                (if (= ((_mapArray _index) _index2) 14)
                    (do
                    nil)
                    (do
                    (:jm_visit2 this _mapArray _mapData _index _index2)))
                (if (= (% _index 7) 0)
                    (do
                    (if (= ((_mapArray _index) _index2) 19)
                        (do
                        (var _randomInt (:jm_getAbsoluteNextIntAllowZero (this :f_randomFactory) 3))
                        (if (= _randomInt 0)
                            (do
                            (set ((_mapData _index) _index2) 1))
                            (if (= _randomInt 1)
                            (do
                            (set ((_mapData _index) _index2) 81))
                            (if (= _randomInt 2)
                            (do
                            (set ((_mapData _index) _index2) 97))))))
                        (if (= ((_mapArray _index) _index2) 17)
                        (do
                        (var _randomInt (:jm_getAbsoluteNextIntAllowZero (this :f_randomFactory) 3))
                        (if (= _randomInt 0)
                            (do
                            (set ((_mapData _index) _index2) 17))
                            (if (= _randomInt 1)
                            (do
                            (set ((_mapData _index) _index2) 81))
                            (if (= _randomInt 2)
                            (do
                            (set ((_mapData _index) _index2) 97))))))))))
                (if (= (% _index2 7) 0)
                    (do
                    (if (= ((_mapArray _index) _index2) 34)
                        (do
                        (var _randomInt (:jm_getAbsoluteNextIntAllowZero (this :f_randomFactory) 4))
                        (if (= _randomInt 0)
                            (do
                            (set ((_mapData _index) _index2) 33))
                            (if (= _randomInt 1)
                            (do
                            (set ((_mapData _index) _index2) 65))
                            (if (= _randomInt 2)
                            (do
                            (set ((_mapData _index) _index2) 81))
                            (if (= _randomInt 3)
                            (do
                            (set ((_mapData _index) _index2) 97)))))))))))
                    (do (set _index2 (JR/i32 (+ _index2 1)))))))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_visit2 (fn jm_visit2 [this _mapArray _mapData _index _index2]
    (label jreturn
        (var _commonStrings (CommonStrings/jm_getInstance))
        (var _countX 0)
        (var _countY 0)
        (var _index3 (JR/i32 (- _index 1)))
        (do
            (var _index4 (JR/i32 (- _index2 1)))
            (while (> _index4 0)
                (do
            (set _index3 (JR/i32 (- _index3 1)))
            (if (or (< _index3 0) (< _index4 0))
                (do
                (return jreturn)))
            (if (or (not= ((_mapArray _index3) _index4) 14) (not= ((_mapData _index3) _index4) 0))
                (do
                (if (and (> _countX 10) (> _countY 10))
                    (do
                    (do
                        (var _index5 (JR/i32 (+ _index3 1)))
                        (while (< _index5 (JR/i32 (- _index 1)))
                            (do
                        (do
                            (var _index6 (JR/i32 (+ _index4 1)))
                            (while (< _index6 (JR/i32 (- _index2 1)))
                                (do
                            (if (or (not= ((_mapArray _index5) _index6) 14) (not= ((_mapData _index5) _index6) 0))
                                (do
                                (return jreturn))))
                                (do (set _index6 (JR/i32 (+ _index6 1)))))))
                            (do (set _index5 (JR/i32 (+ _index5 1))))))
                    (var _x (JR/i32 (- _index (JR/idiv _countX 2))))
                    (var _y (JR/i32 (- _index2 (JR/idiv _countY 2))))
                    (if (and (and (and (>= _x 0) (>= _y 0)) (< _x (length _mapData))) (< _y (length (_mapData 0))))
                        (do
                        nil))))
                (return jreturn)))
            (set _countY (JR/i32 (+ _countY 1)))
            (set _countX (JR/i32 (+ _countX 1))))
                (do (set _index4 (JR/i32 (- _index4 1)))))))))

(set jproto (table/setproto @{:jm_visit jm_visit :jm_visit2 jm_visit2} TileMapPlacementVisitor/jproto))


