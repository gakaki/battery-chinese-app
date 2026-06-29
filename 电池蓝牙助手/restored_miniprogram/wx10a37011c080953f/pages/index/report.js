(global.webpackJsonp = global.webpackJsonp || []).push([ [ "pages/index/report" ], {
    4067: function(t, n, e) {
        "use strict";
        (function(t, n) {
            var o = e("47a9");
            e("8a9b"), o(e("3240"));
            var i = o(e("5a0f"));
            t.__webpack_require_UNI_MP_PLUGIN__ = e, n(i.default);
        }).call(this, e("3223").default, e("df3c").createPage);
    },
    "5a0f": function(t, n, e) {
        "use strict";
        e.r(n);
        var o = e("e608"), i = e("e56a");
        for (var a in i) [ "default" ].indexOf(a) < 0 && function(t) {
            e.d(n, t, function() {
                return i[t];
            });
        }(a);
        e("ae17");
        var c = e("828b"), u = Object(c.a)(i.default, o.b, o.c, !1, null, null, null, !1, o.a, void 0);
        n.default = u.exports;
    },
    "9ddc": function(t, n, e) {
        "use strict";
        (function(t) {
            var o = e("47a9");
            Object.defineProperty(n, "__esModule", {
                value: !0
            }), n.default = void 0;
            var i = o(e("ac56")), a = (0, o(e("8ba0")).default)(i.default.upload), c = {
                components: {
                    selectpicture: function() {
                        e.e("components/selectpicture").then(function() {
                            return resolve(e("9264"));
                        }.bind(null, e)).catch(e.oe);
                    }
                },
                data: function() {
                    return {
                        info: {
                            serialNo: "",
                            failDescribe: "",
                            userName: "",
                            photo: "",
                            clientName: ""
                        }
                    };
                },
                onLoad: function() {},
                methods: {
                    scan: function(n) {
                        var e = this;
                        t.scanCode({
                            onlyFromCamera: !1,
                            scanType: "qrCode",
                            success: function(t) {
                                console.log("scancode", t), e.info.serialNo = t.result;
                            },
                            fail: function(t) {
                                e.util.showToast("扫码失败");
                            }
                        });
                    },
                    comit: function() {
                        var n = this;
                        this.info.serialNo ? this.info.userName ? this.info.clientName ? this.info.failDescribe ? this.util.showModal({
                            title: "故障上报",
                            content: "您确认提交数据吗?"
                        }, function(e) {
                            n.util.showLoading(), 0 != n.$refs.selectpicture.getImages().length ? n.uploadMultiImage(n.$refs.selectpicture.getImages(), function(e) {
                                console.log("uploadMultiImage", e);
                                for (var o = "", i = 0; i < e.length; i++) {
                                    var a = e[i].data;
                                    i == e.length - 1 ? o += a.id : o += a.id + ",";
                                }
                                n.info.photo = o, console.log("upload result", o), n.api.failReport(n.info).then(function(e) {
                                    n.util.hideLoading(), n.util.showModal({
                                        title: "提示",
                                        content: "上报成功!",
                                        showCancel: !1
                                    }, function(n) {
                                        t.navigateBack();
                                    });
                                });
                            }) : n.api.failReport(n.info).then(function(e) {
                                n.util.hideLoading(), n.util.showModal({
                                    title: "提示",
                                    content: "上报成功!",
                                    showCancel: !1
                                }, function(n) {
                                    t.navigateBack();
                                });
                            });
                        }) : this.util.showToast("请填写故障描述") : this.util.showToast("请填写客户名称") : this.util.showToast("请填写上报人员") : this.util.showToast("请填写序列号");
                    },
                    uploadMultiImage: function(n, e) {
                        var o = n.map(function(t) {
                            return a({
                                path: t.fullUrl
                            });
                        });
                        Promise.all(o).then(function(t) {
                            console.log("result", t), e(t);
                        }).catch(function(n) {
                            t.hideLoading();
                        });
                    }
                }
            };
            n.default = c;
        }).call(this, e("df3c").default);
    },
    ae17: function(t, n, e) {
        "use strict";
        var o = e("b8ca");
        e.n(o).a;
    },
    b8ca: function(t, n, e) {},
    e56a: function(t, n, e) {
        "use strict";
        e.r(n);
        var o = e("9ddc"), i = e.n(o);
        for (var a in o) [ "default" ].indexOf(a) < 0 && function(t) {
            e.d(n, t, function() {
                return o[t];
            });
        }(a);
        n.default = i.a;
    },
    e608: function(t, n, e) {
        "use strict";
        e.d(n, "b", function() {
            return o;
        }), e.d(n, "c", function() {
            return i;
        }), e.d(n, "a", function() {});
        var o = function() {
            this.$createElement;
            this._self._c;
        }, i = [];
    }
}, [ [ "4067", "common/runtime", "common/vendor" ] ] ]);