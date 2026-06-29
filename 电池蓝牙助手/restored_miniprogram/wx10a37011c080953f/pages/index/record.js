(global.webpackJsonp = global.webpackJsonp || []).push([ [ "pages/index/record" ], {
    "4f46": function(t, n, e) {
        "use strict";
        (function(t, n) {
            var i = e("47a9");
            e("8a9b"), i(e("3240"));
            var o = i(e("610a"));
            t.__webpack_require_UNI_MP_PLUGIN__ = e, n(o.default);
        }).call(this, e("3223").default, e("df3c").createPage);
    },
    "610a": function(t, n, e) {
        "use strict";
        e.r(n);
        var i = e("87b0"), o = e("9f02");
        for (var a in o) [ "default" ].indexOf(a) < 0 && function(t) {
            e.d(n, t, function() {
                return o[t];
            });
        }(a);
        e("7b4e");
        var c = e("828b"), r = Object(c.a)(o.default, i.b, i.c, !1, null, null, null, !1, i.a, void 0);
        n.default = r.exports;
    },
    "7b4e": function(t, n, e) {
        "use strict";
        var i = e("ec96");
        e.n(i).a;
    },
    "87b0": function(t, n, e) {
        "use strict";
        e.d(n, "b", function() {
            return i;
        }), e.d(n, "c", function() {
            return o;
        }), e.d(n, "a", function() {});
        var i = function() {
            var t = this, n = (t.$createElement, t._self._c, t.__map(t.list, function(n, e) {
                return {
                    $orig: t.__get_orig(n),
                    g0: n.ext.photoUrl && n.ext.photoUrl.length > 0
                };
            }));
            t.$mp.data = Object.assign({}, {
                $root: {
                    l0: n
                }
            });
        }, o = [];
    },
    "9f02": function(t, n, e) {
        "use strict";
        e.r(n);
        var i = e("cc86"), o = e.n(i);
        for (var a in i) [ "default" ].indexOf(a) < 0 && function(t) {
            e.d(n, t, function() {
                return i[t];
            });
        }(a);
        n.default = o.a;
    },
    cc86: function(t, n, e) {
        "use strict";
        (function(t) {
            Object.defineProperty(n, "__esModule", {
                value: !0
            }), n.default = void 0;
            var e = {
                data: function() {
                    return {
                        list: [],
                        pageNum: 1,
                        showLogin: !1
                    };
                },
                mounted: function() {
                    var n = this;
                    t.$on("page-show", function() {
                        console.log("page-show", n.globalData.tabIndex), 2 == n.globalData.tabIndex && n.checkLogin();
                    }), this.checkLogin();
                },
                methods: {
                    cusOnPullDownRefresh: function() {
                        this.qryFailReportPage(!1);
                    },
                    cusOnReachBottom: function() {
                        this.list.length >= 10 * this.pageNum ? this.qryFailReportPage(!0) : this.util.showToast("没有更多数据了");
                    },
                    checkLogin: function() {
                        var n = this;
                        this.spUtil.getThirdSessionId() ? this.qryFailReportPage(!1) : this.showLogin || (this.showLogin = !0, 
                        this.util.showModal({
                            title: "提示",
                            content: "你还未登录账号",
                            confirmText: "去登录"
                        }, function(e) {
                            t.navigateTo({
                                url: "/pages/login/login"
                            }), n.showLogin = !1;
                        }, function(e) {
                            t.$emit("switchPage", 0), n.showLogin = !1;
                        }));
                    },
                    qryFailReportPage: function(n) {
                        var e = this, i = n ? this.pageNum + 1 : 1;
                        this.api.qryFailReportPage(i).then(function(o) {
                            e.list = n ? e.list.concat(o.data) : o.data, e.pageNum = i, t.stopPullDownRefresh();
                        });
                    },
                    preview: function(n, e) {
                        t.previewImage({
                            urls: this.list[n].ext.photoUrl,
                            current: this.list[n].ext.photoUrl[e]
                        });
                    },
                    del: function(t) {
                        var n = this;
                        this.util.showModal({
                            title: "删除",
                            content: "你确认删除这一条记录吗?"
                        }, function(e) {
                            n.api.deleteFailReport(t.id).then(function(t) {
                                n.util.showToast("删除成功"), n.qryFailReportPage(!1);
                            });
                        });
                    }
                }
            };
            n.default = e;
        }).call(this, e("df3c").default);
    },
    ec96: function(t, n, e) {}
}, [ [ "4f46", "common/runtime", "common/vendor" ] ] ]);