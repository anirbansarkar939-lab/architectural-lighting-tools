;;; ==========================================================================
;;; ARCHITECTURAL LIGHTING LEGEND & FIXTURE TAG GENERATOR (LIGHTSTD / LEGENDGEN)
;;; Compatible with BricsCAD & AutoCAD
;;; License: MIT
;;; ==========================================================================

(defun c:LIGHTTAG (/ pt tag desc cct cri)
  (setq pt (getpoint "\nSelect luminaire insertion point: "))
  (if pt
    (progn
      (setq tag  (getstring "\nEnter Fixture Code (e.g., L1, D-EMG): "))
      (setq desc (getstring T "\nEnter Luminaire Type (e.g., Recessed Downlight): "))
      (setq cct  (getstring "\nEnter CCT (e.g., 3000K / 4000K): "))
      (setq cri  (getstring "\nEnter CRI (e.g., >90): "))
      (command "_.TEXT" "_J" "_MC" pt 150.0 0.0
               (strcat tag " | " desc " | " cct " | CRI " cri))
      (princ (strcat "\nPlaced lighting tag: " tag))
    )
  )
  (princ)
)

(defun c:LEGENDNOTE (/ pt)
  (setq pt (getpoint "\nSelect top-left point for Control Suffix Legend: "))
  (if pt
    (progn
      (command "_.MTEXT" pt "_W" 4500.0
               "CONTROL & EMERGENCY SUFFIXES:"
               "D   - DALI Dimmable Driver"
               "EMG - Self-Contained Emergency (3-Hr Backup)"
               "D-EMG - DALI Dimmable + Emergency Function"
               "UGR < 19 - Low-Glare Optical Compliance"
               "")
      (princ "\nInserted standard lighting legend notes.")
    )
  )
  (princ)
)

(princ "\nArchitectural Lighting Tools loaded. Commands: LIGHTTAG, LEGENDNOTE\n")
(princ)
