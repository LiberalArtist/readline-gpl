#lang racket/base

(require ffi/unsafe)
(provide readline-library)

;; do not require system library for testing
;; https://github.com/racket/readline-gpl/issues/6
(module test racket/base)

(define readline-library (ffi-lib "libreadline" '("8" "7" "6" "5" "4" #f)))
