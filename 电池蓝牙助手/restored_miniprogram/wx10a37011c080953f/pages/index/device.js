(global.webpackJsonp = global.webpackJsonp || []).push([ [ "pages/index/device" ], {
    "17b7": function(t, e, n) {
        "use strict";
        var o = n("4d73");
        n.n(o).a;
    },
    "2e67": function(t, e, n) {
        "use strict";
        n.d(e, "b", function() {
            return i;
        }), n.d(e, "c", function() {
            return a;
        }), n.d(e, "a", function() {
            return o;
        });
        var o = {
            circleProgressBar: function() {
                return n.e("uni_modules/circle-progress-bar/components/circle-progress-bar/circle-progress-bar").then(n.bind(null, "5131"));
            },
            bottomBar: function() {
                return n.e("components/bottomBar/bottomBar").then(n.bind(null, "b092"));
            }
        }, i = function() {
            this.$createElement;
            var t = (this._self._c, 0 == this.tabbarIndex ? (this.cmd._8902.no4 / 100).toFixed(2) : null), e = 0 == this.tabbarIndex ? this.showVoltage && this.voltage.list.length > 0 : null;
            this.$mp.data = Object.assign({}, {
                $root: {
                    g0: t,
                    g1: e
                }
            });
        }, a = [];
    },
    "4ae8": function(t, e, n) {
        "use strict";
        (function(t, e) {
            var o = n("47a9");
            n("8a9b"), o(n("3240"));
            var i = o(n("94cc"));
            t.__webpack_require_UNI_MP_PLUGIN__ = n, e(i.default);
        }).call(this, n("3223").default, n("df3c").createPage);
    },
    "4d73": function(t, e, n) {},
    "610a": function(t, e, n) {
        "use strict";
        n.r(e);
        var o = n("87b0"), i = n("9f02");
        for (var a in i) [ "default" ].indexOf(a) < 0 && function(t) {
            n.d(e, t, function() {
                return i[t];
            });
        }(a);
        n("7b4e");
        var s = n("828b"), c = Object(s.a)(i.default, o.b, o.c, !1, null, null, null, !1, o.a, void 0);
        e.default = c.exports;
    },
    "7b4e": function(t, e, n) {
        "use strict";
        var o = n("ec96");
        n.n(o).a;
    },
    8198: function(t, e, n) {
        "use strict";
        (function(t) {
            var o = n("47a9");
            Object.defineProperty(e, "__esModule", {
                value: !0
            }), e.default = void 0;
            var i = o(n("a034")), a = {
                components: {
                    bottomBar: function() {
                        n.e("components/bottomBar/bottomBar").then(function() {
                            return resolve(n("b092"));
                        }.bind(null, n)).catch(n.oe);
                    },
                    record: o(n("610a")).default,
                    battery: function() {
                        n.e("components/battery").then(function() {
                            return resolve(n("58c9"));
                        }.bind(null, n)).catch(n.oe);
                    },
                    singleSelect: function() {
                        n.e("components/mutiselect").then(function() {
                            return resolve(n("58af"));
                        }.bind(null, n)).catch(n.oe);
                    }
                },
                data: function() {
                    return {
                        tabList: [ {
                            name: "实时",
                            code: 1
                        }, {
                            name: "故障",
                            code: 2
                        }, {
                            name: "",
                            code: 3
                        } ],
                        tabbarIndex: 0,
                        cmd: new i.default(),
                        voltage: {
                            max: 0,
                            min: 0,
                            vd: 0,
                            list: []
                        },
                        showVoltage: !0,
                        deviceName: "",
                        isLogin: !1,
                        showDY: !1,
                        showMore: !1,
                        cmd8910: {
                            password: ""
                        }
                    };
                },
                onPullDownRefresh: function() {
                    2 == this.tabbarIndex ? this.$refs.record.cusOnPullDownRefresh() : t.stopPullDownRefresh();
                },
                onReachBottom: function() {
                    2 == this.tabbarIndex && this.$refs.record.cusOnReachBottom();
                },
                onLoad: function() {
                    var e = this;
                    this.globalData.tabIndex = 0, t.$on("cmd", function(t) {
                        e.parseCmd(t);
                    }), t.$on("switchPage", function(t) {
                        e.tabbarIndex = t, e.$refs.bottomBar.setTab(t);
                    }), t.$on("login", function(t) {
                        e.spUtil.getThirdSessionId() && (e.isLogin = t, e.addSetting());
                    }), t.$on("onBLEConnectionStateChange", function(t) {
                        t.connected && (e.deviceName = e.bluetooth.deviceName);
                    }), this.parseCmd(this.bluetooth.cmd);
                },
                onShow: function() {
                    this.deviceName = this.bluetooth.deviceName, t.$emit("page-show"), console.log("show"), 
                    this.spUtil.getThirdSessionId() && (this.isLogin = !0, this.addSetting());
                },
                onUnload: function() {
                    t.$off("cmd"), t.$off("switchPage"), t.$off("login"), t.$off("logout");
                },
                onHide: function() {
                    t.$emit("page-hide"), console.log("hide");
                },
                methods: {
                    addSetting: function(t) {
                        this.spUtil.getThirdSessionId() ? this.tabList = [ {
                            name: "实时",
                            code: 1
                        }, {
                            name: "故障",
                            code: 2
                        }, {
                            name: "",
                            code: 3
                        }, {
                            name: "设置",
                            code: 4
                        } ] : this.tabList = [ {
                            name: "实时",
                            code: 1
                        }, {
                            name: "故障",
                            code: 2
                        }, {
                            name: "",
                            code: 3
                        } ];
                    },
                    onShowMore: function() {
                        this.showMore = !this.showMore;
                    },
                    parseCmd: function(t) {
                        switch (t.head) {
                          case "8902":
                            this.cmd._8902 = t;
                            break;

                          case "8903":
                            this.cmd._8903 = t, this.cmd._8903.head && this.cmd._8904.head && this.calculateTemperature();
                            break;

                          case "8904":
                            this.cmd._8904 = t, this.cmd._8903.head && this.cmd._8904.head && this.calculateTemperature("1");
                            break;

                          case "8905":
                            this.cmd._8905 = t;
                            break;

                          case "8906":
                            this.cmd._8906 = t;
                            break;

                          case "8907":
                            this.cmd._8907 = t, this.cmd._8903.head && this.cmd._8904.head && this.calculateTemperature("2");
                            break;

                          case "8908":
                            this.cmd._8908 = t;
                            break;

                          case "8909":
                            this.cmd._8909 = t;
                        }
                    },
                    clickShowVoltage: function() {
                        this.showVoltage = !this.showVoltage;
                    },
                    calculateTemperature: function(t) {
                        var e = 0, n = 999, o = [];
                        for (var i in this.cmd._8903) if ("head" != i) {
                            var a = this.cmd._8903[i] / 1e3;
                            if (1e3 * a == 65535) continue;
                            a > e && (e = a), a < n && (n = a), o.push({
                                name: i.replaceAll("no", ""),
                                value: a,
                                isMax: !1,
                                isMin: !1
                            });
                        }
                        for (var i in this.cmd._8904) if ("head" != i) {
                            if (1e3 * (a = this.cmd._8904[i] / 1e3) == 65535) continue;
                            a > e && (e = a), a < n && (n = a), o.push({
                                name: i.replaceAll("no", ""),
                                value: a,
                                isMax: !1,
                                isMin: !1
                            });
                        }
                        if (this.cmd._8907.head) for (var i in this.cmd._8907) if ("head" != i) {
                            if (1e3 * (a = this.cmd._8907[i] / 1e3) == 65535) continue;
                            a > e && (e = a), a < n && (n = a), o.push({
                                name: i.replaceAll("no", ""),
                                value: a,
                                isMax: !1,
                                isMin: !1
                            });
                        }
                        for (var s = 0; s < o.length; s++) {
                            var c = o[s];
                            e != n && (c.value == e && (c.isMax = !0), c.value == n && (c.isMin = !0));
                        }
                        this.voltage = {
                            max: e,
                            min: n,
                            vd: (e - n).toFixed(3),
                            list: o
                        };
                    },
                    tabbarClcik: function(t) {
                        this.tabbarIndex = t.tabbarIndex, this.globalData.tabIndex = this.tabbarIndex;
                    },
                    toDevice: function() {
                        t.navigateBack();
                    },
                    toReport: function() {
                        t.navigateTo({
                            url: "/pages/index/report"
                        });
                    },
                    loginOut: function() {
                        var e = this;
                        this.util.showModal({
                            title: "退出登录",
                            content: "你确认退出登录吗？"
                        }, function(n) {
                            e.spUtil.setThirdSessionId(""), e.util.showToast("退出成功"), e.isLogin = !1, t.$emit("switchPage", 0), 
                            e.addSetting(!0);
                        });
                    },
                    keyConfirm: function(t) {
                        var e = "0102" + t.cmd;
                        this.bluetooth.send8910(e).then(function(t) {
                            console.log("send8910", t);
                        });
                    },
                    sendKey: function() {
                        this.$refs.singleSelect.show();
                    },
                    send: function(t) {
                        if (1 == t) {
                            if (this.cmd8910.password.length % 2 != 0) return void this.util.showToast("请检查数据是否正确");
                            var e = "0210" + this.cmd8910.password.padStart(32, "0");
                            this.bluetooth.send8910(e).then(function(t) {
                                console.log("send8910", t);
                            });
                        } else 2 == t ? this.bluetooth.send8910("03020055").then(function(t) {
                            console.log("send8910", t);
                        }) : 3 == t && this.bluetooth.send8910("0401AA").then(function(t) {
                            console.log("send8910", t);
                        });
                    }
                }
            };
            e.default = a;
        }).call(this, n("df3c").default);
    },
    "87b0": function(t, e, n) {
        "use strict";
        n.d(e, "b", function() {
            return o;
        }), n.d(e, "c", function() {
            return i;
        }), n.d(e, "a", function() {});
        var o = function() {
            var t = this, e = (t.$createElement, t._self._c, t.__map(t.list, function(e, n) {
                return {
                    $orig: t.__get_orig(e),
                    g0: e.ext.photoUrl && e.ext.photoUrl.length > 0
                };
            }));
            t.$mp.data = Object.assign({}, {
                $root: {
                    l0: e
                }
            });
        }, i = [];
    },
    "94cc": function(t, e, n) {
        "use strict";
        n.r(e);
        var o = n("2e67"), i = n("97bb");
        for (var a in i) [ "default" ].indexOf(a) < 0 && function(t) {
            n.d(e, t, function() {
                return i[t];
            });
        }(a);
        n("17b7");
        var s = n("828b"), c = Object(s.a)(i.default, o.b, o.c, !1, null, null, null, !1, o.a, void 0);
        e.default = c.exports;
    },
    "97bb": function(t, e, n) {
        "use strict";
        n.r(e);
        var o = n("8198"), i = n.n(o);
        for (var a in o) [ "default" ].indexOf(a) < 0 && function(t) {
            n.d(e, t, function() {
                return o[t];
            });
        }(a);
        e.default = i.a;
    },
    "9f02": function(t, e, n) {
        "use strict";
        n.r(e);
        var o = n("cc86"), i = n.n(o);
        for (var a in o) [ "default" ].indexOf(a) < 0 && function(t) {
            n.d(e, t, function() {
                return o[t];
            });
        }(a);
        e.default = i.a;
    },
    cc86: function(t, e, n) {
        "use strict";
        (function(t) {
            Object.defineProperty(e, "__esModule", {
                value: !0
            }), e.default = void 0;
            var n = {
                data: function() {
                    return {
                        list: [],
                        pageNum: 1,
                        showLogin: !1
                    };
                },
                mounted: function() {
                    var e = this;
                    t.$on("page-show", function() {
                        console.log("page-show", e.globalData.tabIndex), 2 == e.globalData.tabIndex && e.checkLogin();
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
                        var e = this;
                        this.spUtil.getThirdSessionId() ? this.qryFailReportPage(!1) : this.showLogin || (this.showLogin = !0, 
                        this.util.showModal({
                            title: "提示",
                            content: "你还未登录账号",
                            confirmText: "去登录"
                        }, function(n) {
                            t.navigateTo({
                                url: "/pages/login/login"
                            }), e.showLogin = !1;
                        }, function(n) {
                            t.$emit("switchPage", 0), e.showLogin = !1;
                        }));
                    },
                    qryFailReportPage: function(e) {
                        var n = this, o = e ? this.pageNum + 1 : 1;
                        this.api.qryFailReportPage(o).then(function(i) {
                            n.list = e ? n.list.concat(i.data) : i.data, n.pageNum = o, t.stopPullDownRefresh();
                        });
                    },
                    preview: function(e, n) {
                        t.previewImage({
                            urls: this.list[e].ext.photoUrl,
                            current: this.list[e].ext.photoUrl[n]
                        });
                    },
                    del: function(t) {
                        var e = this;
                        this.util.showModal({
                            title: "删除",
                            content: "你确认删除这一条记录吗?"
                        }, function(n) {
                            e.api.deleteFailReport(t.id).then(function(t) {
                                e.util.showToast("删除成功"), e.qryFailReportPage(!1);
                            });
                        });
                    }
                }
            };
            e.default = n;
        }).call(this, n("df3c").default);
    },
    ec96: function(t, e, n) {}
}, [ [ "4ae8", "common/runtime", "common/vendor" ] ] ]);