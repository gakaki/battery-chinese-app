(global.webpackJsonp = global.webpackJsonp || []).push([ [ "uni_modules/xh-privacy/components/xh-privacy/xh-privacy" ], {
    "1f11": function(n, t, e) {
        "use strict";
        e.r(t);
        var a = e("80db"), c = e.n(a);
        for (var o in a) [ "default" ].indexOf(o) < 0 && function(n) {
            e.d(t, n, function() {
                return a[n];
            });
        }(o);
        t.default = c.a;
    },
    "7b27": function(n, t, e) {},
    "80db": function(n, t, e) {
        "use strict";
        (function(n, e) {
            Object.defineProperty(t, "__esModule", {
                value: !0
            }), t.default = void 0;
            var a = {
                name: "xh-privacy",
                props: {
                    background: {
                        type: String,
                        default: "rgba(0, 0, 0, .5)"
                    },
                    color: {
                        type: String,
                        default: "#07c160"
                    },
                    theme: {
                        type: String,
                        default: "normal"
                    },
                    title: {
                        type: String,
                        default: "xhadmin.cn隐私保护指引"
                    }
                },
                data: function() {
                    return {
                        show_privacy: !1,
                        PrivacyName: ""
                    };
                },
                mounted: function() {
                    var t = this;
                    n.getPrivacySetting({
                        success: function(n) {
                            console.log("getPrivacySetting", n), "getPrivacySetting:ok" == n.errMsg && (t.show_privacy = n.needAuthorization), 
                            t.PrivacyName = n.privacyContractName;
                        }
                    });
                },
                methods: {
                    onExitPrivacy: function() {
                        e.exitMiniProgram();
                    },
                    onOpenPrivacy: function() {
                        n.openPrivacyContract({
                            fail: function() {
                                n.showToast({
                                    title: "遇到错误",
                                    icon: "error"
                                });
                            }
                        });
                    },
                    onHandleAgree: function(n) {
                        console.log("onHandleAgree", n), this.show_privacy = !1, this.$emit("onHandleAgree", n);
                    }
                }
            };
            t.default = a;
        }).call(this, e("3223").default, e("df3c").default);
    },
    a1f2: function(n, t, e) {
        "use strict";
        e.r(t);
        var a = e("ac4d"), c = e("1f11");
        for (var o in c) [ "default" ].indexOf(o) < 0 && function(n) {
            e.d(t, n, function() {
                return c[n];
            });
        }(o);
        e("a85b");
        var i = e("828b"), r = Object(i.a)(c.default, a.b, a.c, !1, null, null, null, !1, a.a, void 0);
        t.default = r.exports;
    },
    a85b: function(n, t, e) {
        "use strict";
        var a = e("7b27");
        e.n(a).a;
    },
    ac4d: function(n, t, e) {
        "use strict";
        e.d(t, "b", function() {
            return a;
        }), e.d(t, "c", function() {
            return c;
        }), e.d(t, "a", function() {});
        var a = function() {
            this.$createElement;
            this._self._c;
        }, c = [];
    }
} ]), (global.webpackJsonp = global.webpackJsonp || []).push([ "uni_modules/xh-privacy/components/xh-privacy/xh-privacy-create-component", {
    "uni_modules/xh-privacy/components/xh-privacy/xh-privacy-create-component": function(n, t, e) {
        e("df3c").createComponent(e("a1f2"));
    }
}, [ [ "uni_modules/xh-privacy/components/xh-privacy/xh-privacy-create-component" ] ] ]);