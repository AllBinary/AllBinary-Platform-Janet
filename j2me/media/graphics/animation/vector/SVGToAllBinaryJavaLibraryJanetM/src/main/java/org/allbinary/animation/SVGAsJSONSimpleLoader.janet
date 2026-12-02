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
# package org.allbinary.animation

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GraphicsStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/graphics/GraphicsStrings" "jm_getInstance" args))
(defn- PrimitiveIntUtil/jm_getTwoDimensionalArrayInstance [& args] (JR/call jfile "../../../org/allbinary/logic/math/PrimitiveIntUtil" "jm_getTwoDimensionalArrayInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- PositionStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/math/PositionStrings" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- JSONObject/jnew_1 [& args] (JR/call jfile "../../../org/json/me/JSONObject" "jnew_1" args))
(import ../../../java/lang/System :as System)
(import ../../../java/lang/Double :as Double)
(import ../../../java/lang/Math :as Math)
(defn- ShapeTypeFactory/jm_getInstance [& args] (JR/call jfile "./ShapeTypeFactory" "jm_getInstance" args))

# Java class SVGAsJSONSimpleLoader
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_load nil)
(var jm_addShapes nil)
(var jm_addShape nil)
(var jm_addLine nil)
(var jm_addCircle nil)
(var jm_addRectangle nil)
(var jm_addPoint nil)
(var jm_addSeparator nil)
(var jm_readInt_2 nil)
(var jm_readInt_3 nil)
(var jm_toInt nil)
(var jm_asObject nil)
(var jm_toPoints nil)
(var jm_main nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "SVGAsJSONSimpleLoader" :f_graphicsStrings nil :f_shapeTypeFactory nil :f_KEY_SVG nil :f_KEY_X1 nil :f_KEY_Y1 nil :f_KEY_X2 nil :f_KEY_Y2 nil :f_KEY_CX nil :f_KEY_CY nil :f_KEY_R nil :f_KEY_X nil :f_KEY_Y nil :f_ERROR_PARSE_SVG_JSON nil :f_ERROR_MISSING_KEY_PREFIX nil :f_ERROR_INVALID_NUMBER_PREFIX nil :f_ERROR_EXPECTED_OBJECT_PREFIX nil :f_EMPTY_POINTS nil :f_SHAPE_SEPARATOR nil :f_CIRCLE_SEGMENTS 0} jproto))
    (put this :f_graphicsStrings (GraphicsStrings/jm_getInstance))
    (put this :f_shapeTypeFactory (ShapeTypeFactory/jm_getInstance))
    (put this :f_KEY_SVG "svg")
    (put this :f_KEY_X1 "x1")
    (put this :f_KEY_Y1 "y1")
    (put this :f_KEY_X2 "x2")
    (put this :f_KEY_Y2 "y2")
    (put this :f_KEY_CX "cx")
    (put this :f_KEY_CY "cy")
    (put this :f_KEY_R "r")
    (put this :f_KEY_X ((PositionStrings/jm_getInstance) :f_X))
    (put this :f_KEY_Y ((PositionStrings/jm_getInstance) :f_Y))
    (put this :f_ERROR_PARSE_SVG_JSON "Unable to parse SVG JSON")
    (put this :f_ERROR_MISSING_KEY_PREFIX "Missing key: ")
    (put this :f_ERROR_INVALID_NUMBER_PREFIX "Invalid number for key: ")
    (put this :f_ERROR_EXPECTED_OBJECT_PREFIX "Expected object for: ")
    (put this :f_EMPTY_POINTS (PrimitiveIntUtil/jm_getTwoDimensionalArrayInstance))
    (put this :f_SHAPE_SEPARATOR @[1000 1000])
    (put this :f_CIRCLE_SEGMENTS 16)
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_load (fn jm_load [this _svgAsJson]
    (label jreturn
        (if (nil? _svgAsJson)
            (do
            (return jreturn (this :f_EMPTY_POINTS))))
        (try
            (do
            (var _root (JSONObject/jnew_1 _svgAsJson))
            (var _svgValue (:jm_opt _root (this :f_KEY_SVG)))
            (var _svg (if (nil? _svgValue) _root (:jm_asObject this _svgValue (this :f_KEY_SVG))))
            (var _pointVector (BasicArrayListD/jnew_0))
            (var _objectArray (:jm_keysAsArray _svg))
            (var _size (length _objectArray))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (var _key (_objectArray _index))
                (var _value (:jm_opt _svg _key))
                (if (= ((this :f_shapeTypeFactory) :f_KEY_LINE) _key)
                    (do
                    (:jm_addShapes this _pointVector _value ((this :f_shapeTypeFactory) :f_LINE)))
                    (if (:jm_equals (this :f_shapeTypeFactory) _key)
                    (do
                    (:jm_addShapes this _pointVector _value ((this :f_shapeTypeFactory) :f_CIRCLE)))
                    (if (or (= ((this :f_shapeTypeFactory) :f_KEY_RECT) _key) (= ((this :f_shapeTypeFactory) :f_KEY_RECTANGLE) _key))
                    (do
                    (:jm_addShapes this _pointVector _value ((this :f_shapeTypeFactory) :f_RECTANGLE)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (return jreturn (:jm_toPoints this _pointVector)))
            ([_e] (do
            (error (JR/newException "IllegalArgumentException" (this :f_ERROR_PARSE_SVG_JSON) _e))))))))
    
(set jm_addShapes (fn jm_addShapes [this _pointVector _value _shapeType]
        (if (= (JR/className _value) "JSONArray")
            (do
            (var _array _value)
            (var _size (:jm_length _array))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (:jm_addShape this _pointVector (:jm_opt _array _index) _shapeType))
                    (do (set _index (JR/i32 (+ _index 1)))))))
            (do
            (:jm_addShape this _pointVector _value _shapeType)))))
    
(set jm_addShape (fn jm_addShape [this _pointVector _value _shapeType]
        (var _shape (:jm_asObject this _value (:jm_getName _shapeType)))
        (if (= _shapeType ((this :f_shapeTypeFactory) :f_LINE))
            (do
            (:jm_addLine this _pointVector _shape))
            (if (= _shapeType ((this :f_shapeTypeFactory) :f_CIRCLE))
            (do
            (:jm_addCircle this _pointVector _shape))
            (do
            (:jm_addRectangle this _pointVector _shape))))))
    
(set jm_addLine (fn jm_addLine [this _pointVector _line]
        (:jm_addPoint this _pointVector (:jm_readInt_2 this _line (this :f_KEY_X1)) (:jm_readInt_2 this _line (this :f_KEY_Y1)))
        (:jm_addPoint this _pointVector (:jm_readInt_2 this _line (this :f_KEY_X2)) (:jm_readInt_2 this _line (this :f_KEY_Y2)))
        (:jm_addSeparator this _pointVector)))
    
(set jm_addCircle (fn jm_addCircle [this _pointVector _circle]
        (var _cx (:jm_readInt_2 this _circle (this :f_KEY_CX)))
        (var _cy (:jm_readInt_2 this _circle (this :f_KEY_CY)))
        (var _radius (:jm_readInt_2 this _circle (this :f_KEY_R)))
        (do
            (var _index 0)
            (while (<= _index (this :f_CIRCLE_SEGMENTS))
                (do
            (var _angle (JR/idiv (JR/i32 (* (* (Math/jstatic_PI) 2.0) _index)) (this :f_CIRCLE_SEGMENTS)))
            (var _x (math/round (+ _cx (* (math/cos _angle) _radius))))
            (var _y (math/round (+ _cy (* (math/sin _angle) _radius))))
            (:jm_addPoint this _pointVector _x _y))
                (do (set _index (JR/i32 (+ _index 1))))))
        (:jm_addSeparator this _pointVector)))
    
(set jm_addRectangle (fn jm_addRectangle [this _pointVector _rectangle]
        (var _x (:jm_readInt_3 this _rectangle (this :f_KEY_X) 0))
        (var _y (:jm_readInt_3 this _rectangle (this :f_KEY_Y) 0))
        (var _width (:jm_readInt_2 this _rectangle ((this :f_graphicsStrings) :f_WIDTH)))
        (var _height (:jm_readInt_2 this _rectangle ((this :f_graphicsStrings) :f_HEIGHT)))
        (:jm_addPoint this _pointVector _x _y)
        (:jm_addPoint this _pointVector (JR/i32 (+ _x _width)) _y)
        (:jm_addPoint this _pointVector (JR/i32 (+ _x _width)) (JR/i32 (+ _y _height)))
        (:jm_addPoint this _pointVector _x (JR/i32 (+ _y _height)))
        (:jm_addPoint this _pointVector _x _y)
        (:jm_addSeparator this _pointVector)))
    
(set jm_addPoint (fn jm_addPoint [this _pointVector _x _y]
        (:jm_add _pointVector @[_x _y])))
    
(set jm_addSeparator (fn jm_addSeparator [this _pointVector]
        (:jm_add _pointVector @[((this :f_SHAPE_SEPARATOR) 0) ((this :f_SHAPE_SEPARATOR) 1)])))
    
(set jm_readInt_2 (fn jm_readInt_2 [this _anyType _key]
    (label jreturn
        (var _value (:jm_get _anyType _key))
        (if (nil? _value)
            (do
            (error (JR/newException "IllegalArgumentException" (string (this :f_ERROR_MISSING_KEY_PREFIX) _key)))))
        (return jreturn (:jm_toInt this _value _key)))))
    
(set jm_readInt_3 (fn jm_readInt_3 [this _anyType _key _defaultValue]
    (label jreturn
        (try
            (do
            (if (:jm_has _anyType _key)
                (do
                (var _value (:jm_get _anyType _key))
                (return jreturn (:jm_toInt this _value _key)))))
            ([_e] (do
            (JR/className _e))))
        (return jreturn _defaultValue))))
    
(set jm_toInt (fn jm_toInt [this _value _key]
    (label jreturn
        (if (= (JR/className _value) "Number")
            (do
            (return jreturn (math/round (:jm_doubleValue _value)))))
        (if (= (JR/className _value) "String")
            (do
            (return jreturn (math/round (Double/jm_parseDouble _value)))))
        (error (JR/newException "IllegalArgumentException" (string (this :f_ERROR_INVALID_NUMBER_PREFIX) _key))))))
    
(set jm_asObject (fn jm_asObject [this _value _name]
    (label jreturn
        (if (= (JR/className _value) "JSONObject")
            (do
            (return jreturn _value)))
        (error (JR/newException "IllegalArgumentException" (string (this :f_ERROR_EXPECTED_OBJECT_PREFIX) _name))))))
    
(set jm_toPoints (fn jm_toPoints [this _pointVector]
    (label jreturn
        (if (= (:jm_size _pointVector) 0)
            (do
            (return jreturn (this :f_EMPTY_POINTS))))
        (var _points (seq [jindex1 :range [0 (:jm_size _pointVector)]] (array/new-filled 2 0)))
        (do
            (var _index 0)
            (while (< _index (:jm_size _pointVector))
                (do
            (var _point (:jm_get _pointVector _index))
            (set (_points _index) _point))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn _points))))
    
(set jm_main (fn jm_main [_args]
        (var _svgAsJson (string (string (string (string (string (string (string (string (string "{\"svg\": {\n" "    \"rect\": {\n") "        \"width\": 20,\n") "        \"fill\": \"#008c00\",\n") "        \"height\": 20\n") "    },\n") "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n") "    \"width\": 20,\n") "    \"height\": 20\n") "}}\n"))
        (var _points (:jm_load (jm_getInstance) _svgAsJson))
        (var _stringBuilder (StringMaker/jnew_0))
        (var _size (length _points))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (var _size2 (length (_points _index)))
            (do
                (var _index2 0)
                (while (< _index2 _size2)
                    (do
                (:jm_appendint _stringBuilder ((_points _index) _index2))
                (:jm_append _stringBuilder ((CommonSeps/jm_getInstance) :f_COMMA)))
                    (do (set _index2 (JR/i32 (+ _index2 1)))))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (print (:jm_toString _stringBuilder))))

(set jproto @{:jm_load jm_load :jm_addShapes jm_addShapes :jm_addShape jm_addShape :jm_addLine jm_addLine :jm_addCircle jm_addCircle :jm_addRectangle jm_addRectangle :jm_addPoint jm_addPoint :jm_addSeparator jm_addSeparator :jm_readInt_2 jm_readInt_2 :jm_readInt_3 jm_readInt_3 :jm_toInt jm_toInt :jm_asObject jm_asObject :jm_toPoints jm_toPoints})


