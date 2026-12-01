# Generated Code Do Not Modify
# package org.allbinary.animation

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- FixedPoint/jm_getInstance [& args] (JR/call jfile "./FixedPoint" "jm_getInstance" args))

# Java class PGUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_flattenCubicBezier nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PGUtil"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_flattenCubicBezier (fn jm_flattenCubicBezier [this _x0 _y0 _x1 _y1 _x2 _y2 _x3 _y3 _outX _outY _count _maxPoints]
        (var _fixedPoint (FixedPoint/jm_getInstance))
        (var _steps 10)
        (do
            (var _i 1)
            (while (<= _i _steps)
                (do
            (var _t (:jm_div _fixedPoint (:jm_toFixed _fixedPoint _i) (:jm_toFixed _fixedPoint _steps)))
            (var _mt (JR/i32 (- (_fixedPoint :f_ONE) _t)))
            (var _mt3 (:jm_mul _fixedPoint (:jm_mul _fixedPoint _mt _mt) _mt))
            (var _mt2t3 (JR/i32 (* 3 (:jm_mul _fixedPoint (:jm_mul _fixedPoint _mt _mt) _t))))
            (var _mtt23 (JR/i32 (* 3 (:jm_mul _fixedPoint (:jm_mul _fixedPoint _mt _t) _t))))
            (var _t3 (:jm_mul _fixedPoint (:jm_mul _fixedPoint _t _t) _t))
            (var _x (JR/i32 (+ (JR/i32 (+ (JR/i32 (+ (:jm_mul _fixedPoint _mt3 _x0) (:jm_mul _fixedPoint _mt2t3 _x1))) (:jm_mul _fixedPoint _mtt23 _x2))) (:jm_mul _fixedPoint _t3 _x3))))
            (var _y (JR/i32 (+ (JR/i32 (+ (JR/i32 (+ (:jm_mul _fixedPoint _mt3 _y0) (:jm_mul _fixedPoint _mt2t3 _y1))) (:jm_mul _fixedPoint _mtt23 _y2))) (:jm_mul _fixedPoint _t3 _y3))))
            (if (< (_count 0) _maxPoints)
                (do
                (set (_outX (_count 0)) _x)
                (set (_outY (_count 0)) _y)
                (set (_count 0) (JR/i32 (+ (_count 0) 1))))))
                (do (set _i (JR/i32 (+ _i 1))))))))

(set jproto @{:jm_flattenCubicBezier jm_flattenCubicBezier})


