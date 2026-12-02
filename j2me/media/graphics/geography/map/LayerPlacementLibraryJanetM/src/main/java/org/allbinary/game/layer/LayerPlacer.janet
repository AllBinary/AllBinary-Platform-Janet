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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/Enumeration :as Enumeration)
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- LayerInterfaceFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/layer/LayerInterfaceFactory" "jm_getInstance" args))
(defn- EnumerationUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/util/EnumerationUtil" "jm_getInstance" args))
(defn- LayerPlacementTypeFactory/jm_getInstance [& args] (JR/call jfile "./LayerPlacementTypeFactory" "jm_getInstance" args))

# Java class LayerPlacer
(var jproto nil)
(var jnew_2 nil)
(var jm_processList nil)
(var jm_process nil)
(var jm_getPoint nil)

    
(set jnew_2 (fn jnew_2 [_layerInterfaceVisitor _dimension]
    (var this (JR/constructorTable @{:jclass "LayerPlacer" :jname "org.allbinary.game.layer.LayerPlacer" :f_enumerationUtil nil :f_layerInterfaceVisitor nil :f_dimension nil} jproto))
    (put this :f_enumerationUtil (EnumerationUtil/jm_getInstance))
    
    
        (set (this :f_layerInterfaceVisitor) _layerInterfaceVisitor)
        (set (this :f_dimension) _dimension)
    this))
    
(set jm_processList (fn jm_processList [this _list]
        (var _size (JR/invoke _list :jm_size))
        (var _layerPlacementInterface nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _layerPlacementInterface ((_list :f_objectArray) _index))
            (JR/invoke this :jm_process _layerPlacementInterface))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_process (fn jm_process [this _layerPlacementInterface]
        (var _relativePoint (JR/invoke this :jm_getPoint _layerPlacementInterface))
        (var _layerInterfaceFactory (LayerInterfaceFactory/jm_getInstance))
        (var _hashtable (JR/invoke _layerPlacementInterface :jm_getInstance))
        (var _enumeration (JR/invoke _hashtable :jm_keys))
        (var _point nil)
        (var _layerHashtable nil)
        (var _x 0)
        (var _y 0)
        (var _z 0)
        (var _layerInterface nil)
        (do
            (while (JR/invoke (this :f_enumerationUtil) :jm_hasMoreElements _enumeration)
                (do
            (set _point (JR/invoke (this :f_enumerationUtil) :jm_nextElement _enumeration))
            (set _layerHashtable (JR/invoke _hashtable :jm_get _point))
            (set _x (JR/i32 (+ (JR/invoke _point :jm_getX) (JR/invoke _relativePoint :jm_getX))))
            (set _y (JR/i32 (+ (JR/invoke _point :jm_getY) (JR/invoke _relativePoint :jm_getY))))
            (set _z (JR/i32 (+ (JR/invoke _point :jm_getZ) (JR/invoke _relativePoint :jm_getZ))))
            (set _layerInterface (JR/invoke _layerInterfaceFactory :jm_getNexInstance _layerHashtable _x _y _z))
            (JR/invoke (this :f_layerInterfaceVisitor) :jm_visit _layerInterface))))))
    
(set jm_getPoint (fn jm_getPoint [this _layerPlacementInterface]
        (var _pointFactory (PointFactory/jm_getInstance))
        (var _layerPlacementType (JR/invoke _layerPlacementInterface :jm_getLayerType))
        (if (= _layerPlacementType ((LayerPlacementTypeFactory/jm_getInstance) :f_MAP))
            (do
            (var _width (JR/invoke _layerPlacementInterface :jm_getWidth))
            (var _height (JR/invoke _layerPlacementInterface :jm_getHeight))
            (var _x (JR/idiv (JR/i32 (- (JR/invoke (this :f_dimension) :jm_getX) _width)) 2))
            (var _y (JR/idiv (JR/i32 (- (JR/invoke (this :f_dimension) :jm_getY) _height)) 2))
            (break (JR/invoke _pointFactory :jm_createXY _x _y)))
            (if (= _layerPlacementType ((LayerPlacementTypeFactory/jm_getInstance) :f_UP))
            (do
            (var _width (JR/invoke _layerPlacementInterface :jm_getWidth))
            (var _height (JR/invoke _layerPlacementInterface :jm_getHeight))
            (var _x (JR/idiv (JR/i32 (- (JR/invoke (this :f_dimension) :jm_getX) _width)) 2))
            (var _y (JR/i32 (- _height)))
            (break (JR/invoke _pointFactory :jm_createXY _x _y)))
            (do
            (error (JR/newException "Exception" "PlacementType Not Recognized")))))))

(set jproto @{:java-type "LayerPlacer" :java-interfaces [] :jm_processList jm_processList :types_jm_processList_1 ["Any" "BasicArrayList" ]  :jm_processList_1 jm_processList :jm_process jm_process :types_jm_process_1 ["Any" "LayerPlacementInterface" ]  :jm_process_1 jm_process :jm_getPoint jm_getPoint :types_jm_getPoint_1 ["Any" "LayerPlacementInterface" ]  :jm_getPoint_1 jm_getPoint})


