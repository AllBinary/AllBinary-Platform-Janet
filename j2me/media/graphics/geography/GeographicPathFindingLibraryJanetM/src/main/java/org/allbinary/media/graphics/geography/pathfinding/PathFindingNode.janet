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
# package org.allbinary.media.graphics.geography.pathfinding

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [& args] (JR/call jfile "../../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))

# Java class PathFindingNode
(var jproto nil)
(var jnew_2 nil)
(var jm_getParentP nil)
(var jm_setGeographicMapCellPositionP nil)
(var jm_toString nil)

    
(set jnew_2 (fn jnew_2 [_parent _geographicMapCellPosition]
    (var this (table/setproto @{:jclass "PathFindingNode" :f_parent nil :f_geographicMapCellPosition nil} jproto))
    (put this :f_parent ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
    (put this :f_geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (set (this :f_parent) _parent)
        (:jm_setGeographicMapCellPositionP this _geographicMapCellPosition)
        (if (= (this :f_geographicMapCellPosition) (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (error (JR/newException "Exception" "No GeographicMapCellPosition"))))
    this))
    
(set jm_getParentP (fn jm_getParentP [this]
    (label jreturn
        (return jreturn (this :f_parent)))))
    
(set jm_setGeographicMapCellPositionP (fn jm_setGeographicMapCellPositionP [this _geographicMapCellPosition]
        (set (this :f_geographicMapCellPosition) _geographicMapCellPosition)))
    
(set jm_toString (fn jm_toString [this]
    (label jreturn
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (JR/className this))
        (:jm_append _stringBuffer ((CommonLabels/jm_getInstance) :f_COLON_SEP))
        (:jm_append _stringBuffer " Path: ")
        (:jm_append _stringBuffer (:jm_toString (this :f_geographicMapCellPosition)))
        (var _pathFindingNode (:jm_getParentP this))
        (do
            (while (not (nil? _pathFindingNode))
                (do
            (:jm_append _stringBuffer (JR/toString (_pathFindingNode :f_geographicMapCellPosition)))
            (:jm_append _stringBuffer ((CommonSeps/jm_getInstance) :f_SPACE))
            (set _pathFindingNode (:jm_getParentP _pathFindingNode)))))
        (return jreturn (:jm_toString _stringBuffer)))))

(set jproto @{:jm_getParentP jm_getParentP :jm_setGeographicMapCellPositionP jm_setGeographicMapCellPositionP :jm_toString jm_toString})


