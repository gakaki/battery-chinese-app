(global.webpackJsonp = global.webpackJsonp || []).push([ [ "common/main" ], {
    "4e9e": function(t, e, o) {
        "use strict";
        (function(t, n) {
            var a = o("47a9");
            Object.defineProperty(e, "__esModule", {
                value: !0
            }), e.default = void 0;
            var u = a(o("3240")), r = {
                globalData: {
                    userInfo: {},
                    iosMac: {},
                    appInfo: {},
                    tabIndex: 0
                },
                onLaunch: function() {
                    this.initCustomBar(), this.initUser();
                },
                api: o("a416").fn,
                methods: {
                    initUser: function() {
                        var e = this;
                        this.spUtil.getUserInfo() && (this.globalData.userInfo = this.spUtil.getUserInfo()), 
                        t.$on("userInfo", function(t) {
                            e.globalData.userInfo = t, console.log("globalData同步信息", t);
                        });
                    },
                    initCustomBar: function() {
                        var e = t.getSystemInfoSync();
                        u.default.prototype.StatusBar = e.statusBarHeight;
                        var o = n.getMenuButtonBoundingClientRect();
                        o ? (u.default.prototype.Custom = o, u.default.prototype.CustomBar = o.bottom + o.top - e.statusBarHeight) : u.default.prototype.CustomBar = e.statusBarHeight + 50;
                    }
                }
            };
            e.default = r;
        }).call(this, o("df3c").default, o("3223").default);
    },
    "513f": function(t, e, o) {
        "use strict";
        o.r(e);
        var n = o("4e9e"), a = o.n(n);
        for (var u in n) [ "default" ].indexOf(u) < 0 && function(t) {
            o.d(e, t, function() {
                return n[t];
            });
        }(u);
        e.default = a.a;
    },
    "584f": function(t, e, o) {
        "use strict";
        o.r(e);
        var n = o("513f");
        for (var a in n) [ "default" ].indexOf(a) < 0 && function(t) {
            o.d(e, t, function() {
                return n[t];
            });
        }(a);
        o("f5e8");
        var u = o("828b"), r = Object(u.a)(n.default, void 0, void 0, !1, null, null, null, !1, void 0, void 0);
        e.default = r.exports;
    },
    a827: function(t, e, o) {
        "use strict";
        (function(t, e) {
            var n = o("47a9"), a = n(o("7ca3"));
            o("8a9b");
            var u = n(o("3240")), r = n(o("584f")), i = n(o("c112")), f = n(o("adad")), l = n(o("85a4"));
            function c(t, e) {
                var o = Object.keys(t);
                if (Object.getOwnPropertySymbols) {
                    var n = Object.getOwnPropertySymbols(t);
                    e && (n = n.filter(function(e) {
                        return Object.getOwnPropertyDescriptor(t, e).enumerable;
                    })), o.push.apply(o, n);
                }
                return o;
            }
            t.__webpack_require_UNI_MP_PLUGIN__ = o, u.default.config.productionTip = !1, u.default.config.isDebug = !1, 
            u.default.prototype.showLoading = r.default.showLoading, u.default.prototype.hideLoading = r.default.hideLoading, 
            u.default.prototype.api = r.default.api, u.default.prototype.util = i.default.fn, 
            u.default.prototype.spUtil = f.default.fn, u.default.prototype.bluetooth = new l.default(), 
            u.default.prototype.globalData = r.default.globalData, u.default.prototype.pageSize = 10, 
            u.default.prototype.apm = r.default.methods, u.default.component("cu-custom", function() {
                o.e("colorui/components/cu-custom").then(function() {
                    return resolve(o("15fb"));
                }.bind(null, o)).catch(o.oe);
            }), u.default.component("nodataview", function() {
                Promise.all([ o.e("common/vendor"), o.e("components/nodataview") ]).then(function() {
                    return resolve(o("3c3a"));
                }.bind(null, o)).catch(o.oe);
            }), u.default.component("itemView", function() {
                o.e("components/item").then(function() {
                    return resolve(o("e305"));
                }.bind(null, o)).catch(o.oe);
            }), u.default.component("itemThreeView", function() {
                o.e("components/item2").then(function() {
                    return resolve(o("eda6"));
                }.bind(null, o)).catch(o.oe);
            }), u.default.component("sigleItemView", function() {
                o.e("components/item3").then(function() {
                    return resolve(o("3c9d"));
                }.bind(null, o)).catch(o.oe);
            }), r.default.mpType = "app";
            var d = new u.default(function(t) {
                for (var e = 1; e < arguments.length; e++) {
                    var o = null != arguments[e] ? arguments[e] : {};
                    e % 2 ? c(Object(o), !0).forEach(function(e) {
                        (0, a.default)(t, e, o[e]);
                    }) : Object.getOwnPropertyDescriptors ? Object.defineProperties(t, Object.getOwnPropertyDescriptors(o)) : c(Object(o)).forEach(function(e) {
                        Object.defineProperty(t, e, Object.getOwnPropertyDescriptor(o, e));
                    });
                }
                return t;
            }({}, r.default));
            e(d).$mount();
        }).call(this, o("3223").default, o("df3c").createApp);
    },
    de48: function(t, e, o) {},
    f5e8: function(t, e, o) {
        "use strict";
        var n = o("de48");
        o.n(n).a;
    }
}, [ [ "a827", "common/runtime", "common/vendor" ] ] ]);