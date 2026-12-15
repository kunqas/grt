;;; grt — crate sources pinned in Cargo.lock
;;; Copyright © 2026 kunqa <kunqa@disroot.org>

;;; This file is part of grt.

;;; grt is free software: you can redistribute it and/or modify it
;;; under the terms of the GNU General Public License as published by
;;; the Free Software Foundation, either version 3 of the License, or
;;; (at your option) any later version.

;;; GENERATED FILE — do not edit by hand.  Regenerate with:
;;;   guix import crate -f Cargo.lock grt
;;; Cargo builds with --offline inside the Guix sandbox, so every crate
;;; from Cargo.lock has to be declared here as an input of `grt'.

(define-module (grt packages crates)
  #:use-module (guix download)
  #:use-module (guix build-system cargo)
  #:export (lookup-grt-inputs))

(define rust-ab-glyph-0.2.33
  (crate-source "ab_glyph" "0.2.33"
                "1sgz5gzsfn1n35f5adxby2kc79mw7dn2xazadxzcvf0yp1hsv5xi"))

(define rust-ab-glyph-rasterizer-0.1.10
  (crate-source "ab_glyph_rasterizer" "0.1.10"
                "065n6bj7kqk6f12336lm87fqmvf4lxg7rkg2j56nix228jmgnvrn"))

(define rust-accesskit-0.25.2
  (crate-source "accesskit" "0.25.2"
                "1gjin3fwx41nyp84x5y88lwzvwnr92yx5llyqxl5bzf550fkv22f"))

(define rust-accesskit-atspi-common-0.21.2
  (crate-source "accesskit_atspi_common" "0.21.2"
                "02mv9rkp3jsrgq8knzskw05c1mj38qkwbkrfkmwn59jf9yfiin29"))

(define rust-accesskit-consumer-0.39.3
  (crate-source "accesskit_consumer" "0.39.3"
                "0gd4zkqgk1y93skadxmqrv1wifm384g3mai7rxn2bg5yyzvlrhnk"))

(define rust-accesskit-ios-0.3.0
  (crate-source "accesskit_ios" "0.3.0"
                "13vi3qks09zzhbpn1mq15sib5yzd4lhrj6vd43js3pcmzmf2r2ql"))

(define rust-accesskit-macos-0.27.3
  (crate-source "accesskit_macos" "0.27.3"
                "1s3hzbqr6x6bbklx69ldbhsbyyvsq9ik9sx1mr1j3z4hx2g62f8v"))

(define rust-accesskit-unix-0.24.2
  (crate-source "accesskit_unix" "0.24.2"
                "03h62xa796xyjgdcrjm62dmrffxgijf6il0faj05fjaz71160c7k"))

(define rust-accesskit-windows-0.35.3
  (crate-source "accesskit_windows" "0.35.3"
                "0b518hpk2bs2czcs33zldy4i081hqy0piybkjh1gd7830jyqvx1c"))

(define rust-accesskit-winit-0.34.3
  (crate-source "accesskit_winit" "0.34.3"
                "0r29sxs6296fqpprgm1gx5gsadqbcsm9ql48lx8mky0j8wry0h0g"))

(define rust-adler2-2.0.1
  (crate-source "adler2" "2.0.1"
                "1ymy18s9hs7ya1pjc9864l30wk8p2qfqdi7mhhcc5nfakxbij09j"))

(define rust-ahash-0.8.17
  (crate-source "ahash" "0.8.17"
                "0q4qj04c25239chnd63x078y7q8lmi25zlksav76kf2xxf8jwazf"))

(define rust-allocator-api2-0.2.22
  (crate-source "allocator-api2" "0.2.22"
                "05504n260ykbrm1ppwp4n26facx4ifs7x2vpvp6b29z8ybd15cjp"))

(define rust-android-activity-0.6.1
  (crate-source "android-activity" "0.6.1"
                "1k8v4mw8kijvmjmqwr05cjvk2arklx2968bjjpa5szc5aaq1nahg"))

(define rust-android-properties-0.2.2
  (crate-source "android-properties" "0.2.2"
                "016slvg269c0y120p9qd8vdfqa2jbw4j0g18gfw6p3ain44v4zpw"))

(define rust-android-system-properties-0.1.7
  (crate-source "android_system_properties" "0.1.7"
                "03sdp7zl3i4v00mrqk6k6h64vahc30iivvrwknwg87qchs5xsk90"))

(define rust-arboard-3.7.0
  (crate-source "arboard" "3.7.0"
                "05vr0gvk5fgs6xqf38c6b7mvpa3xdpy594lplmb8fb1ic8z5bfdf"))

(define rust-arrayref-0.3.9
  (crate-source "arrayref" "0.3.9"
                "1jzyp0nvp10dmahaq9a2rnxqdd5wxgbvp8xaibps3zai8c9fi8kn"))

(define rust-arrayvec-0.7.9
  (crate-source "arrayvec" "0.7.9"
                "0pb7z6bfckqqrznj702y32wclzgi591h3bgk7jg3w4kfs07lm9j7"))

(define rust-as-raw-xcb-connection-1.0.1
  (crate-source "as-raw-xcb-connection" "1.0.1"
                "0sqgpz2ymv5yx76r5j2npjq2x5qvvqnw0vrs35cyv30p3pfp2m8p"))

(define rust-ash-0.38.0+1.3.281
  (crate-source "ash" "0.38.0+1.3.281"
                "0vx4yf689v1rc680jvy8bnysx5sgd8f33wnp2vqaizh0v0v4kd0b"))

(define rust-async-broadcast-0.7.2
  (crate-source "async-broadcast" "0.7.2"
                "0ckmqcwyqwbl2cijk1y4r0vy60i89gqc86ijrxzz5f2m4yjqfnj3"))

(define rust-async-channel-2.5.0
  (crate-source "async-channel" "2.5.0"
                "1ljq24ig8lgs2555myrrjighycpx2mbjgrm3q7lpa6rdsmnxjklj"))

(define rust-async-executor-1.14.1
  (crate-source "async-executor" "1.14.1"
                "0dsg3ijjbrky4qas8g7nyjpryg1646jsfpmwjxi14df74q8s69pl"))

(define rust-async-io-2.6.0
  (crate-source "async-io" "2.6.0"
                "1z16s18bm4jxlmp6rif38mvn55442yd3wjvdfhvx4hkgxf7qlss5"))

(define rust-async-lock-3.5.0
  (crate-source "async-lock" "3.5.0"
                "0vwz6v1hnvaq1lx6dgwnsbv9mby3b515m1h8amfx4yh01l5p0xh8"))

(define rust-async-process-2.6.0
  (crate-source "async-process" "2.6.0"
                "1fnzlxv9nna3zrq5a5339rkc6y7kl4ypi2a1rlpw9q24f30bww4x"))

(define rust-async-recursion-1.2.0
  (crate-source "async-recursion" "1.2.0"
                "0lg4v61ax9wnfb5b5m11895qddcmq5a6h57cihf6n9mdp89br2jg"))

(define rust-async-signal-0.2.15
  (crate-source "async-signal" "0.2.15"
                "0yxiql6zbhkivwc5iyvb84gx7qqrkfcqv28a68wjqirvgibpd5vp"))

(define rust-async-task-4.8.0
  (crate-source "async-task" "4.8.0"
                "0dl7442ai952bkf3wd2f8w29hka2cir6b8v4z2q42nl95plgswxs"))

(define rust-async-trait-0.1.92
  (crate-source "async-trait" "0.1.92"
                "0rqn5iga1hlv2lm8xzav1zhar46jb4dvx89i6kfv93kb53maxxl2"))

(define rust-atomic-waker-1.1.2
  (crate-source "atomic-waker" "1.1.2"
                "1h5av1lw56m0jf0fd3bchxq8a30xv0b4wv8s4zkp4s0i7mfvs18m"))

(define rust-atspi-0.29.0
  (crate-source "atspi" "0.29.0"
                "0ggvxv82n18kg497kfwrlzyfxw66c14fdrsakbc9q772gcjqcy67"))

(define rust-atspi-common-0.13.0
  (crate-source "atspi-common" "0.13.0"
                "0ggn55dgk2wz18spjx00gfkyfg747z8rlhhn6009h33lamqn3i90"))

(define rust-atspi-proxies-0.13.0
  (crate-source "atspi-proxies" "0.13.0"
                "1z690hglzw3rzv6xckxxgfvc086a69mbdslni44b8gpdhy3y8c12"))

(define rust-autocfg-1.5.2
  (crate-source "autocfg" "1.5.2"
                "030dfb4w31ca1b63il65p90ay6flh9dklp2dql7zy47jwxx7cz8h"))

(define rust-bit-set-0.10.0
  (crate-source "bit-set" "0.10.0"
                "0z8ag0syljqc5i3px4dv4j6jd19xh995pg4yvc4hy1n3dj92zv09"))

(define rust-bit-vec-0.9.1
  (crate-source "bit-vec" "0.9.1"
                "0l9zc1dkjmqykbfx1j14rnfy9rl1pjj5hwjs8j311zn1lby9h5xp"))

(define rust-bitflags-1.3.2
  (crate-source "bitflags" "1.3.2"
                "12ki6w8gn1ldq7yz9y680llwk5gmrhrzszaa17g1sbrw2r2qvwxy"))

(define rust-bitflags-2.13.2
  (crate-source "bitflags" "2.13.2"
                "01hbgjwvid66850fzi76mvn5f2bqycx6sf165ng1kfjqq9bl1v9x"))

(define rust-block2-0.5.1
  (crate-source "block2" "0.5.1"
                "0pyiha5his2grzqr3mynmq244laql2j20992i59asp0gy7mjw4rc"))

(define rust-block2-0.6.2
  (crate-source "block2" "0.6.2"
                "1xcfllzx6c3jc554nmb5qy6xmlkl6l6j5ib4wd11800n0n3rvsyd"))

(define rust-blocking-1.7.0
  (crate-source "blocking" "1.7.0"
                "1ykd0gj18r4v4b8r692hds5dsg2w6y9fq4nlxs2l7fbcvwll63m7"))

(define rust-bumpalo-3.20.4
  (crate-source "bumpalo" "3.20.4"
                "1nrq69ym33pmydashsxw1447a0r3v1q87drch9xzpchyzmkcz847"))

(define rust-bytemuck-1.25.2
  (crate-source "bytemuck" "1.25.2"
                "15rp2m7j7kq22s76cbjwmrkd5r8lvacnm0mnrj013cnzka22x0wm"))

(define rust-bytemuck-derive-1.12.1
  (crate-source "bytemuck_derive" "1.12.1"
                "17379imphax0d85jzkc50acw746mw89hjbrxqxlw1wmnhxjqj7va"))

(define rust-byteorder-1.5.1
  (crate-source "byteorder" "1.5.1"
                "05n8g7cr2y6x9cv0q4vidixq841wwzgrgj4dmz3lgxdrqfm0gyrl"))

(define rust-byteorder-lite-0.1.0
  (crate-source "byteorder-lite" "0.1.0"
                "15alafmz4b9az56z6x7glcbcb6a8bfgyd109qc3bvx07zx4fj7wg"))

(define rust-calloop-0.13.0
  (crate-source "calloop" "0.13.0"
                "1v5zgidnhsyml403rzr7vm99f8q6r5bxq5gxyiqkr8lcapwa57dr"))

(define rust-calloop-0.14.5
  (crate-source "calloop" "0.14.5"
                "0pjf9fmgq3zf3fnbcb3w9cml19lr0vv9pvhpklf75j1px49j7cs3"))

(define rust-calloop-wayland-source-0.3.0
  (crate-source "calloop-wayland-source" "0.3.0"
                "086x5mq16prrcwd9k6bw9an0sp8bj9l5daz4ziz5z4snf2c6m9lm"))

(define rust-calloop-wayland-source-0.4.2
  (crate-source "calloop-wayland-source" "0.4.2"
                "09lf8pcw8rfjqlhs85yz744a7hybizs3x8g54fnwyq75k1j0r23s"))

(define rust-cc-1.14.0
  (crate-source "cc" "1.14.0"
                "1jczkyxhhxcziakj06cjjzira10k9lpncdsfcj3mbjwvgw23pj72"))

(define rust-cfg-if-1.0.5
  (crate-source "cfg-if" "1.0.5"
                "0026j56901nzjraap3da0a8njw42j66zcxnn6s2s9aa5bcblhxjf"))

(define rust-cfg-aliases-0.2.2
  (crate-source "cfg_aliases" "0.2.2"
                "09rm3dv28gbsal7w6q76lg2nfyn8wp789ska9b8vr1w750xfhygh"))

(define rust-cgl-0.3.2
  (crate-source "cgl" "0.3.2"
                "1zs7skrsyrsm759vfy2cygkx52fx91b567a12bpaz1sf4d8hbv8c"))

(define rust-clipboard-win-5.5.0
  (crate-source "clipboard-win" "5.5.0"
                "0vxznji1ba2kzd5hbxp2b3flf6h4v1fcl95b05y5szrfhg3yyxlv"))

(define rust-codespan-reporting-0.13.1
  (crate-source "codespan-reporting" "0.13.1"
                "10gnryisncjpfv7wi3jv9mhmrvqz6ksvfzddw3gf99q9k5b1sjdg"))

(define rust-color-0.3.3
  (crate-source "color" "0.3.3"
                "1kwkg01x234a3b4a1mdkw2q57cqa2xym2v6p0hcjp68ngbmwbirf"))

(define rust-concurrent-queue-2.5.0
  (crate-source "concurrent-queue" "2.5.0"
                "0wrr3mzq2ijdkxwndhf79k952cp4zkz35ray8hvsxl96xrx1k82c"))

(define rust-core-foundation-0.9.4
  (crate-source "core-foundation" "0.9.4"
                "13zvbbj07yk3b61b8fhwfzhy35535a583irf23vlcg59j7h9bqci"))

(define rust-core-foundation-sys-0.8.7
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "core-foundation-sys" "0.8.7"
                "12w8j73lazxmr1z0h98hf3z623kl8ms7g07jch7n4p8f9nwlhdkp"))

(define rust-core-graphics-0.23.2
  (crate-source "core-graphics" "0.23.2"
                "10dhv3gk4kmbzl14xxkrhhky4fdp8h6nzff6h0019qgr6nz84xy0"))

(define rust-core-graphics-types-0.1.3
  (crate-source "core-graphics-types" "0.1.3"
                "1bxg8nxc8fk4kxnqyanhf36wq0zrjr552c58qy6733zn2ihhwfa5"))

(define rust-core-text-20.1.0
  (crate-source "core-text" "20.1.0"
                "1mffma8w0ic11ydv6zclamw4dslzmsych1fwz14msih8bh5pkln9"))

(define rust-crc32fast-1.5.6
  (crate-source "crc32fast" "1.5.6"
                "0ib9brzcw1m9i48941zxx1figfq662qzzd1qcfrb0wgangyfi6px"))

(define rust-crossbeam-utils-0.8.23
  (crate-source "crossbeam-utils" "0.8.23"
                "1ilan2nw7fvka8hki80fr57a5dgd4mvcsvwq60437j6yvlwyw7m3"))

(define rust-crunchy-0.2.4
  (crate-source "crunchy" "0.2.4"
                "1mbp5navim2qr3x48lyvadqblcxc1dm0lqr0swrkkwy2qblvw3s6"))

(define rust-cursor-icon-1.2.0
  (crate-source "cursor-icon" "1.2.0"
                "0bvkw7ak1mqwcpkgd9lh7n00hcvlh87jfl7188f231nz6zfy2ypj"))

(define rust-dirs-6.0.0
  (crate-source "dirs" "6.0.0"
                "0knfikii29761g22pwfrb8d0nqpbgw77sni9h2224haisyaams63"))

(define rust-dirs-7.0.0
  (crate-source "dirs" "7.0.0"
                "13yd3nyg81jrqqk8vlnvdsi5dx31xqghk8sclawqjbn8ncix8mwd"))

(define rust-dirs-sys-0.5.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "dirs-sys" "0.5.0"
                "1aqzpgq6ampza6v012gm2dppx9k35cdycbj54808ksbys9k366p0"))

(define rust-dispatch-0.2.0
  (crate-source "dispatch" "0.2.0"
                "0fwjr9b7582ic5689zxj8lf7zl94iklhlns3yivrnv8c9fxr635x"))

(define rust-dispatch2-0.3.1
  (crate-source "dispatch2" "0.3.1"
                "0f5xmnbzpaz1g80m27kd804p75nswh0ikb6wvqh4ba3x9rz3c3hy"))

(define rust-displaydoc-0.2.7
  (crate-source "displaydoc" "0.2.7"
                "1a42mwpgpwcqq2qqgkcc630wvsc2p2dkmgacjnclginwfz9js8y6"))

(define rust-dlib-0.5.3
  (crate-source "dlib" "0.5.3"
                "0jpr4smrwrv8xj70mz4ixnbc6ljm82f12z2mz1hv89056y3wv3mb"))

(define rust-document-features-0.2.12
  (crate-source "document-features" "0.2.12"
                "0qcgpialq3zgvjmsvar9n6v10rfbv6mk6ajl46dd4pj5hn3aif6l"))

(define rust-downcast-rs-1.2.1
  (crate-source "downcast-rs" "1.2.1"
                "1lmrq383d1yszp7mg5i7i56b17x2lnn3kb91jwsq0zykvg2jbcvm"))

(define rust-dpi-0.1.2
  (crate-source "dpi" "0.1.2"
                "0xhsvzgjvdch2fwmfc9vkb708b0q59b6imypyjlgbiigyb74rcfq"))

(define rust-dwrote-0.11.5
  (crate-source "dwrote" "0.11.5"
                "00jd7grrf7sz10y4zzipl0z8s27sbpirdl7fkjqwib1j4i9ka6wy"))

(define rust-ecolor-0.38.0
  (crate-source "ecolor" "0.38.0"
                "01ac4xxymy86khbmg0cg7xdhf1my7i8jn4rapdlzwvr9dwazwdxa"))

(define rust-eframe-0.38.0
  (crate-source "eframe" "0.38.0"
                "0y2jr9d4sfjhv90nzpf8wzqcmv26638nj66p4wlk5dn3nbjf55rv"))

(define rust-egui-0.38.0
  (crate-source "egui" "0.38.0"
                "12s3r89b3hm4skpvna734f4ayq9y081gr1w1hw6zy94ixypwh7p3"))

(define rust-egui-wgpu-0.38.0
  (crate-source "egui-wgpu" "0.38.0"
                "0gpnxa885d65z7p963yn2r97ckqcbsixl2g5ixrckcs1ks1man5a"))

(define rust-egui-winit-0.38.0
  (crate-source "egui-winit" "0.38.0"
                "1gx8186442pi12xadygwcb9b5w496brr4dlqwmn2sjxsmx3dfski"))

(define rust-egui-glow-0.38.0
  (crate-source "egui_glow" "0.38.0"
                "15mnafzh07yc1a7y6g5i1qrjrf5pxh02z3743xxdzrnlrwfl79dr"))

(define rust-egui-system-font-provider-0.38.0
  (crate-source "egui_system_font_provider" "0.38.0"
                "1kc7r4rpilz32nfp3zq6pjbcdzjqxa5pnylmxn4s3as1qxd463kx"))

(define rust-either-1.19.0
  (crate-source "either" "1.19.0"
                "1gjq21g0sgk5ylpj85zafcinwhh3jj91i6drhb4278vw2v17370f"))

(define rust-emath-0.38.0
  (crate-source "emath" "0.38.0"
                "01n9qyc6c29a9l8g9k7s5w2nqa4ir785i5y96l2i7k859gj8x09q"))

(define rust-endi-1.1.1
  (crate-source "endi" "1.1.1"
                "16a0076dx41vgrzzimm9clcym77h732czqjiajanmzvd1i1y5dv6"))

(define rust-enumflags2-0.7.12
  (crate-source "enumflags2" "0.7.12"
                "1vzcskg4dca2jiflsfx1p9yw1fvgzcakcs7cpip0agl51ilgf9qh"))

(define rust-enumflags2-derive-0.7.12
  (crate-source "enumflags2_derive" "0.7.12"
                "09rqffacafl1b83ir55hrah9gza0x7pzjn6lr6jm76fzix6qmiv7"))

(define rust-epaint-0.38.0
  (crate-source "epaint" "0.38.0"
                "1b30lp9i4mrr0vdlv7fr8162mnky2dhxxani2zvxiii36q5x3qi1"))

(define rust-epaint-default-fonts-0.38.0
  (crate-source "epaint_default_fonts" "0.38.0"
                "0r6s8ay8vdhgzfvgzh2cvjwvj534i333ddscfvm0ai7l7vxnxbnh"))

(define rust-equivalent-1.0.3
  (crate-source "equivalent" "1.0.3"
                "09nqddaa84mix3vil6r02jlmya3qypi4j45dhzb8yphf83ap9l80"))

(define rust-errno-0.3.15
  (crate-source "errno" "0.3.15"
                "0xj7g0gdrgylxchyzxpfvvb5322j87zbhgal3pjr1fyfyiw6wpg3"))

(define rust-error-code-3.4.0
  (crate-source "error-code" "3.4.0"
                "1dv1fs1h1zkgvpvck23cgw61jji3rysdm26579j5ldm8sjpl6lqb"))

(define rust-euclid-0.22.14
  (crate-source "euclid" "0.22.14"
                "01ksjl4vb8ms89laswnjpld3z4n6c1s7qlqq0djx3imiwdjm787i"))

(define rust-event-listener-5.4.2
  (crate-source "event-listener" "5.4.2"
                "1lk9sv7r07l58jk263s18896l55mx9jv0g1rm4hj2mpi3paas8ss"))

(define rust-event-listener-strategy-0.5.4
  (crate-source "event-listener-strategy" "0.5.4"
                "14rv18av8s7n8yixg38bxp5vg2qs394rl1w052by5npzmbgz7scb"))

(define rust-fastrand-2.5.0
  (crate-source "fastrand" "2.5.0"
                "08q2r30y62winysimnlpbvw9kiwn0rmdlidqlmzd6z90mv764z6s"))

(define rust-fax-0.2.7
  (crate-source "fax" "0.2.7"
                "0nmc65jjdym0f7lr4qm2q7awz1p5arm8i19wv1cmsg92cfahgwfa"))

(define rust-fdeflate-0.3.7
  (crate-source "fdeflate" "0.3.7"
                "130ga18vyxbb5idbgi07njymdaavvk6j08yh1dfarm294ssm6s0y"))

(define rust-fearless-simd-1.3.0
  (crate-source "fearless_simd" "1.3.0"
                "16g5k4gm2inql5kprw8qmph8nd04zvdz7594x7zs9scbd98hfwba"))

(define rust-fearless-simd-macros-0.1.0
  (crate-source "fearless_simd_macros" "0.1.0"
                "059k6mlg9k15vr0b7a1kff836fsqsq7yczidg20hnfc5d16dk49y"))

(define rust-find-msvc-tools-0.1.18
  (crate-source "find-msvc-tools" "0.1.18"
                "1hb0246jmyc8dd4baa85cg7mm9l7fq6xlv320jhsfjcbpjjqbpsb"))

(define rust-fixedbitset-0.5.9
  (crate-source "fixedbitset" "0.5.9"
                "0xf1ip8a870acgz03jp5h6gfiqrbdlslsgim51wnsf68bisyq1ar"))

(define rust-flate2-1.1.11
  (crate-source "flate2" "1.1.11"
                "1i44w2j9sw5lqvkrw0d0d3dnn84zrz3nzlsyyrq6wr3b68l4jvb2"))

(define rust-float-ord-0.3.2
  (crate-source "float-ord" "0.3.2"
                "0gbvx6dzz8xvj38bj02cajpqd9p5syxjx9jyqpj8414amr4izs4c"))

(define rust-foldhash-0.1.5
  (crate-source "foldhash" "0.1.5"
                "1wisr1xlc2bj7hk4rgkcjkz3j2x4dhd1h9lwk7mj8p71qpdgbi6r"))

(define rust-foldhash-0.2.0
  (crate-source "foldhash" "0.2.0"
                "1nvgylb099s11xpfm1kn2wcsql080nqmnhj1l25bp3r2b35j9kkp"))

(define rust-font-kit-0.14.3
  (crate-source "font-kit" "0.14.3"
                "1lzkrbglbf076zwm4lnchn45alsky0nbf9qp5r5lqp9894fn2zic"))

(define rust-font-types-0.12.7
  (crate-source "font-types" "0.12.7"
                "0pgks8skqzhjidjpxkyp154rl335pjf7yf6ydh17jjj6h7byjnl3"))

(define rust-fontique-0.13.0
  (crate-source "fontique" "0.13.0"
                "1n46ps6ymh8qxnqi5jymv4jglf606j7m99s68flb4xcfl0yw05zb"))

(define rust-foreign-types-0.5.0
  (crate-source "foreign-types" "0.5.0"
                "0rfr2zfxnx9rz3292z5nyk8qs2iirznn5ff3rd4vgdwza6mdjdyp"))

(define rust-foreign-types-macros-0.2.4
  (crate-source "foreign-types-macros" "0.2.4"
                "09aj8wl64pqvm6ix1800khgypdhinwinxhfv7n3yn5b95qc90lga"))

(define rust-foreign-types-shared-0.3.1
  (crate-source "foreign-types-shared" "0.3.1"
                "0nykdvv41a3d4py61bylmlwjhhvdm0b3bcj9vxhqgxaxnp5ik6ma"))

(define rust-form-urlencoded-1.2.3
  (crate-source "form_urlencoded" "1.2.3"
                "0vph40jb1qvkvl52aigslr0hvbg1dhiwdwaxg48i5yxgkqcqk95g"))

(define rust-freetype-sys-0.20.1
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "freetype-sys" "0.20.1"
                "0d5iiv95ap3lwy7b0hxbc8caa9ng1fg3wlwrvb7rld39jrdxqzhf"))

(define rust-futures-core-0.3.34
  (crate-source "futures-core" "0.3.34"
                "0pjgv4fx0np6hrs5sz5a2phabwv0z70yr51v03injbi44bjrkmlj"))

(define rust-futures-io-0.3.34
  (crate-source "futures-io" "0.3.34"
                "1v9z6wj92ra18kpv0xig21hgpzrvcwmcr8fszyzh64yyay0zmh2k"))

(define rust-futures-lite-2.7.0
  (crate-source "futures-lite" "2.7.0"
                "0c0pas5glgs3bmwjdlxfvgjfkzihzyjngd299zfl78k0px2dvai8"))

(define rust-futures-macro-0.3.34
  (crate-source "futures-macro" "0.3.34"
                "0i0czvcvsqq4hrccibq2f23004si5z34zjwdxfmqhlrmm15nbfcz"))

(define rust-futures-task-0.3.34
  (crate-source "futures-task" "0.3.34"
                "1zfilqs8nwlfqz4prk7ihvpp5avvzins87ibzlxzq5fhs7ipshfd"))

(define rust-futures-util-0.3.34
  (crate-source "futures-util" "0.3.34"
                "1g3r9ghzq7c2fh34lis43i72xavk9p84npgfwgb5vfpqcwjajl0d"))

(define rust-gethostname-1.1.0
  (crate-source "gethostname" "1.1.0"
                "1n6bj9gh503ggjblfjcai96gmxynxsrykaynljlrfdra34q95m0v"))

(define rust-getrandom-0.4.4
  (crate-source "getrandom" "0.4.4"
                "0gwg306rk0gnssq865nm4svq662rphzk0b8jasbpg2h4vmn3fxaz"))

(define rust-gl-generator-0.14.0
  (crate-source "gl_generator" "0.14.0"
                "0k8j1hmfnff312gy7x1aqjzcm8zxid7ij7dlb8prljib7b1dz58s"))

(define rust-glifo-0.5.0
  (crate-source "glifo" "0.5.0"
                "1ypyc8gn9gh27azf3lv7m35d80a92paf81d4jk4lbk51ksqf7qls"))

(define rust-glow-0.17.0
  (crate-source "glow" "0.17.0"
                "1dddw6wh5lm4apn1w6ikgh92w00n33pgwy6gndmwqr1k90f8w0r9"))

(define rust-glutin-0.32.3
  (crate-source "glutin" "0.32.3"
                "098k0jv7zmndw53rxj54qls5rdxm6yxpgs40zznypkya8pl4s4hj"))

(define rust-glutin-winit-0.5.0
  (crate-source "glutin-winit" "0.5.0"
                "13vqsdsyn9ww7sg3cx05jfgbihwn388vp3yb527p5z7qfmqcmvc5"))

(define rust-glutin-egl-sys-0.7.1
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "glutin_egl_sys" "0.7.1"
                "1lh2rj77yvdqjx913nrf7xs5h3ialkkldfn3ppz29x4mc6x80ijc"))

(define rust-glutin-glx-sys-0.6.1
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "glutin_glx_sys" "0.6.1"
                "118ifprw3y4jwrr25x862gh9hwd7fniwpywr4ihqpa25h29v4ywa"))

(define rust-glutin-wgl-sys-0.6.1
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "glutin_wgl_sys" "0.6.1"
                "0gng2810jb5x133lmy17qifjx6s90lnprm86afg7mfls505y0kic"))

(define rust-gpu-allocator-0.28.0
  (crate-source "gpu-allocator" "0.28.0"
                "15c7izilxm5j52d9hr9kqjb2pjram293xm182mgnrnxarykmw9ai"))

(define rust-guillotiere-0.7.0
  (crate-source "guillotiere" "0.7.0"
                "1ayh4kjj6wsl6qs6b9ca8i8iqx60938mhymj8z8vldlwk06ff5vb"))

(define rust-half-2.7.1
  (crate-source "half" "2.7.1"
                "0jyq42xfa6sghc397mx84av7fayd4xfxr4jahsqv90lmjr5xi8kf"))

(define rust-harfrust-0.15.0
  (crate-source "harfrust" "0.15.0"
                "053ir7xhl7c55z478gv1ypfyrj79nmsjvfzdiwyk476m0m0wqpc6"))

(define rust-hashbrown-0.15.5
  (crate-source "hashbrown" "0.15.5"
                "189qaczmjxnikm9db748xyhiw04kpmhm9xj9k9hg0sgx7pjwyacj"))

(define rust-hashbrown-0.16.1
  (crate-source "hashbrown" "0.16.1"
                "004i3njw38ji3bzdp9z178ba9x3k0c1pgy8x69pj7yfppv4iq7c4"))

(define rust-hashbrown-0.17.2
  (crate-source "hashbrown" "0.17.2"
                "1g1194xfmdlc8wl098vwg4cqxfh51jwsxyk28glb5zx5lqhslpkk"))

(define rust-hermit-abi-0.5.3
  (crate-source "hermit-abi" "0.5.3"
                "115jzi6ixx2nhkzbr2ijj36634agz32n6ilz2rg7vk5s1vb94xg1"))

(define rust-hex-0.4.3
  (crate-source "hex" "0.4.3"
                "0w1a4davm1lgzpamwnba907aysmlrnygbqmfis2mqjx5m552a93z"))

(define rust-icu-collections-2.4.0
  (crate-source "icu_collections" "2.4.0"
                "1p85w6wf2bfyv1ffbgzln8n440nczv8kw9k3iknhy56kl110l2gy"))

(define rust-icu-locale-core-2.4.0
  (crate-source "icu_locale_core" "2.4.0"
                "1h44m6jbiff814wpllybb93010nhlb7l28acvk82hrbwq5brpli5"))

(define rust-icu-normalizer-2.4.0
  (crate-source "icu_normalizer" "2.4.0"
                "16f5hzppvfl136p72ikfdpblljnqjilan8vzzs3mq83g9263njj0"))

(define rust-icu-normalizer-data-2.4.0
  (crate-source "icu_normalizer_data" "2.4.0"
                "1g4cir7jji6wlv98rkmrqv5a3jz9n46f5jd0gyizfhblzf5hiw10"))

(define rust-icu-properties-2.4.0
  (crate-source "icu_properties" "2.4.0"
                "17rpgbrwk5963yaqizl2xq3przhxdi1qdgwqz1y8y5an3jckva1f"))

(define rust-icu-properties-data-2.4.0
  (crate-source "icu_properties_data" "2.4.0"
                "1kyzmmgm1jqlfcpqr3nc0wqvnhz7a21khq81wlzicayhhapjk3xr"))

(define rust-icu-provider-2.4.0
  (crate-source "icu_provider" "2.4.0"
                "05458rwq7bnw05z1b7dfiyda0wdr56rr0481izp8ii9naqqrjc21"))

(define rust-idna-1.1.0
  (crate-source "idna" "1.1.0"
                "1pp4n7hppm480zcx411dsv9wfibai00wbpgnjj4qj0xa7kr7a21v"))

(define rust-idna-adapter-1.2.2
  (crate-source "idna_adapter" "1.2.2"
                "0557p76l8hj35r9zn1yv7c6x1c0qbrsffmg80n0yy8361ly3fs6b"))

(define rust-image-0.25.10
  (crate-source "image" "0.25.10"
                "0131b9fsd5grxf3lchfs2ci0rg8ga2mh1ygai7k2zh1k8cwq1aw5"))

(define rust-indexmap-2.15.0
  (crate-source "indexmap" "2.15.0"
                "0y2bl7pvzwl5wqr79py3l3w7rmj2lsdy8x8sr4h2pcxdqprxkxvr"))

(define rust-itertools-0.15.0
  (crate-source "itertools" "0.15.0"
                "1p412hriqm4kxn7x1539vz2p5c5s1v2m36m4kis2ai4dyn9syjwb"))

(define rust-jni-0.22.5
  (crate-source "jni" "0.22.5"
                "0d5gbgc308gfpmwp39sgvd7bbmada9jpfyf2f4jjvwk45nnycj22"))

(define rust-jni-macros-0.22.5
  (crate-source "jni-macros" "0.22.5"
                "1y9qzca1il0nhf6khg7nylnmk428sliagknjr3ar24rlj775h8k7"))

(define rust-jni-sys-0.3.1
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "jni-sys" "0.3.1"
                "0n1j8fbz081w1igfrpc79n6vgm7h3ik34nziy5fjgq5nz7hm59j1"))

(define rust-jni-sys-0.4.1
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "jni-sys" "0.4.1"
                "1wlahx6f2zhczdjqyn8mk7kshb8x5vsd927sn3lvw41rrf47ldy6"))

(define rust-jni-sys-macros-0.4.1
  (crate-source "jni-sys-macros" "0.4.1"
                "0r32gbabrak15a7p487765b5wc0jcna2yv88mk6m1zjqyi1bkh1q"))

(define rust-jobserver-0.1.35
  (crate-source "jobserver" "0.1.35"
                "1crwgbb0wjph42ni4hqryjxlv4vlr0hyk81g76id9fpa56ysq00w"))

(define rust-js-sys-0.3.107
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "js-sys" "0.3.107"
                "0fjdb084avbdxqb6n14lzszwn91wg88npasfym7bz2q9ahhrvh4d"))

(define rust-khronos-egl-6.0.0
  (crate-source "khronos-egl" "6.0.0"
                "0xnzdx0n1bil06xmh8i1x6dbxvk7kd2m70bbm6nw1qzc43r1vbka"))

(define rust-khronos-api-3.1.0
  (crate-source "khronos_api" "3.1.0"
                "1p0xj5mlbagqyvvnv8wmv3cr7l9y1m153888pxqwg3vk3mg5inz2"))

(define rust-kurbo-0.13.1
  (crate-source "kurbo" "0.13.1"
                "1qjhhjgwr9admlz6r1s7kp38dl8nbd95abhryrnr4av55z1xyq2b"))

(define rust-lazy-static-1.5.1
  (crate-source "lazy_static" "1.5.1"
                "1yqaqmp510xw2ldpw88mx9b5s5qj8flb4rw0wd9ks1zpk9j0z1r0"))

(define rust-libc-0.2.191
  (crate-source "libc" "0.2.191"
                "02i4j7pjh129y92rijaia4576131fa2xjsii1dc3c1fnlv4qgkb5"))

(define rust-libloading-0.8.9
  (crate-source "libloading" "0.8.9"
                "0mfwxwjwi2cf0plxcd685yxzavlslz7xirss3b9cbrzyk4hv1i6p"))

(define rust-libm-0.2.16
  (crate-source "libm" "0.2.16"
                "10brh0a3qjmbzkr5mf5xqi887nhs5y9layvnki89ykz9xb1wxlmn"))

(define rust-libredox-0.1.25
  (crate-source "libredox" "0.1.25"
                "078pc91l1c1w9hbzi7m4ph5qjnk4i2zgsqhg4hx80yh7yv591zv1"))

(define rust-linebender-resource-handle-0.1.1
  (crate-source "linebender_resource_handle" "0.1.1"
                "1x34mrmqan0m3m9xf2iy6vpkcx6vwiiyzm2g3ixqdi56rimzz9fl"))

(define rust-linux-raw-sys-0.4.15
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "linux-raw-sys" "0.4.15"
                "1aq7r2g7786hyxhv40spzf2nhag5xbw2axxc1k8z5k1dsgdm4v6j"))

(define rust-linux-raw-sys-0.12.1
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "linux-raw-sys" "0.12.1"
                "0lwasljrqxjjfk9l2j8lyib1babh2qjlnhylqzl01nihw14nk9ij"))

(define rust-litemap-0.8.3
  (crate-source "litemap" "0.8.3"
                "1bpgpj87560hmckh3875fbahpmfxbk4g8pzns84h3ykf3nfx3na7"))

(define rust-litrs-1.1.0
  (crate-source "litrs" "1.1.0"
                "0xc15nqb4hw0k9m0m4bdm55cj6gynbr7jrg6msgm5kj7isbi9dh2"))

(define rust-lock-api-0.4.14
  (crate-source "lock_api" "0.4.14"
                "0rg9mhx7vdpajfxvdjmgmlyrn20ligzqvn8ifmaz7dc79gkrjhr2"))

(define rust-log-0.4.35
  (crate-source "log" "0.4.35"
                "0p002750b2hab9bnlxxrvk5g9dvyaf23kiy39s6wsi6s29nzh5ax"))

(define rust-memchr-2.8.4
  (crate-source "memchr" "2.8.4"
                "0dpbhrfz8165pbmsc9rfiqdi5ck5i26hzh2y1d9b2z513ydxfrj5"))

(define rust-memmap2-0.9.12
  (crate-source "memmap2" "0.9.12"
                "0my158ms3h2akj1l8bzabwjz1v9jkw8klcg82am2bk4yb8as233b"))

(define rust-memoffset-0.9.1
  (crate-source "memoffset" "0.9.1"
                "12i17wh9a9plx869g7j4whf62xw68k5zd4k0k5nh6ys5mszid028"))

(define rust-miniz-oxide-0.8.9
  (crate-source "miniz_oxide" "0.8.9"
                "05k3pdg8bjjzayq3rf0qhpirq9k37pxnasfn4arbs17phqn6m9qz"))

(define rust-miniz-oxide-0.9.1
  (crate-source "miniz_oxide" "0.9.1"
                "0k2bgjzk2sbsynpsv4wizwxbqp6vs7g08y5anbkrh3l6a15bqgxn"))

(define rust-moxcms-0.8.2
  (crate-source "moxcms" "0.8.2"
                "148ily5j1qidv6z0rcamzb3mhlsx1bwjjgsjaj8cyk5gw8nwffy4"))

(define rust-naga-30.0.2
  (crate-source "naga" "30.0.2"
                "0qyig8h0n0bifw8jyj7zdqcpwa2xl9kdmxix2kfzzh16pxid63gx"))

(define rust-naga-types-30.0.2
  (crate-source "naga-types" "30.0.2"
                "0v8w4cg5wgy5d74rxywhsb0pqyb9k0d12r9mifqwywxnzrq42iql"))

(define rust-ndk-0.9.0
  (crate-source "ndk" "0.9.0"
                "1m32zpmi5w1pf3j47k6k5fw395dc7aj8d0mdpsv53lqkprxjxx63"))

(define rust-ndk-context-0.1.1
  (crate-source "ndk-context" "0.1.1"
                "12sai3dqsblsvfd1l1zab0z6xsnlha3xsfl7kagdnmj3an3jvc17"))

(define rust-ndk-sys-0.6.0+11769913
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "ndk-sys" "0.6.0+11769913"
                "0wx8r6pji20if4xs04g73gxl98nmjrfc73z0v6w1ypv6a4qdlv7f"))

(define rust-nohash-hasher-0.2.0
  (crate-source "nohash-hasher" "0.2.0"
                "0lf4p6k01w4wm7zn4grnihzj8s7zd5qczjmzng7wviwxawih5x9b"))

(define rust-nom-8.0.0
  (crate-source "nom" "8.0.0"
                "01cl5xng9d0gxf26h39m0l8lprgpa00fcc75ps1yzgbib1vn35yz"))

(define rust-num-traits-0.2.19
  (crate-source "num-traits" "0.2.19"
                "0h984rhdkkqd4ny9cif7y2azl3xdfb7768hb9irhpsch4q3gq787"))

(define rust-num-enum-0.7.6
  (crate-source "num_enum" "0.7.6"
                "09kg0c2y08npdv0c9dbm4m9a9wz8w2qaiqqxl4gj3v22hj1wl2sx"))

(define rust-num-enum-derive-0.7.6
  (crate-source "num_enum_derive" "0.7.6"
                "1y0x9z49s27vdas6mglqbv02sgkdmbr8ns2kwspzrp2ra81rh2b8"))

(define rust-objc-sys-0.3.5
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "objc-sys" "0.3.5"
                "0423gry7s3rmz8s3pzzm1zy5mdjif75g6dbzc2lf2z0c77fipffd"))

(define rust-objc2-0.5.3
  (crate-source "objc2" "0.5.3"
                "02zxgk9dyd7m0cncsi9chmlf203rw069pyldd3vpq7cgmw54km8r"))

(define rust-objc2-0.6.5
  (crate-source "objc2" "0.6.5"
                "1y41g7xhc3idzymsgr5vh414xzl43jp5cs39ayaaxpv78yyrp108"))

(define rust-objc2-app-kit-0.2.2
  (crate-source "objc2-app-kit" "0.2.2"
                "1zqyi5l1bm26j1bgmac9783ah36m5kcrxlqp5carglnpwgcrms74"))

(define rust-objc2-app-kit-0.3.2
  (crate-source "objc2-app-kit" "0.3.2"
                "132ijwni8lsi8phq7wnmialkxp46zx998fns3zq5np0ya1mr77nl"))

(define rust-objc2-cloud-kit-0.2.2
  (crate-source "objc2-cloud-kit" "0.2.2"
                "02dhjvmcq8c2bwj31jx423jygif1scs9f0lmlab0ayhw75b3ppbl"))

(define rust-objc2-contacts-0.2.2
  (crate-source "objc2-contacts" "0.2.2"
                "12a8m927xrrxa54xhqhqnkkl1a6l07pyrpnqfk9jz09kkh755zx5"))

(define rust-objc2-core-data-0.2.2
  (crate-source "objc2-core-data" "0.2.2"
                "1vvk8zjylfjjj04dzawydmqqz5ajvdkhf22cnb07ihbiw14vyzv1"))

(define rust-objc2-core-foundation-0.3.2
  (crate-source "objc2-core-foundation" "0.3.2"
                "0dnmg7606n4zifyjw4ff554xvjmi256cs8fpgpdmr91gckc0s61a"))

(define rust-objc2-core-graphics-0.3.2
  (crate-source "objc2-core-graphics" "0.3.2"
                "01x8413pxq0m5rwidlaczni8v5cz9dc3xqzq8l9zlpl9cv8cj8p0"))

(define rust-objc2-core-image-0.2.2
  (crate-source "objc2-core-image" "0.2.2"
                "102csfb82zi2sbzliwsfd589ckz0gysf7y6434c9zj97lmihj9jm"))

(define rust-objc2-core-location-0.2.2
  (crate-source "objc2-core-location" "0.2.2"
                "10apgsrigqryvi4rcc0f6yfjflvrl83f4bi5hkr48ck89vizw300"))

(define rust-objc2-core-text-0.3.2
  (crate-source "objc2-core-text" "0.3.2"
                "0bfrzqxhgh4y1imk1bb9g0v28g0frigls6hnc942npfj93xhvphc"))

(define rust-objc2-encode-4.1.0
  (crate-source "objc2-encode" "4.1.0"
                "0cqckp4cpf68mxyc2zgnazj8klv0z395nsgbafa61cjgsyyan9gg"))

(define rust-objc2-foundation-0.2.2
  (crate-source "objc2-foundation" "0.2.2"
                "1a6mi77jsig7950vmx9ydvsxaighzdiglk5d229k569pvajkirhf"))

(define rust-objc2-foundation-0.3.2
  (crate-source "objc2-foundation" "0.3.2"
                "0wijkxzzvw2xkzssds3fj8279cbykz2rz9agxf6qh7y2agpsvq73"))

(define rust-objc2-io-surface-0.3.2
  (crate-source "objc2-io-surface" "0.3.2"
                "07fqx4fmwydf2arrc4xs4awv7zyzzxh60fyqdfmrpm9n148qh1qq"))

(define rust-objc2-link-presentation-0.2.2
  (crate-source "objc2-link-presentation" "0.2.2"
                "160k4qh00yrx57dabn3hzas4r98kmk9bc0qsy1jvwday3irax8d1"))

(define rust-objc2-metal-0.2.2
  (crate-source "objc2-metal" "0.2.2"
                "1mmdga66qpxrcfq3gxxhysfx3zg1hpx4z886liv3j0pnfq9bl36x"))

(define rust-objc2-metal-0.3.2
  (crate-source "objc2-metal" "0.3.2"
                "1527q158b8kagmdzlmvg782s5m7h15j62x1d2ps0ml0hd9vmy4m0"))

(define rust-objc2-quartz-core-0.2.2
  (crate-source "objc2-quartz-core" "0.2.2"
                "0ynw8819c36l11rim8n0yzk0fskbzrgaqayscyqi8swhzxxywaz4"))

(define rust-objc2-quartz-core-0.3.2
  (crate-source "objc2-quartz-core" "0.3.2"
                "07vzaf6y1lk7zygkgvpp23mm19ipdm9yq8af22gvywdkaa23bhcn"))

(define rust-objc2-symbols-0.2.2
  (crate-source "objc2-symbols" "0.2.2"
                "1p04hjkxan18g2b7h9n2n8xxsvazapv2h6mfmmdk06zc7pz4ws0a"))

(define rust-objc2-ui-kit-0.2.2
  (crate-source "objc2-ui-kit" "0.2.2"
                "0vrb5r8z658l8c19bx78qks8c5hg956544yirf8npk90idwldfxq"))

(define rust-objc2-ui-kit-0.3.2
  (crate-source "objc2-ui-kit" "0.3.2"
                "08mbgqg8pffclyxpz2lr8r1fv8wn2i4m1k6bk1s5fvy06f766zfq"))

(define rust-objc2-uniform-type-identifiers-0.2.2
  (crate-source "objc2-uniform-type-identifiers" "0.2.2"
                "1ziv4wkbxcaw015ypg0q49ycl7m14l3x56mpq2k1rznv92bmzyj4"))

(define rust-objc2-user-notifications-0.2.2
  (crate-source "objc2-user-notifications" "0.2.2"
                "1cscv2w3vxzaslz101ddv0z9ycrrs4ayikk4my4qd3im8bvcpkvn"))

(define rust-once-cell-1.21.4
  (crate-source "once_cell" "1.21.4"
                "0l1v676wf71kjg2khch4dphwh1jp3291ffiymr2mvy1kxd5kwz4z"))

(define rust-option-ext-0.2.0
  (crate-source "option-ext" "0.2.0"
                "0zbf7cx8ib99frnlanpyikm1bx8qn8x602sw1n7bg6p9x94lyx04"))

(define rust-orbclient-0.3.55
  (crate-source "orbclient" "0.3.55"
                "0iqps9qnyyhzbmb321r90dr8ql7jqbpm13bnf7in16pa4vskkwsx"))

(define rust-ordered-float-5.5.1
  (crate-source "ordered-float" "5.5.1"
                "1aq0yvv3fk65mvgmd4vv8ycwlyri9nvkb1b3aq4w6172w5n00nbz"))

(define rust-ordered-stream-0.2.0
  (crate-source "ordered-stream" "0.2.0"
                "0l0xxp697q7wiix1gnfn66xsss7fdhfivl2k7bvpjs4i3lgb18ls"))

(define rust-os-pipe-1.2.4
  (crate-source "os_pipe" "1.2.4"
                "1jgic3fnkqcdk2dv22zwqa8xirnvg51chyysjv8xyichkk2m38sl"))

(define rust-owned-ttf-parser-0.25.3
  (crate-source "owned_ttf_parser" "0.25.3"
                "0zzi3im8vdp9pm2p2ll3jv9b0flzq7fkf4xk1yb5svs5zmdfch4r"))

(define rust-parking-2.2.1
  (crate-source "parking" "2.2.1"
                "1fnfgmzkfpjd69v4j9x737b1k8pnn054bvzcn5dm3pkgq595d3gk"))

(define rust-parking-lot-0.12.5
  (crate-source "parking_lot" "0.12.5"
                "06jsqh9aqmc94j2rlm8gpccilqm6bskbd67zf6ypfc0f4m9p91ck"))

(define rust-parking-lot-core-0.9.12
  (crate-source "parking_lot_core" "0.9.12"
                "1hb4rggy70fwa1w9nb0svbyflzdc69h047482v2z3sx2hmcnh896"))

(define rust-parlance-0.1.2
  (crate-source "parlance" "0.1.2"
                "1vq3bqzzgwqysrk6x05jhmvqa384n3b3xa3f54bzngiw9d4zdp6l"))

(define rust-pathfinder-geometry-0.5.1
  (crate-source "pathfinder_geometry" "0.5.1"
                "1lssir0s1cmrpzzrk49jm31nkssh2j715gryww6700x79rxpwyqb"))

(define rust-pathfinder-simd-0.5.7
  (crate-source "pathfinder_simd" "0.5.7"
                "1zv0rc7iwwfgz5ibchcxqxwbzwpl3jwfq7hq2w9ga2andbk84ql6"))

(define rust-peniko-0.6.1
  (crate-source "peniko" "0.6.1"
                "19nchgi51gv10di1ppsivzscbp3irnkc0v8hvf5rjbhd6scq5743"))

(define rust-percent-encoding-2.3.2
  (crate-source "percent-encoding" "2.3.2"
                "083jv1ai930azvawz2khv7w73xh8mnylk7i578cifndjn5y64kwv"))

(define rust-petgraph-0.8.3
  (crate-source "petgraph" "0.8.3"
                "0mblnaqbx1y20h5y7pz6y11hk9jjk6k87lsmn7jxaq3hm67ba0c7"))

(define rust-phf-0.14.0
  (crate-source "phf" "0.14.0"
                "1xm2nbg5c59b5wvvv4v3sd3sknrlg2z17bkzk440p2090dw7h0q1"))

(define rust-phf-generator-0.14.0
  (crate-source "phf_generator" "0.14.0"
                "003i8qw6ghkcvs6bmxdhnq1a1kmpwbciakazjsybx8fmb44jxdmf"))

(define rust-phf-macros-0.14.0
  (crate-source "phf_macros" "0.14.0"
                "11g0wm4xric3nf9b9czpign7svk94ik0qq6s61vd496l4v5d1a2z"))

(define rust-phf-shared-0.14.0
  (crate-source "phf_shared" "0.14.0"
                "12dalcsaq83pfydhq81195aal0ld9vdx3swz6kk9ncfrw8kr1zf6"))

(define rust-pin-project-1.2.0
  (crate-source "pin-project" "1.2.0"
                "1jac2z46kb5yng2f968w3z7b2y7n0dyawv8accid9fq88wzi5hm6"))

(define rust-pin-project-internal-1.2.0
  (crate-source "pin-project-internal" "1.2.0"
                "0mkpz2ilap8nl4kblixc9a03rwbmn87vca5k9gjc2i7rdpyki29m"))

(define rust-pin-project-lite-0.2.19
  (crate-source "pin-project-lite" "0.2.19"
                "1zhg936sbx39c5mxhs1y9b2xdg3wd2bfxmzzyb9and0v0bawh87i"))

(define rust-piper-0.2.5
  (crate-source "piper" "0.2.5"
                "1hd3j94mw5dwc457gs9ssb2r5b9iipywndf5srqx7pj38jd4fdf8"))

(define rust-pkg-config-0.3.34
  (crate-source "pkg-config" "0.3.34"
                "0j05h08nzg0q8rf6lzw7nry0b7kn7x97vc9n4hwrl52fqzxn9d7n"))

(define rust-plain-0.2.3
  (crate-source "plain" "0.2.3"
                "19n1xbxb4wa7w891268bzf6cbwq4qvdb86bik1z129qb0xnnnndl"))

(define rust-png-0.18.1
  (crate-source "png" "0.18.1"
                "0qca282xp8a6d7mikxrwji3f52mjn4vnqxz2v9iz5adj665rnxk0"))

(define rust-poll-promise-0.3.0
  (crate-source "poll-promise" "0.3.0"
                "1pxprny826xsy1jbppb8xsnd324ps97ww86vpijqknprrgz5hsjz"))

(define rust-polling-3.12.0
  (crate-source "polling" "3.12.0"
                "1fv52hs21vbc3dwnnjww3mkh0qldrbhg7fjdx048jzsnp20qdxky"))

(define rust-pollster-1.0.3
  (crate-source "pollster" "1.0.3"
                "1ash6mwszizi9va8hc72ismyrq96ikajfmxwdybmnvqk03v9r6vy"))

(define rust-polycool-0.4.0
  (crate-source "polycool" "0.4.0"
                "19m52bzlr779l2ci8vpqp9qxyrlfaq4h5m5cbkvxanpb17f6snah"))

(define rust-portable-atomic-1.15.0
  (crate-source "portable-atomic" "1.15.0"
                "11csag858ndk5w4yz17h91vy53ynh67r2903gwwdn2cnilzbdj05"))

(define rust-portable-atomic-util-0.2.8
  (crate-source "portable-atomic-util" "0.2.8"
                "059729m166s1ccvqfyj6lv0wz5kr4qh6yb2gphf3mk5yyfvkxaqh"))

(define rust-potential-utf-0.1.6
  (crate-source "potential_utf" "0.1.6"
                "0qbndl2fpphq7mph41m11vaixs05xrh1s451wxlgap4fdnybjgnq"))

(define rust-presser-0.3.1
  (crate-source "presser" "0.3.1"
                "1ykvqx861sjmhkdh540aafqba7i7li7gqgwrcczy6v56i9m8xkz8"))

(define rust-proc-macro-crate-3.5.0
  (crate-source "proc-macro-crate" "3.5.0"
                "0kv1g1d1zjwxlgcaba2qlshzyy32j03xic8rskqlcr5mnblsfyz6"))

(define rust-proc-macro2-1.0.107
  (crate-source "proc-macro2" "1.0.107"
                "1nb6ly8kp65f724kj73ippc7lvydss24sm2vagk6qpklpg4pwplq"))

(define rust-profiling-1.0.18
  (crate-source "profiling" "1.0.18"
                "1xdwlvxlgy99nn1dra7arzinkc8lbqljvcwpq70m7g16lda5wn9x"))

(define rust-pxfm-0.2.2
  (crate-source "pxfm" "0.2.2"
                "0kymd9dzdmzyd2a9wnn58brjs2fn89dk1lazd5f3dzj3aqbhfllx"))

(define rust-quick-error-2.0.1
  (crate-source "quick-error" "2.0.1"
                "18z6r2rcjvvf8cn92xjhm2qc3jpd1ljvcbf12zv0k9p565gmb4x9"))

(define rust-quick-xml-0.41.0
  (crate-source "quick-xml" "0.41.0"
                "1h9y8zry34r3mxfd5vqfj50vvvzvri4kzbx5d657jkqjalg4aq76"))

(define rust-quote-1.0.47
  (crate-source "quote" "1.0.47"
                "00ch0yyzvv6s671ik0kcsbw8nigdaj2g3fr61kcahwx48aqlvgqz"))

(define rust-r-efi-7.2.0
  (crate-source "r-efi" "7.2.0"
                "1i3if0m28dp9i3y941qkiprhxbvqj5y7h65sd71kcsg94xxxwplq"))

(define rust-range-alloc-0.1.5
  (crate-source "range-alloc" "0.1.5"
                "020xrpn0qaabkxg49wpi0hgy92d8ikji55cyancphnmfi6bl2ifa"))

(define rust-raw-window-handle-0.6.2
  (crate-source "raw-window-handle" "0.6.2"
                "0ff5c648hncwx7hm2a8fqgqlbvbl4xawb6v3xxv9wkpjyrr5arr0"))

(define rust-raw-window-metal-1.1.0
  (crate-source "raw-window-metal" "1.1.0"
                "0dg1ghsngiwhp0g42hls9h8zipblw0q76g112j9ca7azb92i7lj0"))

(define rust-read-fonts-0.46.0
  (crate-source "read-fonts" "0.46.0"
                "0c5kh4p62q7qh6hgapv94kiv7f8551wjk5zsag1s4g7zx7zlzamx"))

(define rust-redox-syscall-0.4.1
  (crate-source "redox_syscall" "0.4.1"
                "1aiifyz5dnybfvkk4cdab9p2kmphag1yad6iknc7aszlxxldf8j7"))

(define rust-redox-syscall-0.5.18
  (crate-source "redox_syscall" "0.5.18"
                "0b9n38zsxylql36vybw18if68yc9jczxmbyzdwyhb9sifmag4azd"))

(define rust-redox-syscall-0.9.5
  (crate-source "redox_syscall" "0.9.5"
                "1zb8g34sfgrbvja7lgay2isggkj461qf86mdchawn7ml8mc8f32q"))

(define rust-redox-users-0.5.3
  (crate-source "redox_users" "0.5.3"
                "1h4g0g0zlyvqf40kf420812bcw5g9gqvjrqc9cly2yhszz06bp30"))

(define rust-renderdoc-sys-1.1.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "renderdoc-sys" "1.1.0"
                "0cj8zjs7k0gvchcx3jhpg8r9bbqy8b1hsgbz0flcq2ydn12hmcqr"))

(define rust-roxmltree-0.21.3
  (crate-source "roxmltree" "0.21.3"
                "0ykq143bbfp4jpfgsl291ip8mfn930796hvs4xx8d0w87frxg72a"))

(define rust-rustc-hash-1.1.0
  (crate-source "rustc-hash" "1.1.0"
                "1qkc5khrmv5pqi5l5ca9p5nl5hs742cagrndhbrlk3dhlrx3zm08"))

(define rust-rustc-hash-2.1.4
  (crate-source "rustc-hash" "2.1.4"
                "0dlkln5c9gdqciq2m6201gh5wl0x66yviv700ykldralapghshna"))

(define rust-rustc-version-0.4.1
  (crate-source "rustc_version" "0.4.1"
                "14lvdsmr5si5qbqzrajgb6vfn69k0sfygrvfvr2mps26xwi3mjyg"))

(define rust-rustix-0.38.44
  (crate-source "rustix" "0.38.44"
                "0m61v0h15lf5rrnbjhcb9306bgqrhskrqv7i1n0939dsw8dbrdgx"))

(define rust-rustix-1.1.6
  (crate-source "rustix" "1.1.6"
                "1ajqv2zxmfms30hhvp5bdzpixn5xqnz7s871vpa56h99wm16grz5"))

(define rust-rustversion-1.0.23
  (crate-source "rustversion" "1.0.23"
                "07z2a843fs80fawwflj9jwn49k9b0bd0dhhbvy0ar69vaxd72m6g"))

(define rust-same-file-1.0.6
  (crate-source "same-file" "1.0.6"
                "00h5j1w87dmhnvbv9l8bic3y7xxsnjmssvifw2ayvgx9mb1ivz4k"))

(define rust-scoped-tls-1.0.1
  (crate-source "scoped-tls" "1.0.1"
                "15524h04mafihcvfpgxd8f4bgc3k95aclz8grjkg9a0rxcvn9kz1"))

(define rust-scopeguard-1.2.0
  (crate-source "scopeguard" "1.2.0"
                "0jcz9sd47zlsgcnm1hdw0664krxwb5gczlif4qngj2aif8vky54l"))

(define rust-sctk-adwaita-0.10.1
  (crate-source "sctk-adwaita" "0.10.1"
                "1v14vqp7k39jk7pgaibwc06qq9vcmi82k7zlv3qpfvq52w17y9xn"))

(define rust-self-cell-1.3.0
  (crate-source "self_cell" "1.3.0"
                "04x883z7awzkmn5lqb67n51xynrj2pa9339jgq4j1qa94yh2rd1a"))

(define rust-semver-1.0.28
  (crate-source "semver" "1.0.28"
                "1kaimrpy876bcgi8bfj0qqfxk77zm9iz2zhn1hp9hj685z854y4a"))

(define rust-send-wrapper-0.6.0
  (crate-source "send_wrapper" "0.6.0"
                "0wrxzsh9fzgkkkms621ydnz8mj30ilyq299a8cf65jn1y72hw2yd"))

(define rust-serde-1.0.230
  (crate-source "serde" "1.0.230"
                "1agphjlp1ay4cakcyjnniwpyc3kn3k980d3p1k771rqyc2sahdw4"))

(define rust-serde-core-1.0.230
  (crate-source "serde_core" "1.0.230"
                "0a4xgplrx7pi5c4bhr68cgkfw90n9xg6jscnv78kin5hv7sbil8h"))

(define rust-serde-derive-1.0.230
  (crate-source "serde_derive" "1.0.230"
                "0pmqrwi79ni485v1cm8pai5qyvg9kcydapahy2qij7rx9akprbmh"))

(define rust-serde-repr-0.1.21
  (crate-source "serde_repr" "0.1.21"
                "01l987ghc17h1y9cf9xbzmcs77575mbrjf4ca2h70g15vqlicfwd"))

(define rust-shlex-2.0.1
  (crate-source "shlex" "2.0.1"
                "1fjsll1cd7d2bcpdij9kd6w62rpbc7qqzvydvs021vsmr1cxvypq"))

(define rust-signal-hook-registry-1.4.9
  (crate-source "signal-hook-registry" "1.4.9"
                "0d4ah2is73j02mc6n1p738i2r6mjlwx85wp040icv4fjln1qjs78"))

(define rust-simd-adler32-0.3.10
  (crate-source "simd-adler32" "0.3.10"
                "1sny4y2qa5mwyxx5x59ln2p02vsdh92004njlslnx98imjc9489s"))

(define rust-simd-cesu8-1.2.1
  (crate-source "simd_cesu8" "1.2.1"
                "0wrqd06ikm48nf5f3yfamng18brz5k2asz650qp8ljfydj0immji"))

(define rust-simdutf8-0.1.5
  (crate-source "simdutf8" "0.1.5"
                "0vmpf7xaa0dnaikib5jlx6y4dxd3hxqz6l830qb079g7wcsgxag3"))

(define rust-siphasher-1.0.5
  (crate-source "siphasher" "1.0.5"
                "0kj5d26zx3f40r83h0p6zjsypiaqcmkcxnl3a1vy9dmjbnh6ifal"))

(define rust-skrifa-0.49.0
  (crate-source "skrifa" "0.49.0"
                "17bkkdm7ssnndkynpajinhn19pxr5zx97lkx6rgrmbc812v9yid7"))

(define rust-slab-0.4.12
  (crate-source "slab" "0.4.12"
                "1xcwik6s6zbd3lf51kkrcicdq2j4c1fw0yjdai2apy9467i0sy8c"))

(define rust-slotmap-1.1.1
  (crate-source "slotmap" "1.1.1"
                "0f20xf53zaysx9ydzkwwqm6hsjyb8lj2j6amhg57iln3jcy8rmdx"))

(define rust-smallvec-1.16.6
  (crate-source "smallvec" "1.16.6"
                "0nbvgy2346gisl3kj8hh2dxvplhgzysx2mgcj2frbpnm6ljm8i1j"))

(define rust-smithay-client-toolkit-0.19.2
  (crate-source "smithay-client-toolkit" "0.19.2"
                "05h05hg4dn3v6br5jbdbs5nalk076a64s7fn6i01nqzby2hxwmrl"))

(define rust-smithay-client-toolkit-0.20.0
  (crate-source "smithay-client-toolkit" "0.20.0"
                "1h2cacmsh9zpw6sgmap49zx7cqhksfwas91mm40i5cz2ylwdl4h5"))

(define rust-smithay-clipboard-0.7.3
  (crate-source "smithay-clipboard" "0.7.3"
                "09hjm3dyjq4s3nxfzi65bg95hv540fi5zr5xad879xrryw1lqw3i"))

(define rust-smol-str-0.2.2
  (crate-source "smol_str" "0.2.2"
                "1bfylqf2vnqaglw58930vpxm2rfzji5gjp15a2c0kh8aj6v8ylyx"))

(define rust-spirv-0.4.0+sdk-1.4.341.0
  (crate-source "spirv" "0.4.0+sdk-1.4.341.0"
                "0kvlfqliwrrbdca9cpvwy43avimxkmzx4gjbmy34rn7b22liwmyr"))

(define rust-stable-deref-trait-1.2.1
  (crate-source "stable_deref_trait" "1.2.1"
                "15h5h73ppqyhdhx6ywxfj88azmrpml9gl6zp3pwy2malqa6vxqkc"))

(define rust-static-assertions-1.1.0
  (crate-source "static_assertions" "1.1.0"
                "0gsl6xmw10gvn3zs1rv99laj5ig7ylffnh71f9l34js4nr4r7sx2"))

(define rust-strict-num-0.1.1
  (crate-source "strict-num" "0.1.1"
                "0cb7l1vhb8zj90mzm8avlk815k40sql9515s865rqdrdfavvldv6"))

(define rust-syn-2.0.119
  (crate-source "syn" "2.0.119"
                "15vjy620l91a3q4n4f4gzhnflmdr6pnm38v2m6cpk86i8av32a47"))

(define rust-syn-3.0.10
  (crate-source "syn" "3.0.10"
                "0ygaz8ccgap0vb0faifk1xv1p2sayg490r038fab1c57lfzcrsaa"))

(define rust-synstructure-0.14.0
  (crate-source "synstructure" "0.14.0"
                "00kzyz38xqvs7x1dn6rp64y0ckly4m7ywf3qk3qkgqfzs3nh85wh"))

(define rust-sys-locale-0.3.2
  (crate-source "sys-locale" "0.3.2"
                "1i16hq9mkwpzqvixjfy1ph4i2q5klgagjg4hibz6k894l2crmawf"))

(define rust-tempfile-3.27.0
  (crate-source "tempfile" "3.27.0"
                "1gblhnyfjsbg9wjg194n89wrzah7jy3yzgnyzhp56f3v9jd7wj9j"))

(define rust-termcolor-1.4.1
  (crate-source "termcolor" "1.4.1"
                "0mappjh3fj3p2nmrg4y7qv94rchwi9mzmgmfflr8p2awdj7lyy86"))

(define rust-thiserror-1.0.69
  (crate-source "thiserror" "1.0.69"
                "0lizjay08agcr5hs9yfzzj6axs53a2rgx070a1dsi3jpkcrzbamn"))

(define rust-thiserror-2.0.21
  (crate-source "thiserror" "2.0.21"
                "17hq1lh5dyr3bkc7zzjrbrp4qgkvhc48kgq1n5fdxkindaw2rr89"))

(define rust-thiserror-impl-1.0.69
  (crate-source "thiserror-impl" "1.0.69"
                "1h84fmn2nai41cxbhk6pqf46bxqq1b344v8yz089w1chzi76rvjg"))

(define rust-thiserror-impl-2.0.21
  (crate-source "thiserror-impl" "2.0.21"
                "0945n8agp7kg6n6b35yyjb4g5xv2q22vrw15h6jj1nw76a99flgy"))

(define rust-tiff-0.11.3
  (crate-source "tiff" "0.11.3"
                "0lmw68ic77sixk17r4rl2vsv00rqhja3yj2h9p5bcd9x6krylgxn"))

(define rust-tiny-skia-0.11.4
  (crate-source "tiny-skia" "0.11.4"
                "1aq9gd4qh4418g8v08qzakqqggx8hl66qcianl3k5bjdsja37lc3"))

(define rust-tiny-skia-path-0.11.4
  (crate-source "tiny-skia-path" "0.11.4"
                "14ywbdfakvacl6rxxmzbnycplaxpc6i2linh2yqk0sp8qb07z7lw"))

(define rust-tinystr-0.8.5
  (crate-source "tinystr" "0.8.5"
                "06l0g5wy57a43bd1qvk92xd5dpnz3qk949vbx3wmhk8m73141j5b"))

(define rust-tokio-1.54.2
  (crate-source "tokio" "1.54.2"
                "04kksrh2zimyd0177vb379h8v26aqd35y5jiv62mvhl69qyjsw7p"))

(define rust-toml-datetime-1.1.3+spec-1.1.0
  (crate-source "toml_datetime" "1.1.3+spec-1.1.0"
                "0jbfdgsl0vw6f394cifqm62d8q0aiiima891v2i7c8fdhg42agqp"))

(define rust-toml-edit-0.25.21+spec-1.1.0
  (crate-source "toml_edit" "0.25.21+spec-1.1.0"
                "1946x2mzf8x8f05cfw4i7qzj3ij83qjmrc36xi1z6nyy8smpsjc8"))

(define rust-toml-parser-1.1.7+spec-1.1.0
  (crate-source "toml_parser" "1.1.7+spec-1.1.0"
                "06j3yfigg3h1jyxhcyf8vqrb3xbrc5p35a4ipp1nd5ws0ip8vchb"))

(define rust-tracing-0.1.45
  (crate-source "tracing" "0.1.45"
                "0xqysxc81vwqnfxmvj0bvdhn8qcbnjyfzvv78hnspc9j731w8qcj"))

(define rust-tracing-attributes-0.1.32
  (crate-source "tracing-attributes" "0.1.32"
                "0r7gkx80bwbc55hmmwxcz4wgj3s9ml22pbl4fp3rl563ngniigx1"))

(define rust-tracing-core-0.1.37
  (crate-source "tracing-core" "0.1.37"
                "0prisppgkkpsrby6rdzb4llgzb64yvllamxknpnd09198jnnikim"))

(define rust-tree-magic-mini-3.2.2
  (crate-source "tree_magic_mini" "3.2.2"
                "19nm2hkspb8p4gxgk442b1hmbbh9l5fnf7w3nli6rfhw0s85nxmq"))

(define rust-ttf-parser-0.25.1
  (crate-source "ttf-parser" "0.25.1"
                "0cbgqglcwwjg3hirwq6xlza54w04mb5x02kf7zx4hrw50xmr1pyj"))

(define rust-type-map-0.5.1
  (crate-source "type-map" "0.5.1"
                "143v32wwgpymxfy4y8s694vyq0wdi7li4s5dmms5w59nj2yxnc6b"))

(define rust-uds-windows-1.2.1
  (crate-source "uds_windows" "1.2.1"
                "0vidqwwfgn8wyzvbxiqil787b4wyqjia50zpdbbjqx7n8wlgpxpj"))

(define rust-unicode-general-category-1.1.0
  (crate-source "unicode-general-category" "1.1.0"
                "0zv7q4fdnlawjxd75bpxfll33sf3db09xd13sv85pblkq7fkp68b"))

(define rust-unicode-ident-1.0.27
  (crate-source "unicode-ident" "1.0.27"
                "0qv54hz0sxmspjyr162z3435pnyylzjjhx3j4k1s359pqgb59ix2"))

(define rust-unicode-properties-0.1.5
  (crate-source "unicode-properties" "0.1.5"
                "0cqq9jq11jnxr8x8cxa0c1fz5q0k2kz1r00jadsvms10xf3x4flr"))

(define rust-unicode-script-0.5.9
  (crate-source "unicode-script" "0.5.9"
                "1gyaarvyy34wgxsc7943wxk1hzk7xv0rbm3l9i39shh5vdawj15a"))

(define rust-unicode-segmentation-1.14.0
  (crate-source "unicode-segmentation" "1.14.0"
                "1p4dvyvlrnr8fpsbzmbgw9vz3h29ijdzx2vj42rwkj58yz5rnc4d"))

(define rust-unicode-width-0.2.3
  (crate-source "unicode-width" "0.2.3"
                "0mymrsdklcgys4fndds2h2hasij36gyalcqy4nghb4k9hxqq8wfa"))

(define rust-url-2.5.9
  (crate-source "url" "2.5.9"
                "06ivkcv3ljdrp34vlr8n2byyzk7m43q4r3g8ggqhwb5lgd0d437h"))

(define rust-utf8-iter-1.1.0
  (crate-source "utf8_iter" "1.1.0"
                "1w7d0f7xc46qfmb7m6zy5y6in1mblmzbhcyhx766zhkiwp9xjfxg"))

(define rust-utf-types-1.0.0
  (crate-source "utf_types" "1.0.0"
                "1dhbsnxfxxbg9a13anjfax5i7jyd51nkngs5g1r3c2lqhr944frs"))

(define rust-uuid-1.29.3
  (crate-source "uuid" "1.29.3"
                "0r1v5bh3xrdqgrywfmg9yqplyjm018a5gs0345qvvx52zxfv251w"))

(define rust-vello-common-0.4.0
  (crate-source "vello_common" "0.4.0"
                "0rpinbdp4sr9yrmndplp7jbzlzy6viqm90mxq5hlh8iqhl0lg53d"))

(define rust-vello-cpu-0.4.0
  (crate-source "vello_cpu" "0.4.0"
                "1grywgpxdxh5j3f45xyh1gvjs53pi8nh876bhf3smly542vksssx"))

(define rust-version-check-0.9.5
  (crate-source "version_check" "0.9.5"
                "0nhhi4i5x89gm911azqbn7avs9mdacw2i3vcz3cnmz3mv4rqz4hb"))

(define rust-walkdir-2.5.1
  (crate-source "walkdir" "2.5.1"
                "00sl8ykyfwcpr9xwdjh1nawdkjhz0238a398h94n1i2jfidjjbml"))

(define rust-wasm-bindgen-0.2.130
  (crate-source "wasm-bindgen" "0.2.130"
                "071xi9mqha1vdrxsjgndjgcf0azkl8g5yahkn2qbiiynvla1q650"))

(define rust-wasm-bindgen-futures-0.4.80
  (crate-source "wasm-bindgen-futures" "0.4.80"
                "00f5mq5rx8wzbq98svcjbb4r79i7k15d08nb1kb8ldmmghrf052y"))

(define rust-wasm-bindgen-macro-0.2.130
  (crate-source "wasm-bindgen-macro" "0.2.130"
                "1ncfybmdiczbsjz8a257a13k8n7dnl15khvgjrkbzgcslc11m4vf"))

(define rust-wasm-bindgen-macro-support-0.2.130
  (crate-source "wasm-bindgen-macro-support" "0.2.130"
                "0fm58fh6gkhlmi15rhzvcgz35x5s6kkvi9ik3s1vsmg4h11bb91c"))

(define rust-wasm-bindgen-shared-0.2.130
  (crate-source "wasm-bindgen-shared" "0.2.130"
                "17iq85zyk1z7hq533c0apj5ix0y0ks35fbszxv31cl3jk0vrq7rv"))

(define rust-wayland-backend-0.3.17
  (crate-source "wayland-backend" "0.3.17"
                "0y50cw56f09cdcsinbbl94naz91xf7iqaj87s4f7py6zmm71pa9q"))

(define rust-wayland-client-0.31.15
  (crate-source "wayland-client" "0.31.15"
                "0ww0d0r6rn2h0sn8ma1f7zvxj40l6930p07j044nvmqshq7nmhz3"))

(define rust-wayland-csd-frame-0.3.0
  (crate-source "wayland-csd-frame" "0.3.0"
                "0zjcmcqprfzx57hlm741n89ssp4sha5yh5cnmbk2agflvclm0p32"))

(define rust-wayland-cursor-0.31.14
  (crate-source "wayland-cursor" "0.31.14"
                "0kdk7xwj465idk54jf1f24024gdp63wyagca68a176xyh23x2lja"))

(define rust-wayland-protocols-0.32.13
  (crate-source "wayland-protocols" "0.32.13"
                "1dn4injzx1lnmacnhl3q60m743lvshxmmy0aabb2xaixvq9wil13"))

(define rust-wayland-protocols-experimental-20250721.0.1
  (crate-source "wayland-protocols-experimental" "20250721.0.1"
                "1cfbimd2qbbcgv21i3l7kq3pm6lvrjbb7d6pj33sxjld29izi8a0"))

(define rust-wayland-protocols-misc-0.3.12
  (crate-source "wayland-protocols-misc" "0.3.12"
                "1j19dg8h98s153rj2fvbqkghjicdfgjjkr6nvaw0jgpjkrcng5bf"))

(define rust-wayland-protocols-plasma-0.3.12
  (crate-source "wayland-protocols-plasma" "0.3.12"
                "14adi3xgkldbih60705gshlq2lskds5chhsn3znk271cxgqqqv9b"))

(define rust-wayland-protocols-wlr-0.3.12
  (crate-source "wayland-protocols-wlr" "0.3.12"
                "0d424vn2hj27r4gjlshm6hy8fcqysr805jkqdjbwgmrng0pya17b"))

(define rust-wayland-scanner-0.31.11
  (crate-source "wayland-scanner" "0.31.11"
                "1h0al3271l2w124sxlh77s1kmjg0z24ns2mk1vbnfars3d3313ik"))

(define rust-wayland-sys-0.31.11
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "wayland-sys" "0.31.11"
                "1gp3hlkxx13i55lyyi794vnw9a780z3skx0xhj71zr69xwzv5snq"))

(define rust-web-sys-0.3.107
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "web-sys" "0.3.107"
                "125b0y934gyfwjkd60wnqjf2irmx250dar6vwinhzv7mdxcpklfp"))

(define rust-web-time-1.1.0
  (crate-source "web-time" "1.1.0"
                "1fx05yqx83dhx628wb70fyy10yjfq1jpl20qfqhdkymi13rq0ras"))

(define rust-webbrowser-1.2.8
  (crate-source "webbrowser" "1.2.8"
                "0bywxw6xa2ix9a98dvrj330kf7a3v0ry72skc903yzw3mlb15cqk"))

(define rust-weezl-0.1.12
  (crate-source "weezl" "0.1.12"
                "122a1dhha6cib5az4ihcqlh60ns2bi6rskdv875p94lbvj6wk2m2"))

(define rust-wgpu-30.0.2
  (crate-source "wgpu" "30.0.2"
                "03l12dlddhb6ykf87pvhdj4bq8f66iswhrhsj83n43i5akbc6vql"))

(define rust-wgpu-core-30.0.2
  (crate-source "wgpu-core" "30.0.2"
                "06igqs7814jm479g5paq4fzvid9a9cl8bdch031hiwlrxsi1srmd"))

(define rust-wgpu-core-deps-apple-30.0.2
  (crate-source "wgpu-core-deps-apple" "30.0.2"
                "05nzakbhzypl00bsmzgfxmc8qhmpyvd00wsjxzlzyfg0mqj2ygvx"))

(define rust-wgpu-core-deps-emscripten-30.0.2
  (crate-source "wgpu-core-deps-emscripten" "30.0.2"
                "1l856p539k0i54x2ky394lgsq4smcwz2kpwn9zffjni1pn9z1k2m"))

(define rust-wgpu-core-deps-wasm-30.0.2
  (crate-source "wgpu-core-deps-wasm" "30.0.2"
                "0mnv0gpgi10k6rzcmm3rx421pfi75rz73jrw3vk0abcnp6p463xj"))

(define rust-wgpu-core-deps-windows-linux-android-30.0.2
  (crate-source "wgpu-core-deps-windows-linux-android" "30.0.2"
                "1p1bbx0w9gxd23ih16jnxb7yq0agds749i6c9r2msb1nla7v0c8k"))

(define rust-wgpu-hal-30.0.2
  (crate-source "wgpu-hal" "30.0.2"
                "1zqki18jldyziliiidgs0n44kyla0bhrvc7xm90y2n1n8pz54x55"))

(define rust-wgpu-naga-bridge-30.0.2
  (crate-source "wgpu-naga-bridge" "30.0.2"
                "17w66nvvhx7vp4lz8r97mpxjvwv4xjwd4b4ymi0cvmxad2njx9j4"))

(define rust-wgpu-types-30.0.2
  (crate-source "wgpu-types" "30.0.2"
                "1rjrhq2nf2bskj8aajxg6kq2cwdjmwrkypn2p2gvfnhgsl5yxxm9"))

(define rust-winapi-0.3.9
  (crate-source "winapi" "0.3.9"
                "06gl025x418lchw1wxj64ycr7gha83m44cjr5sarhynd9xkrm0sw"))

(define rust-winapi-i686-pc-windows-gnu-0.4.0
  (crate-source "winapi-i686-pc-windows-gnu" "0.4.0"
                "1dmpa6mvcvzz16zg6d5vrfy4bxgg541wxrcip7cnshi06v38ffxc"))

(define rust-winapi-util-0.1.11
  (crate-source "winapi-util" "0.1.11"
                "08hdl7mkll7pz8whg869h58c1r9y7in0w0pk8fm24qc77k0b39y2"))

(define rust-winapi-x86-64-pc-windows-gnu-0.4.0
  (crate-source "winapi-x86_64-pc-windows-gnu" "0.4.0"
                "0gqq64czqb64kskjryj8isp62m2sgvx25yyj3kpc2myh85w24bki"))

(define rust-windows-0.62.2
  (crate-source "windows" "0.62.2"
                "10457l9ihrbw8j79z2v4plyjxkf6xvb5npd0lqwmkh702gpaszsj"))

(define rust-windows-collections-0.3.2
  (crate-source "windows-collections" "0.3.2"
                "0436rjbkqn3j9m2v2lcmwwk0l3n2r57yvqb7fcy4m8d8y5ddkci3"))

(define rust-windows-core-0.62.2
  (crate-source "windows-core" "0.62.2"
                "1swxpv1a8qvn3bkxv8cn663238h2jccq35ff3nsj61jdsca3ms5q"))

(define rust-windows-future-0.3.2
  (crate-source "windows-future" "0.3.2"
                "1jq5qs2dwzf6rl60f8gr49z2mifxsrdh4y4yfdws467ya41gkmp1"))

(define rust-windows-implement-0.60.2
  (crate-source "windows-implement" "0.60.2"
                "1psxhmklzcf3wjs4b8qb42qb6znvc142cb5pa74rsyxm1822wgh5"))

(define rust-windows-interface-0.59.3
  (crate-source "windows-interface" "0.59.3"
                "0n73cwrn4247d0axrk7gjp08p34x1723483jxjxjdfkh4m56qc9z"))

(define rust-windows-link-0.2.1
  (crate-source "windows-link" "0.2.1"
                "1rag186yfr3xx7piv5rg8b6im2dwcf8zldiflvb22xbzwli5507h"))

(define rust-windows-link-0.100.0
  (crate-source "windows-link" "0.100.0"
                "05blgwy6jw9q0nqqb6sygphkpaqb03yc6l2c2jq5i277gxydwfcv"))

(define rust-windows-link-0.101.0
  (crate-source "windows-link" "0.101.0"
                "1r5w8y4aj42j1ikqw3axgxsgmmgqx9irl1k55g3418jkmqm7prgl"))

(define rust-windows-numerics-0.3.1
  (crate-source "windows-numerics" "0.3.1"
                "09hgbg8pf89r4090yyhh9q29ppi7yyxkgmga9ascshy19a240bkf"))

(define rust-windows-result-0.4.1
  (crate-source "windows-result" "0.4.1"
                "1d9yhmrmmfqh56zlj751s5wfm9a2aa7az9rd7nn5027nxa4zm0bp"))

(define rust-windows-strings-0.5.1
  (crate-source "windows-strings" "0.5.1"
                "14bhng9jqv4fyl7lqjz3az7vzh8pw0w4am49fsqgcz67d67x0dvq"))

(define rust-windows-sys-0.52.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "windows-sys" "0.52.0"
                "0gd3v4ji88490zgb6b5mq5zgbvwv7zx1ibn8v3x83rwcdbryaar8"))

(define rust-windows-sys-0.59.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "windows-sys" "0.59.0"
                "0fw5672ziw8b3zpmnbp9pdv1famk74f1l9fcbc3zsrzdg56vqf0y"))

(define rust-windows-sys-0.61.2
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "windows-sys" "0.61.2"
                "1z7k3y9b6b5h52kid57lvmvm05362zv1v8w0gc7xyv5xphlp44xf"))

(define rust-windows-sys-0.101.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "windows-sys" "0.101.0"
                "0b01sbrijg62hhmnpxiv8c35n24k1n7pbxipfk4691j5bygxzlpf"))

(define rust-windows-targets-0.52.6
  (crate-source "windows-targets" "0.52.6"
                "0wwrx625nwlfp7k93r2rra568gad1mwd888h1jwnl0vfg5r4ywlv"))

(define rust-windows-threading-0.2.1
  (crate-source "windows-threading" "0.2.1"
                "0dsvsy33vxs0153z4n39sqkzx382cjjkrd46rb3z3zfak5dvsj9r"))

(define rust-windows-aarch64-gnullvm-0.52.6
  (crate-source "windows_aarch64_gnullvm" "0.52.6"
                "1lrcq38cr2arvmz19v32qaggvj8bh1640mdm9c2fr877h0hn591j"))

(define rust-windows-aarch64-msvc-0.52.6
  (crate-source "windows_aarch64_msvc" "0.52.6"
                "0sfl0nysnz32yyfh773hpi49b1q700ah6y7sacmjbqjjn5xjmv09"))

(define rust-windows-i686-gnu-0.52.6
  (crate-source "windows_i686_gnu" "0.52.6"
                "02zspglbykh1jh9pi7gn8g1f97jh1rrccni9ivmrfbl0mgamm6wf"))

(define rust-windows-i686-gnullvm-0.52.6
  (crate-source "windows_i686_gnullvm" "0.52.6"
                "0rpdx1537mw6slcpqa0rm3qixmsb79nbhqy5fsm3q2q9ik9m5vhf"))

(define rust-windows-i686-msvc-0.52.6
  (crate-source "windows_i686_msvc" "0.52.6"
                "0rkcqmp4zzmfvrrrx01260q3xkpzi6fzi2x2pgdcdry50ny4h294"))

(define rust-windows-x86-64-gnu-0.52.6
  (crate-source "windows_x86_64_gnu" "0.52.6"
                "0y0sifqcb56a56mvn7xjgs8g43p33mfqkd8wj1yhrgxzma05qyhl"))

(define rust-windows-x86-64-gnullvm-0.52.6
  (crate-source "windows_x86_64_gnullvm" "0.52.6"
                "03gda7zjx1qh8k9nnlgb7m3w3s1xkysg55hkd1wjch8pqhyv5m94"))

(define rust-windows-x86-64-msvc-0.52.6
  (crate-source "windows_x86_64_msvc" "0.52.6"
                "1v7rb5cibyzx8vak29pdrk8nx9hycsjs4w0jgms08qk49jl6v7sq"))

(define rust-winit-0.30.13
  (crate-source "winit" "0.30.13"
                "13cpylyvdl066fivncw96pn29y15rhzlqba73sym10wziajmyxd6"))

(define rust-winnow-1.0.5
  (crate-source "winnow" "1.0.5"
                "1vvs4zmisyxxp1igpjpi87z26d6wl3q98shcvx68gazhklcr6fwc"))

(define rust-wio-0.2.2
  (crate-source "wio" "0.2.2"
                "199p404fp96w1f1c93bf1jrvaqwypxf3hmmldhww4jk4yhr9j4jx"))

(define rust-wl-clipboard-rs-0.9.5
  (crate-source "wl-clipboard-rs" "0.9.5"
                "0j38mackj73qzdvvzk3y1csq6awvy8baqj3lg97qdpmgp31pm74m"))

(define rust-writeable-0.6.4
  (crate-source "writeable" "0.6.4"
                "1p3r4s4wbf3dksfpj3xyrn7id5p0f7r74mj6qx6ngjfd6cm2vn1s"))

(define rust-x11-dl-2.21.0
  (crate-source "x11-dl" "2.21.0"
                "0vsiq62xpcfm0kn9zjw5c9iycvccxl22jya8wnk18lyxzqj5jwrq"))

(define rust-x11rb-0.13.2
  (crate-source "x11rb" "0.13.2"
                "053lvnaw9ycbl791mgwly2hw27q6vqgzrb1y5kz1as52wmdsm4wr"))

(define rust-x11rb-protocol-0.13.2
  (crate-source "x11rb-protocol" "0.13.2"
                "1g81cznbyn522b0fbis0i44wh3adad2vhsz5pzf99waf3sbc4vza"))

(define rust-xcursor-0.3.12
  (crate-source "xcursor" "0.3.12"
                "1b4s2ydd2l7a2n4c60lhzip6dbzx4sygjdwvvkkh41ac4y6nwfh8"))

(define rust-xkbcommon-dl-0.4.2
  (crate-source "xkbcommon-dl" "0.4.2"
                "1iai0r3b5skd9vbr8z5b0qixiz8jblzfm778ddm8ba596a0dwffh"))

(define rust-xkeysym-0.2.1
  (crate-source "xkeysym" "0.2.1"
                "0mksx670cszyd7jln6s7dhkw11hdfv7blwwr3isq98k22ljh1k5r"))

(define rust-xml-rs-0.8.29
  (crate-source "xml-rs" "0.8.29"
                "19y8s93sh2dx21bqlpagkixld2c66f3rln0j9k4k7zqxxnrgjl74"))

(define rust-yeslogic-fontconfig-sys-6.0.2
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "yeslogic-fontconfig-sys" "6.0.2"
                "09326fcs9n8iyhvx8c2q9s80y6m6dc6s490fxn6pvfad20sj08xj"))

(define rust-yoke-0.8.4
  (crate-source "yoke" "0.8.4"
                "1cs06ci8h7pdhr3wzwrnslmc0cb9fhd571awsbdvf063yvyg6zj1"))

(define rust-yoke-derive-0.8.4
  (crate-source "yoke-derive" "0.8.4"
                "0wbdvvdv9birwxrr9ynxj0k7as0f0ci7ihhck34yi09nvgibv3pc"))

(define rust-zbus-5.19.0
  (crate-source "zbus" "5.19.0"
                "01sram5sgwsg3x8mghx77cjbsfa2c10mar7fnzj23d2w0xybxd2x"))

(define rust-zbus-lockstep-0.5.2
  (crate-source "zbus-lockstep" "0.5.2"
                "0qsqsk67c2vpg26rp0x0ya0cv92fs11r92kjg1sln23s442xx639"))

(define rust-zbus-lockstep-macros-0.5.2
  (crate-source "zbus-lockstep-macros" "0.5.2"
                "1853gk2fymvr2yaird9jpvz4mdp6ms8zmy6dr19payrsgwv0bnhh"))

(define rust-zbus-macros-5.19.0
  (crate-source "zbus_macros" "5.19.0"
                "0h4gr26kyhdyn503rgg8h44sjxm8d6n8qbzpd0cdzrmd15fn7419"))

(define rust-zbus-names-4.3.5
  (crate-source "zbus_names" "4.3.5"
                "1pc8w0m4g8k6f13c2by67fvnc06xib84gw58ivhmjymd9sz14al1"))

(define rust-zbus-xml-5.2.1
  (crate-source "zbus_xml" "5.2.1"
                "0ak849z0h42zrfvgmddsbim1abiq8vjp9n6w2s90mjh13816qn6i"))

(define rust-zcheapstr-1.4.0
  (crate-source "zcheapstr" "1.4.0"
                "01q9pmgvra3m4l4cawnlzc3431qvyrn6xf4p64y80pdpciqlx8rd"))

(define rust-zerocopy-0.8.66
  (crate-source "zerocopy" "0.8.66"
                "0apldxqs5yj8qq99ldlsb8cbfjix9f2n1bq8qb38rz0lxrmaia6b"))

(define rust-zerocopy-derive-0.8.66
  (crate-source "zerocopy-derive" "0.8.66"
                "152zqmh8f9dw9r8aifajs9q24i3pz4108ybj8p5wzcyfjqxwm6zq"))

(define rust-zerofrom-0.1.8
  (crate-source "zerofrom" "0.1.8"
                "0wjjdj7gdmd0iq91gzkxl7dlv0nhkk80l4bmdpzh3a1yh48mmh0f"))

(define rust-zerofrom-derive-0.1.8
  (crate-source "zerofrom-derive" "0.1.8"
                "0jhdy4p9c6ja3dynsdck14g2iilq8ai5ch6nsi455x67ys1lcnzp"))

(define rust-zerotrie-0.2.5
  (crate-source "zerotrie" "0.2.5"
                "0gss16krjzk22m57dz5hkdjg99ibj6pa41qr68na7w1jpp1nk8jf"))

(define rust-zerovec-0.11.9
  (crate-source "zerovec" "0.11.9"
                "0h3amsfmvqx93grkpy576z5r7nwfxx9bvvd8gq66g8g9rycjg2pm"))

(define rust-zerovec-derive-0.11.7
  (crate-source "zerovec-derive" "0.11.7"
                "0ypr1gq2nvb4mvwawcgyknbn408dsjcy3qhsrllxjf3pykdksx63"))

(define rust-zlib-rs-0.6.9
  (crate-source "zlib-rs" "0.6.9"
                "1b2885zgfabfsn9i8xs9fh9j3l18w85h6wfk6kfxjxnpjn4r2xma"))

(define rust-zune-core-0.5.4
  (crate-source "zune-core" "0.5.4"
                "065cmk640gqh6wvaqqgfskg9a55byf58kg05n1bb877l8vhmx9n1"))

(define rust-zune-jpeg-0.5.15
  (crate-source "zune-jpeg" "0.5.15"
                "15kjpn6pywxlwb8w5irfd68x31wi3mb4y1da8bqh7havh5drvg17"))

(define rust-zvariant-5.15.1
  (crate-source "zvariant" "5.15.1"
                "1dzvl7la92pc8qyaw9pgfpxgqhy6rn285yscnsn03dm4srn6vgw0"))

(define rust-zvariant-derive-5.15.1
  (crate-source "zvariant_derive" "5.15.1"
                "0va8dm4k7rk2iar573lkzfap8g2v2dinw4zcxasm9jx1dd2p49pg"))

(define rust-zvariant-utils-4.2.0
  (crate-source "zvariant_utils" "4.2.0"
                "18q80094ci64myzvcp0g2l3c6mnx7b3hsii8lfabc853c51jkl5s"))

(define-cargo-inputs lookup-grt-inputs
                     (grt =>
                       (list rust-ab-glyph-0.2.33
                             rust-ab-glyph-rasterizer-0.1.10
                             rust-accesskit-0.25.2
                             rust-accesskit-atspi-common-0.21.2
                             rust-accesskit-consumer-0.39.3
                             rust-accesskit-ios-0.3.0
                             rust-accesskit-macos-0.27.3
                             rust-accesskit-unix-0.24.2
                             rust-accesskit-windows-0.35.3
                             rust-accesskit-winit-0.34.3
                             rust-adler2-2.0.1
                             rust-ahash-0.8.17
                             rust-allocator-api2-0.2.22
                             rust-android-activity-0.6.1
                             rust-android-properties-0.2.2
                             rust-android-system-properties-0.1.7
                             rust-arboard-3.7.0
                             rust-arrayref-0.3.9
                             rust-arrayvec-0.7.9
                             rust-as-raw-xcb-connection-1.0.1
                             rust-ash-0.38.0+1.3.281
                             rust-async-broadcast-0.7.2
                             rust-async-channel-2.5.0
                             rust-async-executor-1.14.1
                             rust-async-io-2.6.0
                             rust-async-lock-3.5.0
                             rust-async-process-2.6.0
                             rust-async-recursion-1.2.0
                             rust-async-signal-0.2.15
                             rust-async-task-4.8.0
                             rust-async-trait-0.1.92
                             rust-atomic-waker-1.1.2
                             rust-atspi-0.29.0
                             rust-atspi-common-0.13.0
                             rust-atspi-proxies-0.13.0
                             rust-autocfg-1.5.2
                             rust-bit-set-0.10.0
                             rust-bit-vec-0.9.1
                             rust-bitflags-1.3.2
                             rust-bitflags-2.13.2
                             rust-block2-0.5.1
                             rust-block2-0.6.2
                             rust-blocking-1.7.0
                             rust-bumpalo-3.20.4
                             rust-bytemuck-1.25.2
                             rust-bytemuck-derive-1.12.1
                             rust-byteorder-1.5.1
                             rust-byteorder-lite-0.1.0
                             rust-calloop-0.13.0
                             rust-calloop-0.14.5
                             rust-calloop-wayland-source-0.3.0
                             rust-calloop-wayland-source-0.4.2
                             rust-cc-1.14.0
                             rust-cfg-if-1.0.5
                             rust-cfg-aliases-0.2.2
                             rust-cgl-0.3.2
                             rust-clipboard-win-5.5.0
                             rust-codespan-reporting-0.13.1
                             rust-color-0.3.3
                             rust-concurrent-queue-2.5.0
                             rust-core-foundation-0.9.4
                             rust-core-foundation-sys-0.8.7
                             rust-core-graphics-0.23.2
                             rust-core-graphics-types-0.1.3
                             rust-core-text-20.1.0
                             rust-crc32fast-1.5.6
                             rust-crossbeam-utils-0.8.23
                             rust-crunchy-0.2.4
                             rust-cursor-icon-1.2.0
                             rust-dirs-6.0.0
                             rust-dirs-7.0.0
                             rust-dirs-sys-0.5.0
                             rust-dispatch-0.2.0
                             rust-dispatch2-0.3.1
                             rust-displaydoc-0.2.7
                             rust-dlib-0.5.3
                             rust-document-features-0.2.12
                             rust-downcast-rs-1.2.1
                             rust-dpi-0.1.2
                             rust-dwrote-0.11.5
                             rust-ecolor-0.38.0
                             rust-eframe-0.38.0
                             rust-egui-0.38.0
                             rust-egui-wgpu-0.38.0
                             rust-egui-winit-0.38.0
                             rust-egui-glow-0.38.0
                             rust-egui-system-font-provider-0.38.0
                             rust-either-1.19.0
                             rust-emath-0.38.0
                             rust-endi-1.1.1
                             rust-enumflags2-0.7.12
                             rust-enumflags2-derive-0.7.12
                             rust-epaint-0.38.0
                             rust-epaint-default-fonts-0.38.0
                             rust-equivalent-1.0.3
                             rust-errno-0.3.15
                             rust-error-code-3.4.0
                             rust-euclid-0.22.14
                             rust-event-listener-5.4.2
                             rust-event-listener-strategy-0.5.4
                             rust-fastrand-2.5.0
                             rust-fax-0.2.7
                             rust-fdeflate-0.3.7
                             rust-fearless-simd-1.3.0
                             rust-fearless-simd-macros-0.1.0
                             rust-find-msvc-tools-0.1.18
                             rust-fixedbitset-0.5.9
                             rust-flate2-1.1.11
                             rust-float-ord-0.3.2
                             rust-foldhash-0.1.5
                             rust-foldhash-0.2.0
                             rust-font-kit-0.14.3
                             rust-font-types-0.12.7
                             rust-fontique-0.13.0
                             rust-foreign-types-0.5.0
                             rust-foreign-types-macros-0.2.4
                             rust-foreign-types-shared-0.3.1
                             rust-form-urlencoded-1.2.3
                             rust-freetype-sys-0.20.1
                             rust-futures-core-0.3.34
                             rust-futures-io-0.3.34
                             rust-futures-lite-2.7.0
                             rust-futures-macro-0.3.34
                             rust-futures-task-0.3.34
                             rust-futures-util-0.3.34
                             rust-gethostname-1.1.0
                             rust-getrandom-0.4.4
                             rust-gl-generator-0.14.0
                             rust-glifo-0.5.0
                             rust-glow-0.17.0
                             rust-glutin-0.32.3
                             rust-glutin-winit-0.5.0
                             rust-glutin-egl-sys-0.7.1
                             rust-glutin-glx-sys-0.6.1
                             rust-glutin-wgl-sys-0.6.1
                             rust-gpu-allocator-0.28.0
                             rust-guillotiere-0.7.0
                             rust-half-2.7.1
                             rust-harfrust-0.15.0
                             rust-hashbrown-0.15.5
                             rust-hashbrown-0.16.1
                             rust-hashbrown-0.17.2
                             rust-hermit-abi-0.5.3
                             rust-hex-0.4.3
                             rust-icu-collections-2.4.0
                             rust-icu-locale-core-2.4.0
                             rust-icu-normalizer-2.4.0
                             rust-icu-normalizer-data-2.4.0
                             rust-icu-properties-2.4.0
                             rust-icu-properties-data-2.4.0
                             rust-icu-provider-2.4.0
                             rust-idna-1.1.0
                             rust-idna-adapter-1.2.2
                             rust-image-0.25.10
                             rust-indexmap-2.15.0
                             rust-itertools-0.15.0
                             rust-jni-0.22.5
                             rust-jni-macros-0.22.5
                             rust-jni-sys-0.3.1
                             rust-jni-sys-0.4.1
                             rust-jni-sys-macros-0.4.1
                             rust-jobserver-0.1.35
                             rust-js-sys-0.3.107
                             rust-khronos-egl-6.0.0
                             rust-khronos-api-3.1.0
                             rust-kurbo-0.13.1
                             rust-lazy-static-1.5.1
                             rust-libc-0.2.191
                             rust-libloading-0.8.9
                             rust-libm-0.2.16
                             rust-libredox-0.1.25
                             rust-linebender-resource-handle-0.1.1
                             rust-linux-raw-sys-0.4.15
                             rust-linux-raw-sys-0.12.1
                             rust-litemap-0.8.3
                             rust-litrs-1.1.0
                             rust-lock-api-0.4.14
                             rust-log-0.4.35
                             rust-memchr-2.8.4
                             rust-memmap2-0.9.12
                             rust-memoffset-0.9.1
                             rust-miniz-oxide-0.8.9
                             rust-miniz-oxide-0.9.1
                             rust-moxcms-0.8.2
                             rust-naga-30.0.2
                             rust-naga-types-30.0.2
                             rust-ndk-0.9.0
                             rust-ndk-context-0.1.1
                             rust-ndk-sys-0.6.0+11769913
                             rust-nohash-hasher-0.2.0
                             rust-nom-8.0.0
                             rust-num-traits-0.2.19
                             rust-num-enum-0.7.6
                             rust-num-enum-derive-0.7.6
                             rust-objc-sys-0.3.5
                             rust-objc2-0.5.3
                             rust-objc2-0.6.5
                             rust-objc2-app-kit-0.2.2
                             rust-objc2-app-kit-0.3.2
                             rust-objc2-cloud-kit-0.2.2
                             rust-objc2-contacts-0.2.2
                             rust-objc2-core-data-0.2.2
                             rust-objc2-core-foundation-0.3.2
                             rust-objc2-core-graphics-0.3.2
                             rust-objc2-core-image-0.2.2
                             rust-objc2-core-location-0.2.2
                             rust-objc2-core-text-0.3.2
                             rust-objc2-encode-4.1.0
                             rust-objc2-foundation-0.2.2
                             rust-objc2-foundation-0.3.2
                             rust-objc2-io-surface-0.3.2
                             rust-objc2-link-presentation-0.2.2
                             rust-objc2-metal-0.2.2
                             rust-objc2-metal-0.3.2
                             rust-objc2-quartz-core-0.2.2
                             rust-objc2-quartz-core-0.3.2
                             rust-objc2-symbols-0.2.2
                             rust-objc2-ui-kit-0.2.2
                             rust-objc2-ui-kit-0.3.2
                             rust-objc2-uniform-type-identifiers-0.2.2
                             rust-objc2-user-notifications-0.2.2
                             rust-once-cell-1.21.4
                             rust-option-ext-0.2.0
                             rust-orbclient-0.3.55
                             rust-ordered-float-5.5.1
                             rust-ordered-stream-0.2.0
                             rust-os-pipe-1.2.4
                             rust-owned-ttf-parser-0.25.3
                             rust-parking-2.2.1
                             rust-parking-lot-0.12.5
                             rust-parking-lot-core-0.9.12
                             rust-parlance-0.1.2
                             rust-pathfinder-geometry-0.5.1
                             rust-pathfinder-simd-0.5.7
                             rust-peniko-0.6.1
                             rust-percent-encoding-2.3.2
                             rust-petgraph-0.8.3
                             rust-phf-0.14.0
                             rust-phf-generator-0.14.0
                             rust-phf-macros-0.14.0
                             rust-phf-shared-0.14.0
                             rust-pin-project-1.2.0
                             rust-pin-project-internal-1.2.0
                             rust-pin-project-lite-0.2.19
                             rust-piper-0.2.5
                             rust-pkg-config-0.3.34
                             rust-plain-0.2.3
                             rust-png-0.18.1
                             rust-poll-promise-0.3.0
                             rust-polling-3.12.0
                             rust-pollster-1.0.3
                             rust-polycool-0.4.0
                             rust-portable-atomic-1.15.0
                             rust-portable-atomic-util-0.2.8
                             rust-potential-utf-0.1.6
                             rust-presser-0.3.1
                             rust-proc-macro-crate-3.5.0
                             rust-proc-macro2-1.0.107
                             rust-profiling-1.0.18
                             rust-pxfm-0.2.2
                             rust-quick-error-2.0.1
                             rust-quick-xml-0.41.0
                             rust-quote-1.0.47
                             rust-r-efi-7.2.0
                             rust-range-alloc-0.1.5
                             rust-raw-window-handle-0.6.2
                             rust-raw-window-metal-1.1.0
                             rust-read-fonts-0.46.0
                             rust-redox-syscall-0.4.1
                             rust-redox-syscall-0.5.18
                             rust-redox-syscall-0.9.5
                             rust-redox-users-0.5.3
                             rust-renderdoc-sys-1.1.0
                             rust-roxmltree-0.21.3
                             rust-rustc-hash-1.1.0
                             rust-rustc-hash-2.1.4
                             rust-rustc-version-0.4.1
                             rust-rustix-0.38.44
                             rust-rustix-1.1.6
                             rust-rustversion-1.0.23
                             rust-same-file-1.0.6
                             rust-scoped-tls-1.0.1
                             rust-scopeguard-1.2.0
                             rust-sctk-adwaita-0.10.1
                             rust-self-cell-1.3.0
                             rust-semver-1.0.28
                             rust-send-wrapper-0.6.0
                             rust-serde-1.0.230
                             rust-serde-core-1.0.230
                             rust-serde-derive-1.0.230
                             rust-serde-repr-0.1.21
                             rust-shlex-2.0.1
                             rust-signal-hook-registry-1.4.9
                             rust-simd-adler32-0.3.10
                             rust-simd-cesu8-1.2.1
                             rust-simdutf8-0.1.5
                             rust-siphasher-1.0.5
                             rust-skrifa-0.49.0
                             rust-slab-0.4.12
                             rust-slotmap-1.1.1
                             rust-smallvec-1.16.6
                             rust-smithay-client-toolkit-0.19.2
                             rust-smithay-client-toolkit-0.20.0
                             rust-smithay-clipboard-0.7.3
                             rust-smol-str-0.2.2
                             rust-spirv-0.4.0+sdk-1.4.341.0
                             rust-stable-deref-trait-1.2.1
                             rust-static-assertions-1.1.0
                             rust-strict-num-0.1.1
                             rust-syn-2.0.119
                             rust-syn-3.0.10
                             rust-synstructure-0.14.0
                             rust-sys-locale-0.3.2
                             rust-tempfile-3.27.0
                             rust-termcolor-1.4.1
                             rust-thiserror-1.0.69
                             rust-thiserror-2.0.21
                             rust-thiserror-impl-1.0.69
                             rust-thiserror-impl-2.0.21
                             rust-tiff-0.11.3
                             rust-tiny-skia-0.11.4
                             rust-tiny-skia-path-0.11.4
                             rust-tinystr-0.8.5
                             rust-tokio-1.54.2
                             rust-toml-datetime-1.1.3+spec-1.1.0
                             rust-toml-edit-0.25.21+spec-1.1.0
                             rust-toml-parser-1.1.7+spec-1.1.0
                             rust-tracing-0.1.45
                             rust-tracing-attributes-0.1.32
                             rust-tracing-core-0.1.37
                             rust-tree-magic-mini-3.2.2
                             rust-ttf-parser-0.25.1
                             rust-type-map-0.5.1
                             rust-uds-windows-1.2.1
                             rust-unicode-general-category-1.1.0
                             rust-unicode-ident-1.0.27
                             rust-unicode-properties-0.1.5
                             rust-unicode-script-0.5.9
                             rust-unicode-segmentation-1.14.0
                             rust-unicode-width-0.2.3
                             rust-url-2.5.9
                             rust-utf8-iter-1.1.0
                             rust-utf-types-1.0.0
                             rust-uuid-1.29.3
                             rust-vello-common-0.4.0
                             rust-vello-cpu-0.4.0
                             rust-version-check-0.9.5
                             rust-walkdir-2.5.1
                             rust-wasm-bindgen-0.2.130
                             rust-wasm-bindgen-futures-0.4.80
                             rust-wasm-bindgen-macro-0.2.130
                             rust-wasm-bindgen-macro-support-0.2.130
                             rust-wasm-bindgen-shared-0.2.130
                             rust-wayland-backend-0.3.17
                             rust-wayland-client-0.31.15
                             rust-wayland-csd-frame-0.3.0
                             rust-wayland-cursor-0.31.14
                             rust-wayland-protocols-0.32.13
                             rust-wayland-protocols-experimental-20250721.0.1
                             rust-wayland-protocols-misc-0.3.12
                             rust-wayland-protocols-plasma-0.3.12
                             rust-wayland-protocols-wlr-0.3.12
                             rust-wayland-scanner-0.31.11
                             rust-wayland-sys-0.31.11
                             rust-web-sys-0.3.107
                             rust-web-time-1.1.0
                             rust-webbrowser-1.2.8
                             rust-weezl-0.1.12
                             rust-wgpu-30.0.2
                             rust-wgpu-core-30.0.2
                             rust-wgpu-core-deps-apple-30.0.2
                             rust-wgpu-core-deps-emscripten-30.0.2
                             rust-wgpu-core-deps-wasm-30.0.2
                             rust-wgpu-core-deps-windows-linux-android-30.0.2
                             rust-wgpu-hal-30.0.2
                             rust-wgpu-naga-bridge-30.0.2
                             rust-wgpu-types-30.0.2
                             rust-winapi-0.3.9
                             rust-winapi-i686-pc-windows-gnu-0.4.0
                             rust-winapi-util-0.1.11
                             rust-winapi-x86-64-pc-windows-gnu-0.4.0
                             rust-windows-0.62.2
                             rust-windows-collections-0.3.2
                             rust-windows-core-0.62.2
                             rust-windows-future-0.3.2
                             rust-windows-implement-0.60.2
                             rust-windows-interface-0.59.3
                             rust-windows-link-0.2.1
                             rust-windows-link-0.100.0
                             rust-windows-link-0.101.0
                             rust-windows-numerics-0.3.1
                             rust-windows-result-0.4.1
                             rust-windows-strings-0.5.1
                             rust-windows-sys-0.52.0
                             rust-windows-sys-0.59.0
                             rust-windows-sys-0.61.2
                             rust-windows-sys-0.101.0
                             rust-windows-targets-0.52.6
                             rust-windows-threading-0.2.1
                             rust-windows-aarch64-gnullvm-0.52.6
                             rust-windows-aarch64-msvc-0.52.6
                             rust-windows-i686-gnu-0.52.6
                             rust-windows-i686-gnullvm-0.52.6
                             rust-windows-i686-msvc-0.52.6
                             rust-windows-x86-64-gnu-0.52.6
                             rust-windows-x86-64-gnullvm-0.52.6
                             rust-windows-x86-64-msvc-0.52.6
                             rust-winit-0.30.13
                             rust-winnow-1.0.5
                             rust-wio-0.2.2
                             rust-wl-clipboard-rs-0.9.5
                             rust-writeable-0.6.4
                             rust-x11-dl-2.21.0
                             rust-x11rb-0.13.2
                             rust-x11rb-protocol-0.13.2
                             rust-xcursor-0.3.12
                             rust-xkbcommon-dl-0.4.2
                             rust-xkeysym-0.2.1
                             rust-xml-rs-0.8.29
                             rust-yeslogic-fontconfig-sys-6.0.2
                             rust-yoke-0.8.4
                             rust-yoke-derive-0.8.4
                             rust-zbus-5.19.0
                             rust-zbus-lockstep-0.5.2
                             rust-zbus-lockstep-macros-0.5.2
                             rust-zbus-macros-5.19.0
                             rust-zbus-names-4.3.5
                             rust-zbus-xml-5.2.1
                             rust-zcheapstr-1.4.0
                             rust-zerocopy-0.8.66
                             rust-zerocopy-derive-0.8.66
                             rust-zerofrom-0.1.8
                             rust-zerofrom-derive-0.1.8
                             rust-zerotrie-0.2.5
                             rust-zerovec-0.11.9
                             rust-zerovec-derive-0.11.7
                             rust-zlib-rs-0.6.9
                             rust-zune-core-0.5.4
                             rust-zune-jpeg-0.5.15
                             rust-zvariant-5.15.1
                             rust-zvariant-derive-5.15.1
                             rust-zvariant-utils-4.2.0)))
