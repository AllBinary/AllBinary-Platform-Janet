# Generated Code Do Not Modify
# package org.allbinary.animation

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- PathParser/jm_parsePath [& args] (JR/call jfile "./PathParser" "jm_parsePath" args))
(defn- FixedPoint/jm_getInstance [& args] (JR/call jfile "./FixedPoint" "jm_getInstance" args))

# Java class PolygonRasterizer
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getPixelBuffer nil)
(var jm_fillPolygon nil)
(var jm_main nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PolygonRasterizer"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_getPixelBuffer (fn jm_getPixelBuffer [this _svgPath _pathX _pathY _pixelBuffer _width _height]
    (label jreturn
        (var _pointCount (PathParser/jm_parsePath _svgPath _pathX _pathY (length _pathX)))
        (do
            (var _i 0)
            (while (< _i (length _pixelBuffer))
                (do
            (set (_pixelBuffer _i) 0xFFFFFFFF))
                (do (set _i (JR/i32 (+ _i 1))))))
        (:jm_fillPolygon (jm_getInstance) _pathX _pathY _pointCount _pixelBuffer _width _height 0xFFFF00FF)
        (return jreturn _pixelBuffer))))
    
(set jm_fillPolygon (fn jm_fillPolygon [this _polyX _polyY _numPoints _buffer _width _height _colorRGB]
    (label jreturn
        (if (< _numPoints 3)
            (do
            (return jreturn)))
        (var _fixedPoint (FixedPoint/jm_getInstance))
        (var _x (JR/tagArray "I" (array/new-filled _numPoints 0)))
        (var _y (JR/tagArray "I" (array/new-filled _numPoints 0)))
        (var _minY _height)
        (var _maxY 0)
        (do
            (var _i 0)
            (while (< _i _numPoints)
                (do
            (set (_x _i) (:jm_toInt _fixedPoint (_polyX _i)))
            (set (_y _i) (:jm_toInt _fixedPoint (_polyY _i)))
            (if (< (_y _i) _minY)
                (do
                (set _minY (_y _i))))
            (if (> (_y _i) _maxY)
                (do
                (set _maxY (_y _i)))))
                (do (set _i (JR/i32 (+ _i 1))))))
        (if (< _minY 0)
            (do
            (set _minY 0)))
        (if (>= _maxY _height)
            (do
            (set _maxY (JR/i32 (- _height 1)))))
        (var _scanlineX (JR/tagArray "I" (array/new-filled _numPoints 0)))
        (do
            (var _scanY _minY)
            (while (<= _scanY _maxY)
                (do
            (var _intersectCount 0)
            (do
                (var _i 0)
                (while (< _i _numPoints)
                    (do
                (var _next (% (JR/i32 (+ _i 1)) _numPoints))
                (var _x1 (_x _i))
                (var _y1 (_y _i))
                (var _x2 (_x _next))
                (var _y2 (_y _next))
                (if (or (and (< _y1 _scanY) (>= _y2 _scanY)) (and (< _y2 _scanY) (>= _y1 _scanY)))
                    (do
                    (if (not= _y2 _y1)
                        (do
                        (var _interX (JR/i32 (+ _x1 (JR/idiv (JR/i32 (* (JR/i32 (- _scanY _y1)) (JR/i32 (- _x2 _x1)))) (JR/i32 (- _y2 _y1))))))
                        (set (_scanlineX (do (def jold _intersectCount) (set _intersectCount (JR/i32 (+ _intersectCount 1))) jold)) _interX))))))
                    (do (set _i (JR/i32 (+ _i 1))))))
            (do
                (var _i 0)
                (while (< _i (JR/i32 (- _intersectCount 1)))
                    (do
                (do
                    (var _j (JR/i32 (+ _i 1)))
                    (while (< _j _intersectCount)
                        (do
                    (if (> (_scanlineX _i) (_scanlineX _j))
                        (do
                        (var _temp (_scanlineX _i))
                        (set (_scanlineX _i) (_scanlineX _j))
                        (set (_scanlineX _j) _temp))))
                        (do (set _j (JR/i32 (+ _j 1)))))))
                    (do (set _i (JR/i32 (+ _i 1))))))
            (do
                (var _i 0)
                (var jbreak false)
                (while (and (not jbreak) (< _i _intersectCount))
                    (label jcontinue
                (if (>= (JR/i32 (+ _i 1)) _intersectCount)
                    (do
                    (do (set jbreak true) (return jcontinue))))
                (var _startX (_scanlineX _i))
                (var _endX (_scanlineX (JR/i32 (+ _i 1))))
                (if (< _startX 0)
                    (do
                    (set _startX 0)))
                (if (>= _endX _width)
                    (do
                    (set _endX (JR/i32 (- _width 1)))))
                (var _rowOffset (JR/i32 (* _scanY _width)))
                (do
                    (var _pixelX _startX)
                    (while (<= _pixelX _endX)
                        (do
                    (set (_buffer (JR/i32 (+ _rowOffset _pixelX))) _colorRGB))
                        (do (set _pixelX (JR/i32 (+ _pixelX 1)))))))
                    (unless jbreak (set _i (JR/i32 (+ _i 2)))))))
                (do (set _scanY (JR/i32 (+ _scanY 1)))))))))
    
(set jm_main (fn jm_main [this _args]
        (var _width 100)
        (var _height 100)
        (var _pathX (JR/tagArray "I" (array/new-filled 200 0)))
        (var _pathY (JR/tagArray "I" (array/new-filled 200 0)))
        (var _pixelBuffer (JR/tagArray "I" (array/new-filled (JR/i32 (* _width _height)) 0)))
        (var _svgPath "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z")
        (:jm_getPixelBuffer (jm_getInstance) _svgPath _pathX _pathY _pixelBuffer _width _height)))

(set jproto @{:jm_getPixelBuffer jm_getPixelBuffer :jm_fillPolygon jm_fillPolygon :jm_main jm_main})


