(global.webpackJsonp = global.webpackJsonp || []).push([ [ "colorui/components/cu-custom" ], {
    "15fb": function(t, n, o) {
        "use strict";
        o.r(n);
        var e = o("8c9e"), c = o("db4b");
        for (var a in c) [ "default" ].indexOf(a) < 0 && function(t) {
            o.d(n, t, function() {
                return c[t];
            });
        }(a);
        var u = o("828b"), r = Object(u.a)(c.default, e.b, e.c, !1, null, null, null, !1, e.a, void 0);
        n.default = r.exports;
    },
    "8c9e": function(t, n, o) {
        "use strict";
        o.d(n, "b", function() {
            return e;
        }), o.d(n, "c", function() {
            return c;
        }), o.d(n, "a", function() {});
        var e = function() {
            this.$createElement;
            this._self._c;
        }, c = [];
    },
    db4b: function(t, n, o) {
        "use strict";
        o.r(n);
        var e = o("f90c"), c = o.n(e);
        for (var a in e) [ "default" ].indexOf(a) < 0 && function(t) {
            o.d(n, t, function() {
                return e[t];
            });
        }(a);
        n.default = c.a;
    },
    f90c: function(t, n, o) {
        "use strict";
        (function(t) {
            Object.defineProperty(n, "__esModule", {
                value: !0
            }), n.default = void 0;
            var o = {
                data: function() {
                    return {
                        StatusBar: this.StatusBar,
                        CustomBar: this.CustomBar
                    };
                },
                name: "cu-custom",
                computed: {
                    style: function() {
                        var t = this.StatusBar, n = this.CustomBar, o = this.bgImage, e = "height:".concat(n, "px;padding-top:").concat(t, "px;").concat(this.bgT ? "background:transparent;" : "");
                        return this.bgImage && (e = "".concat(e, "background-image:url(").concat(o, ");")), 
                        e;
                    }
                },
                props: {
                    bgColor: {
                        type: String,
                        default: ""
                    },
                    isBack: {
                        type: [ Boolean, String ],
                        default: !1
                    },
                    isBackArrow: {
                        type: [ Boolean, String ],
                        default: !0
                    },
                    isIcon: {
                        type: [ Boolean, String ],
                        default: !1
                    },
                    bgImage: {
                        type: String,
                        default: ""
                    },
                    bgT: {
                        type: Boolean,
                        default: !1
                    }
                },
                methods: {
                    BackPage: function() {
                        t.navigateBack({
                            delta: 1
                        });
                    }
                }
            };
            n.default = o;
        }).call(this, o("df3c").default);
    }
} ]), (global.webpackJsonp = global.webpackJsonp || []).push([ "colorui/components/cu-custom-create-component", {
    "colorui/components/cu-custom-create-component": function(t, n, o) {
        o("df3c").createComponent(o("15fb"));
    }
}, [ [ "colorui/components/cu-custom-create-component" ] ] ]);