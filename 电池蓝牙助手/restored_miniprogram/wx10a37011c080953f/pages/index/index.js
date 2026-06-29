(global.webpackJsonp = global.webpackJsonp || []).push([ [ "pages/index/index" ], {
    2963: function(e, t, o) {
        "use strict";
        o.d(t, "b", function() {
            return n;
        }), o.d(t, "c", function() {
            return i;
        }), o.d(t, "a", function() {});
        var n = function() {
            var e = this, t = (e.$createElement, e._self._c, e.__map(e.devicesList, function(t, o) {
                var n = e.__get_orig(t), i = t.name.length > 0 && !e.keyword;
                return {
                    $orig: n,
                    g0: i,
                    g1: i ? Math.max(100 + t.RSSI, 0) : null
                };
            })), o = e.__map(e.tempList, function(t, o) {
                var n = e.__get_orig(t), i = t.name.length > 0 && e.keyword;
                return {
                    $orig: n,
                    g2: i,
                    g3: i ? Math.max(100 + t.RSSI, 0) : null
                };
            });
            e.$mp.data = Object.assign({}, {
                $root: {
                    l0: t,
                    l1: o
                }
            });
        }, i = [];
    },
    "44f2": function(e, t, o) {
        "use strict";
        var n = o("b01f");
        o.n(n).a;
    },
    "4f8d": function(e, t, o) {
        "use strict";
        o.r(t);
        var n = o("6c37"), i = o.n(n);
        for (var c in n) [ "default" ].indexOf(c) < 0 && function(e) {
            o.d(t, e, function() {
                return n[e];
            });
        }(c);
        t.default = i.a;
    },
    "693c": function(e, t, o) {
        "use strict";
        o.r(t);
        var n = o("2963"), i = o("4f8d");
        for (var c in i) [ "default" ].indexOf(c) < 0 && function(e) {
            o.d(t, e, function() {
                return i[e];
            });
        }(c);
        o("44f2");
        var s = o("828b"), a = Object(s.a)(i.default, n.b, n.c, !1, null, null, null, !1, n.a, void 0);
        t.default = a.exports;
    },
    "6c37": function(e, t, o) {
        "use strict";
        (function(e, n) {
            Object.defineProperty(t, "__esModule", {
                value: !0
            }), t.default = void 0;
            var i = 0, c = {
                components: {
                    privacy: function() {
                        o.e("uni_modules/xh-privacy/components/xh-privacy/xh-privacy").then(function() {
                            return resolve(o("a1f2"));
                        }.bind(null, o)).catch(o.oe);
                    }
                },
                data: function() {
                    return {
                        devicesList: [],
                        tempList: [],
                        serviceList: [],
                        deviceId: "",
                        platform: "",
                        scanDeviceName: "",
                        isDiscovery: !1,
                        keyword: "",
                        lastTime: 0,
                        isFindConnect: !1
                    };
                },
                onUnload: function() {
                    this.bluetooth.stopBluetoothDevicesDiscovery();
                },
                onPullDownRefresh: function() {
                    if (e.stopPullDownRefresh(), !this.isDiscovery) {
                        var t = this.devicesList.filter(function(e) {
                            return e.connected;
                        });
                        console.log("devices", this.devicesList), console.log("devices", this.filteredDevicesList), 
                        this.devicesList = t, this.startBluetoothDevicesDiscovery();
                    }
                },
                onLoad: function(t) {
                    var o = this, c = this;
                    if (console.log("tabIndex", this.globalData.tabIndex), t.scene) {
                        var s = decodeURIComponent(t.scene);
                        this.scanDeviceName = s.substring(s.length - 20), this.keyword = this.scanDeviceName;
                    }
                    console.log("opts", t), console.log("scanDeviceName", this.scanDeviceName), this.platform = e.getSystemInfoSync().platform, 
                    e.$on("onBLEConnectionStateChange", function(t) {
                        if (o.setConnected(t.deviceId, t.connected, "onBLEConnectionStateChange"), t.connected) {
                            var n = new Date().getTime();
                            if (console.log("页面find page2", "curtime:" + n + " last:" + i + "s " + (n - i) + "秒"), 
                            n - i > 1e3) {
                                i = n;
                                var s = getCurrentPages();
                                console.log("页面curpage", s), "pages/index/index" == s[s.length - 1].route && (e.navigateTo({
                                    url: "/pages/index/device"
                                }), console.log("连接成功，跳转页面")), e.setKeepScreenOn({
                                    keepScreenOn: !0
                                });
                            }
                            c.scanDeviceName = "";
                        } else e.setKeepScreenOn({
                            keepScreenOn: !1
                        });
                        o.util.hideLoading();
                    }), e.$on("onBluetoothDeviceFound", function(e) {
                        var t = o, n = e.devices[0];
                        if ("未知设备" != n.name) {
                            if (n.ah = -1, o.validateBatteryBroadcast(n.name)) {
                                var i = Number(n.name.split("SOC")[1]);
                                n.ah = i;
                            }
                            for (var c = !0, s = 0; s < o.devicesList.length; s++) {
                                if (o.devicesList[s].deviceId == n.deviceId) {
                                    c = !1;
                                    break;
                                }
                            }
                            if (c && (n.connected = n.deviceId == o.bluetooth.deviceId && o.bluetooth.connected, 
                            o.devicesList.push(n), o.keyword && o.onSearch({
                                detail: {
                                    value: o.keyword
                                }
                            }), o.scanDeviceName.length > 0 && o.scanDeviceName.indexOf(n.name) >= 0 && (!o.bluetooth.connected || o.scanDeviceName.indexOf(o.bluetooth.deviceName) < 0))) {
                                if (o.isFindConnect) return;
                                console.log("发现目标设备" + o.scanDeviceName), o.isFindConnect = !0, setTimeout(function() {
                                    t.select_deviceId(n);
                                }, 2e3);
                            }
                        }
                    }), e.onBluetoothAdapterStateChange(function(e) {
                        e.available ? c.bluetooth.userCloseAuth && (c.bluetooth.closeBLEConnection(!0), 
                        c.bluetooth.connected = !1) : (c.bluetooth.userClose = !0, c.bluetooth.userCloseAuth = !0);
                    }), n.getPrivacySetting({
                        success: function(e) {
                            console.log("getPrivacySetting2", e), "getPrivacySetting:ok" != e.errMsg || e.needAuthorization || c.openBluetoothAdapter();
                        }
                    });
                },
                methods: {
                    delSearch: function() {
                        this.keyword = "", this.tempList = [];
                    },
                    onSearch: function(e) {
                        console.log(e);
                        var t = this;
                        if (this.keyword = e.detail.value, this.keyword) {
                            var o = this.devicesList.filter(function(e) {
                                return e.name.toUpperCase().includes(t.keyword.toUpperCase()) || t.keyword.toUpperCase().includes(e.name.toUpperCase());
                            });
                            console.log("filteredList:" + e.detail.value, o), this.tempList = o;
                        } else this.tempList = [];
                    },
                    startBluetoothDevicesDiscovery: function() {
                        var t = this, o = this;
                        this.isDiscovery || (this.isDiscovery = !0, this.bluetooth.startBluetoothDevicesDiscovery(), 
                        setTimeout(function() {
                            (o.bluetooth.stopBluetoothDevicesDiscovery(), o.isDiscovery = !1, o.keyword) ? o.devicesList.find(function(e) {
                                return e.name.indexOf(t.keyword) >= 0;
                            }) ? o.util.hideLoading() : e.showToast({
                                title: "未搜索到电池，请放电或者充电激活电池蓝牙后重新连接",
                                icon: "none",
                                duration: 1e4
                            }) : o.util.hideLoading();
                        }, 1e4));
                    },
                    onHandleAgree: function(e) {
                        this.openBluetoothAdapter();
                    },
                    openBluetoothAdapter: function() {
                        var t = this, o = this;
                        this.bluetooth.openBluetoothAdapter().then(function(e) {
                            t.bluetooth.isOpenBle && t.startBluetoothDevicesDiscovery();
                        }, function(n) {
                            console.log("fail", n), 10001 == n.errCode ? t.util.showModal({
                                title: "提示",
                                content: "蓝牙未打开,请打开蓝牙后重试",
                                showCancel: !1
                            }, function(e) {}) : 103 == n.errno ? t.util.showModal({
                                title: "提示",
                                content: "小程序申请使用你的蓝牙"
                            }, function(t) {
                                e.openSetting({
                                    success: function(e) {
                                        1 == e.authSetting["scope.bluetooth"] && o.bluetooth.openBluetoothAdapter().then(function(e) {
                                            console.log("openBluetoothAdapter", o.bluetooth.isOpenBle), o.bluetooth.isOpenBle && o.startBluetoothDevicesDiscovery();
                                        });
                                    }
                                });
                            }) : "openBluetoothAdapter:fail already opened" == n.errMsg && o.startBluetoothDevicesDiscovery();
                        });
                    },
                    removeDuplicateDevices: function(e) {
                        var t = new Set();
                        return e.filter(function(e) {
                            return !t.has(e.deviceId) && (t.add(e.deviceId), !0);
                        });
                    },
                    validateBatteryBroadcast: function(e) {
                        return /^HBB\d{10}SOC\d{3}$/.test(e);
                    },
                    setConnected: function(e, t, o) {
                        console.log("search setConnected", o + " deviceId:" + e + "==" + t);
                        for (var n = this.devicesList, i = 0; i < n.length; i++) {
                            var c = n[i];
                            t && c.deviceId == e ? c.connected = !0 : c.connected = !1;
                        }
                        this.devicesList = n, this.tempList.length > 0 && this.keyword && this.tempList.forEach(function(o) {
                            t && o.deviceId == e ? o.connected = !0 : o.connected = !1;
                        });
                    },
                    closeBle: function() {
                        this.bluetooth.closeBLEConnection(!0);
                    },
                    select_deviceId: function(e) {
                        var t = this;
                        e.connected ? this.util.showModal({
                            title: "提示",
                            content: "确认断开蓝牙吗"
                        }, function(e) {
                            t.bluetooth.closeBLEConnection(!0);
                        }) : (this.util.showLoading(), this.bluetooth.connect(e.deviceId, function(e) {
                            t.isFindConnect = !1;
                        }));
                    },
                    toDevice: function() {
                        e.navigateTo({
                            url: "/pages/index/device"
                        });
                    },
                    toScan: function() {
                        var t = this;
                        e.scanCode({
                            onlyFromCamera: !1,
                            scanType: "qrCode",
                            success: function(e) {
                                console.log("扫码内容", e.result);
                                var o = e.result.substring(e.result.length - 20);
                                t.onSearch({
                                    detail: {
                                        value: o
                                    }
                                });
                            },
                            fail: function(e) {
                                t.util.showToast("扫码失败");
                            }
                        });
                    }
                }
            };
            t.default = c;
        }).call(this, o("df3c").default, o("3223").default);
    },
    b01f: function(e, t, o) {},
    e952: function(e, t, o) {
        "use strict";
        (function(e, t) {
            var n = o("47a9");
            o("8a9b"), n(o("3240"));
            var i = n(o("693c"));
            e.__webpack_require_UNI_MP_PLUGIN__ = o, t(i.default);
        }).call(this, o("3223").default, o("df3c").createPage);
    }
}, [ [ "e952", "common/runtime", "common/vendor" ] ] ]);