;; Smart Contract
(define-constant contract-owner tx-sender)
(define-constant err-unauthorized (err u103))
(define-data-var count uint u0)
(define-map records principal { name: (string-ascii 100), registered-at: uint })
(define-read-only (get-record (addr principal)) (map-get? records addr))
(define-public (register (name (string-ascii 100)))
  (begin (map-set records tx-sender { name: name, registered-at: block-height })
         (var-set count (+ (var-get count) u1)) (ok true)))
