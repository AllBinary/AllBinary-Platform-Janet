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
# package org.allbinary.media.graphics.geography.map.racetrack

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(import ../../../../../../../java/lang/System :as System)

# Java class RaceTracksPathPrinter
(var jproto nil)
(var jnew_0 nil)
(var jm_printPath nil)
(var jm_printPaths nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RaceTracksPathPrinter"} jproto))
    this))

    
(set jm_printPath (fn jm_printPath [this _list]
        (var _size (:jm_size _list))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (var _anyType (:jm_get _list _index))
            (PreLogUtil/jm_put (:jm_toString (:jm_append (:jm_append (:jm_append (StringMaker/jnew_0) "pathList.add(cellPositionFactory.getInstance") (JR/toString _anyType)) ");")) this "printPath"))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_printPaths (fn jm_printPaths [this _list]
        (var _size (:jm_size _list))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (print (:jm_toString (:jm_append (:jm_appendint (:jm_append (StringMaker/jnew_0) " Path ") _index) ((CommonLabels/jm_getInstance) :f_COLON_SEP))))
            (:jm_printPath this (:jm_get _list _index)))
                (do (set _index (JR/i32 (+ _index 1))))))))

(set jproto @{:jm_printPath jm_printPath :jm_printPaths jm_printPaths})


