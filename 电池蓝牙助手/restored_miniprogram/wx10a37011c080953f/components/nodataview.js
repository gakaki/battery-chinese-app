(global.webpackJsonp = global.webpackJsonp || []).push([ [ "components/nodataview" ], {
    "179f": function(t, e, n) {
        "use strict";
        n.r(e);
        var o = n("cf61"), a = n.n(o);
        for (var i in o) [ "default" ].indexOf(i) < 0 && function(t) {
            n.d(e, t, function() {
                return o[t];
            });
        }(i);
        e.default = a.a;
    },
    "3c3a": function(t, e, n) {
        "use strict";
        n.r(e);
        var o = n("8716"), a = n("179f");
        for (var i in a) [ "default" ].indexOf(i) < 0 && function(t) {
            n.d(e, t, function() {
                return a[t];
            });
        }(i);
        n("b0b6");
        var u = n("828b"), c = Object(u.a)(a.default, o.b, o.c, !1, null, null, null, !1, o.a, void 0);
        e.default = c.exports;
    },
    8716: function(t, e, n) {
        "use strict";
        n.d(e, "b", function() {
            return o;
        }), n.d(e, "c", function() {
            return a;
        }), n.d(e, "a", function() {});
        var o = function() {
            this.$createElement;
            this._self._c;
        }, a = [];
    },
    "8d4b": function(t, e, n) {},
    b0b6: function(t, e, n) {
        "use strict";
        var o = n("8d4b");
        n.n(o).a;
    },
    cf61: function(t, e, n) {
        "use strict";
        var o = n("47a9");
        Object.defineProperty(e, "__esModule", {
            value: !0
        }), e.default = void 0;
        var a = o(n("ea98")), i = {
            name: "nodataview",
            props: {
                type: {
                    type: String,
                    value: ""
                },
                openType: {
                    type: String,
                    value: ""
                },
                title: {
                    type: String,
                    value: ""
                }
            },
            data: function() {
                return {
                    image: "",
                    button: "",
                    tip: "",
                    windowHeight: 0
                };
            },
            mounted: function() {
                if (this.type && a.default[this.type]) {
                    console.log("mounted", this.type + a.default[this.type]);
                    try {
                        var t = this.image || a.default[this.type].image, e = this.button || a.default[this.type].button, n = this.tip || a.default[this.type].tip;
                        this.image = t, this.button = e, this.tip = n;
                    } catch (t) {
                        t = VM2_INTERNAL_STATE_DO_NOT_USE_OR_PROGRAM_WILL_FAIL.handleException(t);
                        console.log("eee", t);
                    }
                }
            },
            methods: {
                move: function() {},
                emitAbnorTap: function(t) {
                    var e = t.detail;
                    this.triggerEvent("abnortap", e, {});
                }
            }
        };
        e.default = i;
    }
} ]), (global.webpackJsonp = global.webpackJsonp || []).push([ "components/nodataview-create-component", {
    "components/nodataview-create-component": function(t, e, n) {
        n("df3c").createComponent(n("3c3a"));
    }
}, [ [ "components/nodataview-create-component" ] ] ]);