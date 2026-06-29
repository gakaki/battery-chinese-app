// Decompiled webpack module bc66 from app-service.js
module.exports = function (e, t, n) {
  "use strict";
  (function (e) {
    var r = n("47a9");
    (Object.defineProperty(t, "__esModule", { value: !0 }),
      (t.default = void 0));
    var a = r(n("127e")),
      i = r(n("ee10")),
      s = r(n("7ca3")),
      o = r(n("739c")),
      u = (n("16ac"), n("d280")),
      c = n("8f59"),
      l = n("bddf"),
      d = n("f641");
    function f(e, t) {
      var n = Object.keys(e);
      if (Object.getOwnPropertySymbols) {
        var r = Object.getOwnPropertySymbols(e);
        (t &&
          (r = r.filter(function (t) {
            return Object.getOwnPropertyDescriptor(e, t).enumerable;
          })),
          n.push.apply(n, r));
      }
      return n;
    }
    function _(e) {
      for (var t = 1; t < arguments.length; t++) {
        var n = null != arguments[t] ? arguments[t] : {};
        t % 2
          ? f(Object(n), !0).forEach(function (t) {
              (0, s.default)(e, t, n[t]);
            })
          : Object.getOwnPropertyDescriptors
            ? Object.defineProperties(e, Object.getOwnPropertyDescriptors(n))
            : f(Object(n)).forEach(function (t) {
                Object.defineProperty(
                  e,
                  t,
                  Object.getOwnPropertyDescriptor(n, t),
                );
              });
      }
      return e;
    }
    var m,
      h = n("7558")(n("d18b")),
      p = n("67bf"),
      v = (n("66eb"), n("b22b"), n("6559")),
      y = n("0016"),
      g = (getApp(), 0),
      b = 0,
      w = [],
      M = [
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0,
      ],
      k = [],
      L = [],
      x = 0,
      S = 0,
      D = 0,
      T = [],
      Y = 0,
      j = 0,
      O = 0,
      C = 0;
    function A(e) {
      if ("" === e) return "";
      var t = [];
      t.push("0x");
      for (var n = 0; n < e.length; n++) t.push(e.charCodeAt(n).toString(16));
      return t.join("");
    }
    function P(t) {
      var n,
        r = t.trim(),
        a = "0x" === r.substr(0, 2).toLowerCase() ? r.substr(2) : r,
        i = a.length;
      if (i % 2 != 0)
        return (
          e(
            "log",
            "\u6709\u4e0d\u5408\u6cd5\u7684\u5b57\u7b26",
            " at pages/bmsIndex/bmsIndex.vue:1374",
          ),
          ""
        );
      for (var s = [], o = 0; o < i; o += 2)
        ((n = parseInt(a.substr(o, 2), 16)), s.push(String.fromCharCode(n)));
      return s.join("");
    }
    function E(e, t) {
      for (var n = 0, r = 0; r < t; r++) n = Number(n) + Number(e[r]);
      return n;
    }
    function I(e, t) {
      for (var n = 65535, r = 0, a = 0; a < t; a++) {
        r = e[a];
        for (var i = 0; i < 8; i++)
          ((n = 1 & (r ^ n) ? (n >> 1) ^ 40961 : n >> 1), (r >>= 1));
      }
      return (n << 8) | (n >> 8);
    }
    function $(e, t) {
      for (var n = 0, r = 1; r < t - 3; r++) n += e[r] % 65536;
      return (
        (n = 65536 - n),
        (e[t - 3] = parseInt(n / 256)),
        (e[t - 2] = parseInt(n % 256)),
        e
      );
    }
    function H(e) {
      return new Promise(function (t) {
        setTimeout(t, e);
      });
    }
    function U(e) {
      m = setTimeout(function () {
        (1, e.updateBluetooth(), U(e));
      }, 1e3);
    }
    var B = {
      data: function () {
        return {
          localVersion: "1.3.30",
          reloginVersion: uni.getStorageSync("reloginVersion") || "",
          chcpInfo: {},
          deadLine: uni.getStorageSync("deadLine") || 0,
          userInfo: uni.getStorageSync("userInfo")
            ? JSON.parse(uni.getStorageSync("userInfo"))
            : {},
          allowConnectOnHide: uni.getStorageSync("allowConnectOnHide") || !1,
          deviceId: "",
          serviceID: "",
          msgType: "",
          messageText: "",
          DesignCapacity: 0,
          CurrentCapacity: 0,
          BT_ID: "",
          CHG_Over_Unit_Current: 0,
          CHG_Over_Time_Unit_Current: 0,
          DSG_Over_Unit_Current: 0,
          DSG_Over_Time_Unit_Current: 0,
          Singer_Over_Unit_Vol: 0,
          Singer_Recover_Unit_Vol: 0,
          Singer_Over_Time_Unit_Vol: 0,
          Singer_Under_Unit_Vol: 0,
          Singer_Under_Recover_Unit_Vol: 0,
          Singer_Under_Time_Unit_Vol: 0,
          mosOverTemp: uni.getStorageSync("mosOverTemp") || "",
          mosResetTemp: uni.getStorageSync("mosResetTemp") || "",
          AlarmArry: [],
          totalOutput: 0,
          totalInput: 0,
          deviceListTitle: "",
          isDeviceListShow: !1,
          deviceList: [],
          isConnected: !1,
          isAutoConnectEnable: !1,
          currentDeviceName: uni.getStorageSync("currentDeviceName") || "--",
          autoConnetDeviceName:
            uni.getStorageSync("autoConnetDeviceName") || "",
          autoConnetDeviceId: uni.getStorageSync("autoConnetDeviceId") || "",
          pageState: 0,
          password_Flag: 0,
          remainPercentUnit: "%",
          Unit_Vol: 0,
          Unit_Current: 0,
          healthPercent: 0,
          remainAh: 0,
          remainAhStorage: uni.getStorageSync("remainAhStorage") || 0,
          maxvol: 0,
          minvol: 0,
          avervol: 0,
          Unit_Vol_Arry: [
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0,
          ],
          Unit_MOS_Temp: 0,
          Unit_Temp_Temp: 0,
          Unit_IN_Temp: 0,
          batterStatusText: "--",
          restTime: "",
          batterStatusFlag: 0,
          remainPercent: 0,
          remainPercentStorage: uni.getStorageSync("remainPercentStorage") || 0,
          updateTime: uni.getStorageSync("updateTime") || "--",
          pageIndex: 0,
          Unit_num: 0,
          Unitnei_Over_Temp: 0,
          SetUnitnei_Over_Temp: 0,
          Unitnei_Re_Temp: 0,
          SetUnitnei_Re_Temp: 0,
          Unit_Yacha_Temp: 0,
          SetUnit_Yacha_Temp: 0,
          UnitCHG_Over_Temp: 0,
          SetUnitCHG_Over_Temp: 0,
          UnitDSG_Over_Temp: 0,
          SetUnitDSG_Over_Temp: 0,
          UnitCHG_Under_Temp: -0,
          SetUnitCHG_Under_Temp: 0,
          UnitCHG_ReUnder_Temp: -0,
          SetUnitCHG_ReUnder_Temp: 0,
          UnitDSG_Under_Temp: -0,
          SetUnitDSG_Under_Temp: 0,
          UnitDSG_ReUnder_Temp: -0,
          SetUnitDSG_ReUnder_Temp: 0,
          Unit_Max_Num: 0,
          Unit_Min_Num: 0,
          pageHide: !0,
          cm: d.cm,
          cellAmountArray: [
            [
              "\u5c0620\u4e32\u7535\u6c60\u8bbe\u7f6e\u4e3a",
              "\u5c0616\u4e32\u7535\u6c60\u8bbe\u7f6e\u4e3a",
            ],
            [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4],
          ],
          cellAmountIndex: [0, 0],
        };
      },
      components: { langSwitch: o.default },
      computed: _(
        _(
          {},
          (0, c.mapState)({
            name: function (e) {
              return e.user.name;
            },
            roles: function (e) {
              return e.user.roles;
            },
          }),
        ),
        {},
        {
          userName: function () {
            return this.name || uni.getStorageSync("userName") || "--";
          },
          isAdmin: function () {
            return ["admin", "solar", "seasame2009"].includes(this.userName);
          },
          isLang: function () {
            var e, t;
            return (
              (null === (e = this.userName) || void 0 === e
                ? void 0
                : e.includes("yuanbao")) ||
              (null === (t = this.userName) || void 0 === t
                ? void 0
                : t.includes("global"))
            );
          },
          computedBmsName: function () {
            var e,
              t,
              n = "\u8f7b\u98ceBMS";
            return (
              ((null !== (e = this.userName) &&
                void 0 !== e &&
                e.includes("yuanbao")) ||
                (null !== (t = this.userName) &&
                  void 0 !== t &&
                  t.includes("global"))) &&
                (n = "Unite EV BMS\u8054\u5408\u7535\u52a8"),
              n
            );
          },
          isVisitor: function () {
            return this.roles.includes("ROLE_DEFAULT");
          },
        },
      ),
      watch: {
        isConnected: function (e, t) {
          (this.resetBatteryInfo(),
            !0 === t &&
              !1 === e &&
              this.isAutoConnectEnable &&
              this.bluetooth(this.$t("status.disconnectedReconnecting")));
        },
        immediate: !0,
      },
      methods: _(
        _(
          {},
          (0, c.mapActions)({ getInfo: "user/getInfo", logOut: "user/logOut" }),
        ),
        {},
        {
          resetBatteryInfo: function () {
            ((this.remainPercent = 0),
              (this.remainAh = 0),
              (this.Unit_Vol = 0),
              (this.Unit_Current = 0));
          },
          allowConnectOnHideChange: function (e) {
            var t = e.detail.value;
            ((this.allowConnectOnHide = t),
              uni.setStorageSync(
                "allowConnectOnHide",
                this.allowConnectOnHide,
              ));
          },
          handleClearTimeout: function (e) {
            e && (clearTimeout(e), (e = null));
          },
          goTo: function (t) {
            (e("log", t, " at pages/bmsIndex/bmsIndex.vue:1570"),
              this.isAdmin && uni.navigateTo({ url: t }));
          },
          hideModal: function () {
            this.isDeviceListShow = !1;
          },
          setData: function () {
            var e =
              arguments.length > 0 && void 0 !== arguments[0]
                ? arguments[0]
                : {};
            for (var t in e) this[t] = e[t];
          },
          toFix: function (e) {
            return e.toFixed(2);
          },
          toFix3: function (e) {
            return e.toFixed(3);
          },
          toStr: function (e) {
            return e.toString();
          },
          toNum: function (e) {
            return e.toNumber();
          },
          includesFunc: function (e, t) {
            return t && e.indexOf(t) > -1;
          },
          clickBluetoothButton: function () {
            ((this.isAutoConnectEnable = !1), this.bluetooth());
          },
          bluetooth: function (t) {
            var n = this;
            ((j = 0),
              (O = 1),
              !n.isConnected && n.handleClearTimeout(m),
              (this.deviceListTitle = n.$t("selectADevice")),
              (this.isDeviceListShow = !0),
              (this.BluetoothState = !1),
              uni.showLoading({
                title: t || n.$t("status.bluetoothSearching"),
              }),
              (j = 1),
              1 == j &&
                ((j = 0),
                uni.openBluetoothAdapter({
                  success: function (t) {
                    uni.getBluetoothAdapterState({
                      success: function (t) {
                        ((n.BluetoothState = !0),
                          uni.startBluetoothDevicesDiscovery({
                            powerLevel: "high",
                            success: function (t) {
                              uni.onBluetoothDeviceFound(function (t) {
                                (e(
                                  "log",
                                  "\u53d1\u73b0\u8bbe\u59072\uff1a",
                                  t,
                                  " at pages/bmsIndex/bmsIndex.vue:1632",
                                ),
                                  uni.getBluetoothDevices({
                                    success: function (t) {
                                      if (
                                        (e(
                                          "log",
                                          "\u83b7\u53d6\u5230\u7684\u84dd\u7259\u8bbe\u5907\u957f\u5ea6\u3001\u7ed3\u679c\uff1a",
                                          t.devices.length,
                                          t,
                                          " at pages/bmsIndex/bmsIndex.vue:1635",
                                        ),
                                        t.devices.map(function (e) {
                                          [
                                            "\u672a\u77e5\u8bbe\u5907",
                                            "",
                                          ].includes(e.name) ||
                                            n.deviceList.find(function (t) {
                                              return t.name === e.name;
                                            }) ||
                                            n.deviceList.push(e);
                                        }),
                                        e(
                                          "log",
                                          "\u6709\u540d\u5b57\u7684\u8bbe\u5907\uff1a",
                                          n.deviceList,
                                          " at pages/bmsIndex/bmsIndex.vue:1642",
                                        ),
                                        n.isAutoConnectEnable)
                                      ) {
                                        var r = n.autoConnetDeviceId
                                          ? n.deviceList.find(function (e) {
                                              return (
                                                e.deviceId ===
                                                n.autoConnetDeviceId
                                              );
                                            })
                                          : n.autoConnetDeviceName
                                            ? n.deviceList.find(function (e) {
                                                return e.name.includes(
                                                  n.autoConnetDeviceName,
                                                );
                                              })
                                            : null;
                                        r
                                          ? (e(
                                              "log",
                                              "\u53d1\u73b0\u9700\u8981\u81ea\u52a8\u8fde\u63a5\u7684\u8bbe\u5907",
                                              " at pages/bmsIndex/bmsIndex.vue:1650",
                                            ),
                                            n.connect(r))
                                          : e(
                                              "log",
                                              "\u672a\u53d1\u73b0\u81ea\u52a8\u8fde\u63a5\u8bbe\u5907\uff0c\u81ea\u52a8\u91cd\u8fde",
                                              " at pages/bmsIndex/bmsIndex.vue:1654",
                                            );
                                      } else
                                        n.deviceList.length < 1
                                          ? e(
                                              "log",
                                              "\u672a\u53d1\u73b0\u6709\u540d\u5b57\u7684\u8bbe\u5907\uff0c\u81ea\u52a8\u91cd\u8fde",
                                              " at pages/bmsIndex/bmsIndex.vue:1658",
                                            )
                                          : e(
                                              "log",
                                              "\u5df2\u53d1\u73b0\u6709\u540d\u5b57\u7684\u8bbe\u5907",
                                              " at pages/bmsIndex/bmsIndex.vue:1660",
                                            );
                                    },
                                    fail: function (e) {
                                      uni.showToast({
                                        title:
                                          "\u672a\u83b7\u53d6\u5230\u8bbe\u5907\u4fe1\u606f,error:".concat(
                                            JSON.stringify(e),
                                          ),
                                        icon: "none",
                                      });
                                    },
                                  }));
                              });
                            },
                            fail: function (e) {
                              uni.showToast({
                                title:
                                  "\u641c\u7d22\u8bbe\u5907\u5931\u8d25,error:".concat(
                                    JSON.stringify(e),
                                  ),
                                icon: "none",
                              });
                            },
                          }));
                      },
                      fail: function (e) {
                        uni.showToast({
                          title: "\u8bf7\u6253\u5f00\u84dd\u7259,error:".concat(
                            JSON.stringify(e),
                          ),
                          icon: "none",
                          duration: 2e3,
                        });
                      },
                    });
                  },
                  fail: function (e) {
                    uni.showToast({
                      title: "\u8bf7\u6253\u5f00\u84dd\u7259,error:".concat(
                        JSON.stringify(e),
                      ),
                      icon: "none",
                      duration: 2e3,
                    });
                  },
                })));
          },
          selectDevice: function (e) {
            this.connect(e, !0);
          },
          connect: function (t) {
            var n =
              arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
            e("log", "selectDevice", t, " at pages/bmsIndex/bmsIndex.vue:1702");
            var r = this;
            return p(
              h.default.mark(function a() {
                var i, s, o;
                return h.default.wrap(function (a) {
                  for (;;)
                    switch ((a.prev = a.next)) {
                      case 0:
                        ((i = r).BluetoothState &&
                          (1 == O &&
                            ((s = t.deviceId),
                            (o = t.name),
                            i.setData(
                              {
                                strname: o,
                                currentDeviceName: o,
                                deviceId: String(s),
                              },
                              uni.setStorageSync("currentDeviceName", o),
                            )),
                          uni.createBLEConnection({
                            deviceId: i.deviceId,
                            success: function (t) {
                              (e(
                                "log",
                                "createBLEConnection-success:",
                                t,
                                " at pages/bmsIndex/bmsIndex.vue:1724",
                              ),
                                uni.stopBluetoothDevicesDiscovery({
                                  success: function (t) {
                                    (e(
                                      "log",
                                      "\u5df2\u505c\u6b62\u626b\u63cf\u8bbe\u5907,\u8bbe\u5907\u7684deviceId\uff1a",
                                      i.deviceId,
                                      String(s),
                                      " at pages/bmsIndex/bmsIndex.vue:1727",
                                    ),
                                      setTimeout(function () {
                                        uni.getBLEDeviceServices({
                                          deviceId: String(s),
                                          success: function (t) {
                                            e(
                                              "log",
                                              "getBLEDeviceServices-success",
                                              t,
                                              " at pages/bmsIndex/bmsIndex.vue:1733",
                                            );
                                            for (
                                              var n = 0;
                                              n < t.services.length;
                                              n++
                                            )
                                              -1 !=
                                                t.services[n].uuid
                                                  .toUpperCase()
                                                  .indexOf("FFE0") &&
                                                "FFE0" ==
                                                  t.services[n].uuid.substring(
                                                    4,
                                                    8,
                                                  ) &&
                                                (i.setData({
                                                  serviceID: t.services[n].uuid,
                                                }),
                                                uni.getBLEDeviceCharacteristics(
                                                  {
                                                    deviceId: i.deviceId,
                                                    serviceId: i.serviceID,
                                                    success: function (t) {
                                                      (e(
                                                        "log",
                                                        "===getBLEDeviceCharacteristics-success",
                                                        i.deviceId,
                                                        i.serviceID,
                                                        t.characteristics[0],
                                                        " at pages/bmsIndex/bmsIndex.vue:1749",
                                                      ),
                                                        i.setData({
                                                          notifyCharacteristicId:
                                                            t.characteristics[0]
                                                              .uuid,
                                                          writeCharacteristicId:
                                                            t.characteristics[0]
                                                              .uuid,
                                                          readCharacteristicId:
                                                            t.characteristics[0]
                                                              .uuid,
                                                        }),
                                                        (0,
                                                        v.notifyBLECharacteristicValueChange)(
                                                          i.deviceId,
                                                          i.serviceID,
                                                          i.notifyCharacteristicId,
                                                        ),
                                                        setTimeout(function () {
                                                          (U(i),
                                                            (Y = 1),
                                                            (C = 1));
                                                        }, 500));
                                                    },
                                                    fail: function (t) {
                                                      (r.handleClearTimeout(m),
                                                        e(
                                                          "log",
                                                          "getBLEDeviceCharacteristics-fail",
                                                          t,
                                                          " at pages/bmsIndex/bmsIndex.vue:1776",
                                                        ));
                                                    },
                                                  },
                                                ));
                                          },
                                          fail: function (t) {
                                            (r.handleClearTimeout(m),
                                              uni.showToast({
                                                title:
                                                  "\u65e0\u6cd5\u83b7\u53d6\u670d\u52a1,error:".concat(
                                                    JSON.stringify(t),
                                                  ),
                                              }),
                                              e(
                                                "log",
                                                "getBLEDeviceServices-fail",
                                                t,
                                                " at pages/bmsIndex/bmsIndex.vue:1785",
                                              ));
                                          },
                                        });
                                      }, 1e3));
                                  },
                                  fail: function (e) {
                                    r.handleClearTimeout(m);
                                  },
                                }),
                                i.setData({ isDeviceListShow: !1 }),
                                uni.showToast({
                                  title: i.$t("status.connectSuccess"),
                                  icon: "success",
                                  duration: 3e3,
                                }),
                                uni.hideLoading(),
                                i.setData({ isConnected: !0 }),
                                i.resetBatteryInfo(),
                                n &&
                                  (i.setData({
                                    autoConnetDeviceName: o,
                                    autoConnetDeviceId: i.deviceId,
                                  }),
                                  uni.setStorageSync("autoConnetDeviceName", o),
                                  uni.setStorageSync(
                                    "autoConnetDeviceId",
                                    i.deviceId,
                                  )));
                            },
                            fail: function (t) {
                              e(
                                "log",
                                "createBLEConnection-fail",
                                t,
                                " at pages/bmsIndex/bmsIndex.vue:1819",
                              );
                            },
                          })),
                          uni.onBLECharacteristicValueChange(function (e) {
                            var t,
                              n =
                                ((t = e.value),
                                Array.prototype.map
                                  .call(new Uint8Array(t), function (e) {
                                    return ("00" + e.toString(16)).slice(-2);
                                  })
                                  .join("-"));
                            if (20 == (x = (n.length + 1) / 3) && 1 == S) {
                              for (var r = n.split("-"), a = 0; a < 20; a++)
                                w[a + D] = parseInt("0x" + r[a]);
                              D += x;
                            } else if ((x < 20 || x > 20) && 1 == S) {
                              r = n.split("-");
                              for (var s = 0; s < x; s++)
                                w[s + D] = parseInt("0x" + r[s]);
                              ((S = 0), (D = 0));
                              var o = w.length,
                                u = w[2];
                              if (131 == u && 202 != u && o > 20) {
                                var c = 256 * w[10] + w[11],
                                  l = 256 * w[12] + w[13],
                                  d = (256 * w[14] + w[15]) / 2,
                                  f = 256 * w[30] + w[31],
                                  _ = 256 * w[32] + w[33],
                                  m = (256 * w[34] + w[35]) / 2,
                                  h = (256 * w[50] + w[51]) / 100,
                                  p = (256 * w[54] + w[55]) / 4,
                                  v = (256 * w[60] + w[61]) / 100,
                                  b = (256 * w[64] + w[65]) / 4;
                                i.setData({
                                  Singer_Over_Unit_Vol: c,
                                  Singer_Recover_Unit_Vol: l,
                                  Singer_Over_Time_Unit_Vol: d,
                                  Singer_Under_Unit_Vol: f,
                                  Singer_Under_Recover_Unit_Vol: _,
                                  Singer_Under_Time_Unit_Vol: m,
                                  CHG_Over_Unit_Current: h,
                                  CHG_Over_Time_Unit_Current: p,
                                  DSG_Over_Unit_Current: v,
                                  DSG_Over_Time_Unit_Current: b,
                                });
                              } else if (131 != u && 202 == u) {
                                var Y =
                                    (4294967296 * w[5] +
                                      65536 * w[6] +
                                      256 * w[7] +
                                      w[8]) /
                                    1e3,
                                  j =
                                    (4294967296 * w[9] +
                                      65536 * w[10] +
                                      256 * w[11] +
                                      w[12]) /
                                    1e3;
                                i.setData({
                                  totalOutput: j.toFixed(1),
                                  totalInput: Y.toFixed(1),
                                });
                              } else if (
                                131 != u &&
                                202 != u &&
                                (65535 & I(w, u + 3)) ==
                                  256 * w[u + 3] + w[u + 4]
                              ) {
                                if (24 == w[2]) {
                                  var O =
                                    P(w[3].toString(16)) +
                                    P(w[4].toString(16)) +
                                    P(w[5].toString(16)) +
                                    P(w[6].toString(16)) +
                                    P(w[7].toString(16)) +
                                    P(w[8].toString(16)) +
                                    P(w[9].toString(16)) +
                                    P(w[10].toString(16)) +
                                    P(w[11].toString(16)) +
                                    P(w[12].toString(16)) +
                                    P(w[13].toString(16)) +
                                    P(w[14].toString(16)) +
                                    P(w[15].toString(16)) +
                                    P(w[16].toString(16)) +
                                    P(w[17].toString(16)) +
                                    P(w[18].toString(16)) +
                                    P(w[19].toString(16)) +
                                    P(w[20].toString(16)) +
                                    P(w[21].toString(16)) +
                                    P(w[22].toString(16)) +
                                    P(w[23].toString(16)) +
                                    P(w[24].toString(16)) +
                                    P(w[25].toString(16)) +
                                    P(w[26].toString(16));
                                  i.setData({ BT_ID: O });
                                } else if (58 == w[2]) {
                                  var A = (256 * w[3] + w[4]) / 100,
                                    E = 256 * w[5] + w[6],
                                    $ = 256 * w[7] + w[8],
                                    H = (256 * w[9] + w[10]) / 100,
                                    U = 256 * w[11] + w[12],
                                    B = 256 * w[13] + w[14],
                                    F = 0,
                                    N = "",
                                    R = "";
                                  (0 == B || (B > 0 && B < 25536)
                                    ? (F = B / 100) > 0 &&
                                      H > 0 &&
                                      $ > 0 &&
                                      (R =
                                        "\uff0c" +
                                        (((100 * H) / $ - H) / F)
                                          .toFixed(2)
                                          .toString() +
                                        i.$t("status.hoursFull"))
                                    : ((F = (B - 65536) / 100),
                                      (R =
                                        "\uff0c" +
                                        Math.abs(H / F)
                                          .toFixed(2)
                                          .toString() +
                                        i.$t("status.hoursEmpty"))),
                                    0 == F
                                      ? ((N = i.$t("status.atRest")),
                                        i.setData({
                                          batterStatusFlag: 0,
                                          batterStatusText: N,
                                        }))
                                      : F > 0
                                        ? ((N = i.$t("status.charging")),
                                          i.setData({
                                            batterStatusFlag: 2,
                                            batterStatusText: N,
                                            restTime: R,
                                          }))
                                        : ((N = i.$t("status.discharging")),
                                          i.setData({
                                            batterStatusFlag: 1,
                                            batterStatusText: N,
                                            restTime: R,
                                          })));
                                  var W = 256 * w[15] + w[16];
                                  W > 100 && (W = 100 - W);
                                  var z = 256 * w[17] + w[18];
                                  z > 100 && (z = 100 - z);
                                  var V = 256 * w[19] + w[20];
                                  V > 100 && (V = 100 - V);
                                  for (
                                    var q = E, G = 0, J = 0;
                                    J < 2 * q;
                                    J += 2
                                  )
                                    ((M[G] =
                                      (256 * w[21 + J] + w[22 + J]) / 1e3),
                                      (L[G] =
                                        (256 * w[21 + J] + w[22 + J]) / 1e3),
                                      (k[G] =
                                        (256 * w[21 + J] + w[22 + J]) / 1e3),
                                      ++G == E && (G = 0));
                                  for (a = 0; a < q - 1; a++)
                                    for (var Q = 0; Q < q - 1 - a; Q++)
                                      if (k[Q] > k[Q + 1]) {
                                        var K = k[Q + 1];
                                        ((k[Q + 1] = k[Q]), (k[Q] = K));
                                      }
                                  var X = k[q - 1];
                                  for (a = 0; a < q; a++)
                                    if (X == M[a]) {
                                      var Z = a + 1;
                                      break;
                                    }
                                  for (a = 0; a < q - 1; a++)
                                    for (Q = 0; Q < q - 1 - a; Q++)
                                      L[Q] < L[Q + 1] &&
                                        ((K = L[Q + 1]),
                                        (L[Q + 1] = L[Q]),
                                        (L[Q] = K));
                                  var ee = L[q - 1];
                                  for (a = 0; a < q; a++)
                                    if (ee == M[a]) {
                                      var te = a + 1;
                                      break;
                                    }
                                  (i.setData({
                                    Unit_Vol: A,
                                    Unit_num: E,
                                    remainPercent: $,
                                    remainPercentStorage: $,
                                    remainAh: H,
                                    remainAhStorage: H,
                                    healthPercent: U,
                                    Unit_Current: Math.abs(F),
                                    Unit_IN_Temp: W,
                                    Unit_Temp_Temp: z,
                                    Unit_MOS_Temp: V,
                                    Unit_Vol_Arry: M,
                                    maxvol: X,
                                    minvol: ee,
                                    avervol: X - ee,
                                    Unit_Max_Num: Z,
                                    Unit_Min_Num: te,
                                  }),
                                    1 == C &&
                                      i.BT_ID.length >= 24 &&
                                      ((C = 2),
                                      uni.login({
                                        success: function (e) {
                                          e.code;
                                        },
                                      })),
                                    uni.setStorageSync(
                                      "remainPercentStorage",
                                      $,
                                    ),
                                    uni.setStorageSync("remainAhStorage", H));
                                  var ne =
                                      i.remainAh > 0 && i.remainPercent > 0
                                        ? (
                                            (i.remainAh / i.remainPercent) *
                                            100
                                          ).toFixed(0)
                                        : 0,
                                    re =
                                      ne > 0 && i.healthPercent > 0
                                        ? (
                                            ((i.remainAh / i.remainPercent) *
                                              100) /
                                            (i.healthPercent / 100)
                                          ).toFixed(0)
                                        : 0;
                                  i.setData({
                                    CurrentCapacity: ne,
                                    DesignCapacity: re,
                                  });
                                } else if (7 == w[2]) {
                                  var ae = w[3];
                                  ((T = []),
                                    (g = 0),
                                    4 & ae &&
                                      ((T[g] = i.$t("alarm.chargeOvercurrent")),
                                      g++),
                                    8 & ae &&
                                      ((T[g] = i.$t(
                                        "alarm.dischargeOvercurrent",
                                      )),
                                      g++),
                                    16 & ae &&
                                      ((T[g] = i.$t(
                                        "alarm.shortCircuitProtection",
                                      )),
                                      g++),
                                    32 & ae &&
                                      ((T[g] = i.$t(
                                        "alarm.highChargeTemperature",
                                      )),
                                      g++),
                                    64 & ae &&
                                      ((T[g] = i.$t(
                                        "alarm.highDischargeTemperature",
                                      )),
                                      g++),
                                    128 & ae &&
                                      ((T[g] = i.$t(
                                        "alarm.lowChargeTemperature",
                                      )),
                                      g++),
                                    1 & w[4] &&
                                      ((T[g] = i.$t(
                                        "alarm.lowDischargeTemperature",
                                      )),
                                      g++),
                                    2 & w[4] &&
                                      ((T[g] = i.$t("alarm.chargeMosBroken")),
                                      g++),
                                    4 & w[4] &&
                                      ((T[g] = i.$t(
                                        "alarm.dischargeMosBroken",
                                      )),
                                      g++),
                                    (240 & w[4] || 255 & w[5] || 255 & w[6]) &&
                                      ((T[g] = i.$t(
                                        "alarm.cellOvervoltageProtection",
                                      )),
                                      g++),
                                    (255 & w[7] || 255 & w[8] || 255 & w[9]) &&
                                      ((T[g] = i.$t(
                                        "alarm.cellUndervoltageProtection",
                                      )),
                                      g++),
                                    i.setData({ AlarmArry: T }));
                                }
                                var ie = y.formatTime(new Date());
                                (i.setData({ updateTime: ie }),
                                  uni.setStorageSync("updateTime", ie));
                              }
                            }
                          }),
                          uni.onBLEConnectionStateChange(function (n) {
                            (e(
                              "log",
                              "device "
                                .concat(
                                  n.deviceId,
                                  " state has changed, connected: ",
                                )
                                .concat(n.connected),
                              " at pages/bmsIndex/bmsIndex.vue:2010",
                            ),
                              (r.msgType = "".concat(
                                n.connected ? "success" : "error",
                              )),
                              (r.messageText = ""
                                .concat(r.$t("device"), "\uff1a")
                                .concat(t.name)
                                .concat(
                                  n.connected
                                    ? r.$t("status.connected")
                                    : r.$t("status.disconnected"),
                                )),
                              r.$refs.message.open(),
                              (r.isConnected = n.connected),
                              !_isConnected && r.handleClearTimeout(m));
                          }));
                      case 5:
                      case "end":
                        return a.stop();
                    }
                }, a);
              }),
            )();
          },
          sendInstruction: function (t) {
            var n = new ArrayBuffer(t.length),
              r = new DataView(n);
            t.forEach(function (e, t) {
              r.setUint8(t, e);
            });
            for (var a = 0, i = n.byteLength; i > 0; ) {
              var s = void 0;
              i > 18
                ? ((s = n.slice(a, a + 18)),
                  (a += 18),
                  (i -= 18),
                  uni.writeBLECharacteristicValue({
                    characteristicId: this.writeCharacteristicId,
                    deviceId: this.deviceId,
                    serviceId: this.serviceID,
                    value: s,
                    writeType: "write",
                    success: function (e) {},
                    fail: function (t) {
                      e(
                        "log",
                        "writeBLECharacteristicValue fail1",
                        JSON.stringify(t),
                        " at pages/bmsIndex/bmsIndex.vue:2050",
                      );
                    },
                  }),
                  H(20))
                : ((s = n.slice(a, a + i)),
                  (a += i),
                  (i -= i),
                  uni.writeBLECharacteristicValue({
                    characteristicId: this.writeCharacteristicId,
                    deviceId: this.deviceId,
                    serviceId: this.serviceID,
                    value: s,
                    writeType: "write",
                    success: function (e) {},
                    fail: function (t) {
                      e(
                        "log",
                        "writeBLECharacteristicValue fail2",
                        JSON.stringify(t),
                        " at pages/bmsIndex/bmsIndex.vue:2064",
                      );
                    },
                  }),
                  H(20));
            }
          },
          sendInstruction1: function (t) {
            var n = new ArrayBuffer(t.length),
              r = new DataView(n);
            t.forEach(function (e, t) {
              r.setUint8(t, e);
            });
            for (var a = 0, i = n.byteLength; i > 0; ) {
              var s = void 0;
              i > 44
                ? ((s = n.slice(a, a + 44)),
                  (a += 44),
                  (i -= 44),
                  uni.writeBLECharacteristicValue({
                    characteristicId: this.writeCharacteristicId,
                    deviceId: this.deviceId,
                    serviceId: this.serviceID,
                    value: s,
                    writeType: "writeNoResponse",
                    success: function (e) {},
                    fail: function (t) {
                      e(
                        "log",
                        "writeBLECharacteristicValue fail",
                        t.errMsg,
                        " at pages/bmsIndex/bmsIndex.vue:2091",
                      );
                    },
                  }),
                  H(20))
                : ((s = n.slice(a, a + i)),
                  (a += i),
                  (i -= i),
                  uni.writeBLECharacteristicValue({
                    characteristicId: this.writeCharacteristicId,
                    deviceId: this.deviceId,
                    serviceId: this.serviceID,
                    value: s,
                    writeType: "writeNoResponse",
                    success: function (e) {},
                    fail: function (t) {
                      e(
                        "log",
                        "writeBLECharacteristicValue fail",
                        t.errMsg,
                        " at pages/bmsIndex/bmsIndex.vue:2103",
                      );
                    },
                  }),
                  H(20));
            }
          },
          updateBluetooth: function () {
            ((x = 0),
              (S = 0),
              (w = []),
              0 == this.pageIndex
                ? (0 == b
                    ? (this.sendInstruction(this.cm.updateBluetooth1), b++)
                    : 1 == b
                      ? (this.sendInstruction(this.cm.updateBluetooth2), b++)
                      : 2 == b
                        ? (this.sendInstruction(this.cm.updateBluetooth3), b++)
                        : 3 == b &&
                          (this.sendInstruction(this.cm.updateBluetooth4),
                          (b = 0)),
                  (S = 1))
                : 1 == this.pageIndex &&
                  (1 == b
                    ? (this.sendInstruction(this.cm.updateBluetooth5),
                      (S = 1),
                      (b = 0))
                    : ((S = 1),
                      this.sendInstruction(this.cm.updateBluetooth6),
                      (b = 1))));
          },
          disconnectBluetooth: function () {
            var t = this;
            ((C = 0),
              (Y = 0),
              3,
              t.handleClearTimeout(m),
              t.setData({
                deviceListTitle: t.$t("selectADevice"),
                isDeviceListShow: !1,
                password_Flag: 0,
                pageHide: !0,
                isAutoConnectEnable: !1,
              }),
              t.isConnected
                ? uni.closeBLEConnection({
                    deviceId: t.deviceId,
                    success: function (n) {
                      (e(
                        "log",
                        "\u65ad\u5f00\u8bbe\u5907-success",
                        t.deviceId,
                        " at pages/bmsIndex/bmsIndex.vue:2146",
                      ),
                        uni.showToast({
                          title: t.$t("status.deviceDisconnected"),
                          icon: "success",
                          duration: 1500,
                        }),
                        t.setData({ isConnected: !1 }),
                        t.resetBatteryInfo());
                    },
                    fail: function (t) {
                      e(
                        "log",
                        "\u65ad\u5f00\u8bbe\u5907-fail",
                        t,
                        " at pages/bmsIndex/bmsIndex.vue:2159",
                      );
                    },
                  })
                : uni.showToast({
                    title: t.$t("status.notConnected"),
                    icon: "error",
                    duration: 1500,
                  }),
              uni.stopBluetoothDevicesDiscovery({
                success: function (t) {
                  e(
                    "log",
                    "stopBluetoothDevicesDiscovery",
                    t,
                    " at pages/bmsIndex/bmsIndex.vue:2171",
                  );
                },
              }),
              uni.closeBluetoothAdapter({
                success: function (t) {
                  e(
                    "log",
                    "closeBluetoothAdapter-success",
                    t,
                    " at pages/bmsIndex/bmsIndex.vue:2177",
                  );
                },
                fail: function (t) {
                  e(
                    "log",
                    "closeBluetoothAdapter-fail",
                    t,
                    " at pages/bmsIndex/bmsIndex.vue:2180",
                  );
                },
              }));
          },
          handleCancel: function () {
            (uni.hideLoading(),
              this.setData({
                isDeviceListShow: !1,
                showname: !0,
                isAutoConnectEnable: !1,
              }),
              uni.stopBluetoothDevicesDiscovery({
                success: function (t) {
                  e(
                    "log",
                    "stopBluetoothDevicesDiscovery",
                    t,
                    " at pages/bmsIndex/bmsIndex.vue:2194",
                  );
                },
              }));
          },
          handleRefresh: function () {
            var t = this;
            if (
              (this.setData({ isAutoConnectEnable: !1 }),
              e(
                "log",
                "\u624b\u52a8\u5237\u65b0",
                " at pages/bmsIndex/bmsIndex.vue:2203",
              ),
              uni.hideLoading(),
              t.isAutoConnectEnable)
            ) {
              var n = t.autoConnetDeviceId
                ? t.deviceList.find(function (e) {
                    return e.deviceId === t.autoConnetDeviceId;
                  })
                : t.autoConnetDeviceName
                  ? t.deviceList.find(function (e) {
                      return e.name.includes(t.autoConnetDeviceName);
                    })
                  : null;
              n
                ? (e(
                    "log",
                    "handleRefresh\u53d1\u73b0\u9700\u8981\u81ea\u52a8\u8fde\u63a5\u7684\u8bbe\u5907",
                    " at pages/bmsIndex/bmsIndex.vue:2212",
                  ),
                  t.connect(n))
                : (e(
                    "log",
                    "handleRefresh\u672a\u53d1\u73b0\u81ea\u52a8\u8fde\u63a5\u8bbe\u5907\uff0c\u81ea\u52a8\u91cd\u8fde",
                    " at pages/bmsIndex/bmsIndex.vue:2216",
                  ),
                  t.bluetooth());
            } else
              t.deviceList.length < 1
                ? (e(
                    "log",
                    "handleRefresh\u672a\u53d1\u73b0\u6709\u540d\u5b57\u7684\u8bbe\u5907\uff0c\u81ea\u52a8\u91cd\u8fde",
                    " at pages/bmsIndex/bmsIndex.vue:2221",
                  ),
                  t.bluetooth())
                : (e(
                    "log",
                    "handleRefresh\u5df2\u53d1\u73b0\u6709\u540d\u5b57\u7684\u8bbe\u5907",
                    " at pages/bmsIndex/bmsIndex.vue:2224",
                  ),
                  t.bluetooth());
          },
          switchPage: function (t) {
            e(
              "log",
              "switchPage",
              t.currentTarget.dataset.index,
              " at pages/bmsIndex/bmsIndex.vue:2229",
            );
            var n = t.currentTarget.dataset.index;
            (0 == n
              ? (1 == Y && (3, this.serviceID && U(this)),
                this.setData({ pageState: n, pageIndex: n }))
              : 1 == n || 2 == n
                ? (3,
                  this.setData({ pageState: n, pageHide: !0, pageIndex: n }))
                : 3 == n && (3, this.setData({ pageState: n, pageIndex: n })),
              e(
                "log",
                "pageIndex",
                this.pageIndex,
                " at pages/bmsIndex/bmsIndex.vue:2258",
              ));
          },
          Bms_Set_BT_ID: function () {
            this.$refs.Bms_Set_BT_ID.open();
          },
          Bms_BT_ID_confirm: function (e) {
            if ("" != e) {
              e = String(e);
              var t = this.cm.Bms_BT_ID_confirm;
              if (24 == e.length) {
                ((t[9] = Number(A(e.slice(0, 1)))),
                  (t[10] = Number(A(e.slice(1, 2)))),
                  (t[11] = Number(A(e.slice(2, 3)))),
                  (t[12] = Number(A(e.slice(3, 4)))),
                  (t[13] = Number(A(e.slice(4, 5)))),
                  (t[14] = Number(A(e.slice(5, 6)))),
                  (t[15] = Number(A(e.slice(6, 7)))),
                  (t[16] = Number(A(e.slice(7, 8)))),
                  (t[17] = Number(A(e.slice(8, 9)))),
                  (t[18] = Number(A(e.slice(9, 10)))),
                  (t[19] = Number(A(e.slice(10, 11)))),
                  (t[20] = Number(A(e.slice(11, 12)))),
                  (t[21] = Number(A(e.slice(12, 13)))),
                  (t[22] = Number(A(e.slice(13, 14)))),
                  (t[23] = Number(A(e.slice(14, 15)))),
                  (t[24] = Number(A(e.slice(15, 16)))),
                  (t[25] = Number(A(e.slice(16, 17)))),
                  (t[26] = Number(A(e.slice(17, 18)))),
                  (t[27] = Number(A(e.slice(18, 19)))),
                  (t[28] = Number(A(e.slice(19, 20)))),
                  (t[29] = Number(A(e.slice(20, 21)))),
                  (t[30] = Number(A(e.slice(21, 22)))),
                  (t[31] = Number(A(e.slice(22, 23)))),
                  (t[32] = Number(A(e.slice(23, 24)))));
                var n = $(t, t.length);
                (this.sendInstruction(n),
                  uni.showToast({
                    title: this.$t("commandSent"),
                    icon: "success",
                    duration: 1500,
                  }),
                  this.$refs.Bms_Set_BT_ID.close());
              } else
                uni.showToast({
                  title: this.$t("error.bluetoothCodeNot24digits"),
                  icon: "error",
                  duration: 2500,
                });
            }
          },
          Bms_BT_ID_Text: function (t) {
            var n = t.detail.value;
            "" != n &&
              (this.setData({ SetBT_ID: n }),
              e("log", n, " at pages/bmsIndex/bmsIndex.vue:2312"));
          },
          Bms_Set_BT_NAME: function () {
            this.$refs.Bms_Set_BT_NAME.open();
          },
          Bms_BT_NAME_confirm: function (t) {
            "" != t &&
              ((t = String(t)),
              e(
                "log",
                "\u81ea\u52a8\u8fde\u63a5\u8bbe\u5907\u540d\u79f0\u4fee\u6539\u6210\u529f",
                " at pages/bmsIndex/bmsIndex.vue:2320",
              ),
              uni.showToast({
                title: "\u4fee\u6539\u6210\u529f",
                icon: "success",
                duration: 1500,
              }),
              this.setData({ autoConnetDeviceName: t, autoConnetDeviceId: "" }),
              this.$refs.Bms_Set_BT_NAME.close(),
              uni.setStorageSync("autoConnetDeviceName", t),
              uni.setStorageSync("autoConnetDeviceId", ""));
          },
          Bms_BT_NAME_Text: function (e) {
            var t = e.detail.value;
            this.setData({ SetBT_NAME: t });
          },
          Bms_Set_CHGMOS_On: function (e) {
            (this.sendInstruction(this.cm.Bms_Set_CHGMOS_On),
              uni.showToast({
                title: this.$t("commandSent"),
                icon: "success",
                duration: 1500,
              }));
          },
          Bms_Set_CHGMOS_Off: function (e) {
            (this.sendInstruction(this.cm.Bms_Set_CHGMOS_Off),
              uni.showToast({
                title: this.$t("commandSent"),
                icon: "success",
                duration: 1500,
              }));
          },
          Bms_Set_DSGMOS_On: function (e) {
            (this.sendInstruction(this.cm.Bms_Set_DSGMOS_On),
              uni.showToast({
                title: this.$t("commandSent"),
                icon: "success",
                duration: 1500,
              }));
          },
          Bms_Set_DSGMOS_Off: function (e) {
            (this.sendInstruction(this.cm.Bms_Set_DSGMOS_Off),
              uni.showToast({
                title: this.$t("commandSent"),
                icon: "success",
                duration: 1500,
              }));
          },
          Bms_Set_Junhen_On: function (e) {
            (this.sendInstruction(this.cm.Bms_Set_Junhen_On),
              uni.showToast({
                title: this.$t("commandSent"),
                icon: "success",
                duration: 1500,
              }));
          },
          Bms_Set_Junhen_Off: function (e) {
            (this.sendInstruction(this.cm.Bms_Set_Junhen_Off),
              uni.showToast({
                title: this.$t("commandSent"),
                icon: "success",
                duration: 1500,
              }));
          },
          Bms_Set_Fen_On: function (e) {
            (this.sendInstruction(this.cm.Bms_Set_Fen_On),
              uni.showToast({
                title: this.$t("commandSent"),
                icon: "success",
                duration: 1500,
              }));
          },
          Bms_Set_Fen_Off: function (e) {
            (this.sendInstruction(this.cm.Bms_Set_Fen_Off),
              uni.showToast({
                title: this.$t("commandSent"),
                icon: "success",
                duration: 1500,
              }));
          },
          Bms_Set_CanceAlarm_On: function (e) {
            (this.sendInstruction(this.cm.Bms_Set_CanceAlarm_On),
              uni.showToast({
                title: this.$t("commandSent"),
                icon: "success",
                duration: 1500,
              }));
          },
          Bms_Set_CanceAlarm_On1: function (e) {
            (this.sendInstruction1(this.cm.Bms_Set_CanceAlarm_On1),
              uni.showToast({
                title: this.$t("commandSent"),
                icon: "success",
                duration: 1500,
              }));
          },
          Bms_Set_ChgP_On: function (e) {
            (this.sendInstruction(this.cm.Bms_Set_ChgP_On),
              uni.showToast({
                title: this.$t("commandSent"),
                icon: "success",
                duration: 1500,
              }));
          },
          Bms_Set_ChgP_Off: function (e) {
            (this.sendInstruction(this.cm.Bms_Set_ChgP_Off),
              uni.showToast({
                title: this.$t("commandSent"),
                icon: "success",
                duration: 1500,
              }));
          },
          Bms_Set_Restart_On: function (e) {
            (this.sendInstruction(this.cm.Bms_Set_Sleep),
              uni.showToast({
                title: this.$t("commandSent"),
                icon: "success",
                duration: 1500,
              }));
          },
          Bms_Set_Reinit_On: function (e) {
            (this.sendInstruction(this.cm.Bms_Set_Reinit_On),
              uni.showToast({
                title: this.$t("commandSent"),
                icon: "success",
                duration: 1500,
              }));
          },
          Bms_Set_Singer_Over_Unit_Vol: function () {
            this.$refs.Bms_Set_Singer_Over_Unit_Vol.open();
          },
          Bms_Singer_Over_Unit_Vol_confirm: function (e) {
            if ("" != e) {
              e = Number(e);
              var t = this.cm.Bms_Singer_Over_Unit_Vol_confirm;
              ((t[9] = e >> 8), (t[10] = 255 & e));
              var n = $(t, t.length);
              (this.sendInstruction(n),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_Set_Singer_Over_Unit_Vol.close());
            }
          },
          Bms_Singer_Over_Unit_Vol_Text: function (t) {
            var n = t.detail.value;
            "" != n &&
              (this.setData({ SetSinger_Over_Unit_Vol: parseInt(n) }),
              e("log", n, " at pages/bmsIndex/bmsIndex.vue:2477"));
          },
          Bms_Set_Singer_Recover_Unit_Vol: function () {
            this.$refs.Bms_Set_Singer_Recover_Unit_Vol.open();
          },
          Bms_Singer_Recover_Unit_Vol_confirm: function (e) {
            if ("" != e) {
              e = Number(e);
              var t = this.cm.Bms_Singer_Recover_Unit_Vol_confirm;
              ((t[9] = e >> 8), (t[10] = 255 & e));
              var n = $(t, t.length);
              (this.sendInstruction(n),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_Set_Singer_Recover_Unit_Vol.close());
            }
          },
          Bms_Singer_Recover_Unit_Vol_Text: function (t) {
            var n = t.detail.value;
            "" != n &&
              (this.setData({ SetSinger_Recover_Unit_Vol: parseInt(n) }),
              e("log", n, " at pages/bmsIndex/bmsIndex.vue:2503"));
          },
          Bms_Singer_Over_Time_Unit_Vol: function () {
            this.$refs.Bms_Singer_Over_Time_Unit_Vol.open();
          },
          Bms_Singer_Over_Time_Unit_Vol_confirm: function (e) {
            if ("" != e) {
              e = Number(2 * e);
              var t = this.cm.Bms_Singer_Over_Time_Unit_Vol_confirm;
              ((t[9] = e >> 8), (t[10] = 255 & e));
              var n = $(t, t.length);
              (this.sendInstruction(n),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_Singer_Over_Time_Unit_Vol.close());
            }
          },
          Bms_Singer_Over_Time_Unit_Vol_Text: function (e) {
            var t = e.detail.value;
            "" != t &&
              this.setData({ SetSinger_Over_Time_Unit_Vol: parseInt(t) });
          },
          Bms_Set_Singer_Under_Unit_Vol: function () {
            this.$refs.Bms_Set_Singer_Under_Unit_Vol.open();
          },
          Bms_Singer_Under_Unit_Vol_confirm: function (e) {
            if ("" != e) {
              e = Number(e);
              var t = this.cm.Bms_Singer_Under_Unit_Vol_confirm;
              ((t[9] = e >> 8), (t[10] = 255 & e));
              var n = $(t, t.length);
              (this.sendInstruction(n),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_Set_Singer_Under_Unit_Vol.close());
            }
          },
          Bms_Singer_Under_Unit_Vol_Text: function (e) {
            var t = e.detail.value;
            "" != t && this.setData({ SetSinger_Under_Unit_Vol: parseInt(t) });
          },
          Bms_Set_Singer_Under_Recover_Unit_Vol: function () {
            this.$refs.Bms_Set_Singer_Under_Recover_Unit_Vol.open();
          },
          Bms_Singer_Under_Recover_Unit_Vol_confirm: function (e) {
            if ("" != e) {
              e = Number(e);
              var t = this.cm.Bms_Singer_Under_Recover_Unit_Vol_confirm;
              ((t[9] = e >> 8), (t[10] = 255 & e));
              var n = $(t, t.length);
              (this.sendInstruction(n),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_Set_Singer_Under_Recover_Unit_Vol.close());
            }
          },
          Bms_Singer_Under_Recover_Unit_Vol_Text: function (e) {
            var t = e.detail.value;
            "" != t &&
              this.setData({ SetSinger_Under_Recover_Unit_Vol: parseInt(t) });
          },
          Bms_Singer_Under_Time_Unit_Vol: function () {
            this.$refs.Bms_Singer_Under_Time_Unit_Vol.open();
          },
          Bms_Singer_Under_Time_Unit_Vol_confirm: function (e) {
            if ("" != e) {
              e = Number(2 * e);
              var t = this.cm.Bms_Singer_Under_Time_Unit_Vol_confirm;
              ((t[9] = e >> 8), (t[10] = 255 & e));
              var n = $(t, t.length);
              (this.sendInstruction(n),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_Singer_Under_Time_Unit_Vol.close());
            }
          },
          Bms_Singer_Under_Time_Unit_Vol_Text: function (t) {
            var n = t.detail.value;
            "" != n &&
              (this.setData({ SetSinger_Under_Time_Unit_Vol: parseInt(n) }),
              e("log", n, " at pages/bmsIndex/bmsIndex.vue:2609"));
          },
          Bms_Set_DSG_Over_Unit_Current: function () {
            this.$refs.Bms_Set_DSG_Over_Unit_Current.open();
          },
          Bms_DSG_Over_Unit_Current_confirm: function (e) {
            if ("" != e) {
              e = Number(100 * e);
              var t = this.cm.Bms_DSG_Over_Unit_Current_confirm;
              ((t[9] = e >> 8), (t[10] = 255 & e));
              var n = $(t, t.length);
              (this.sendInstruction(n),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_Set_DSG_Over_Unit_Current.close());
            }
          },
          Bms_DSG_Over_Unit_Current_Text: function (t) {
            var n = t.detail.value;
            "" != n &&
              (this.setData({ SetDSG_Over_Unit_Current: parseInt(n) }),
              e("log", n, " at pages/bmsIndex/bmsIndex.vue:2635"));
          },
          Bms_DSG_Over_Time_Unit_Current: function () {
            this.$refs.Bms_DSG_Over_Time_Unit_Current.open();
          },
          Bms_DSG_Over_Time_Unit_Current_confirm: function (e) {
            if ("" != e) {
              e = Number(4 * e);
              var t = this.cm.Bms_DSG_Over_Time_Unit_Current_confirm;
              ((t[9] = e >> 8), (t[10] = 255 & e));
              var n = $(t, t.length);
              (this.sendInstruction(n),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_DSG_Over_Time_Unit_Current.close());
            }
          },
          Bms_DSG_Over_Time_Unit_Current_Text: function (e) {
            var t = e.detail.value;
            "" != t &&
              this.setData({ SetDSG_Over_Time_Unit_Current: parseInt(t) });
          },
          Bms_Set_CHG_Over_Unit_Current: function () {
            this.$refs.Bms_Set_CHG_Over_Unit_Current.open();
          },
          Bms_CHG_Over_Unit_Current_confirm: function (e) {
            if ("" != e) {
              e = Number(100 * e);
              var t = this.cm.Bms_CHG_Over_Unit_Current_confirm;
              ((t[9] = e >> 8), (t[10] = 255 & e));
              var n = $(t, t.length);
              (this.sendInstruction(n),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_Set_CHG_Over_Unit_Current.close());
            }
          },
          Bms_CHG_Over_Unit_Current_Text: function (e) {
            var t = e.detail.value;
            "" != t && this.setData({ SetCHG_Over_Unit_Current: parseInt(t) });
          },
          Bms_CHG_Over_Time_Unit_Current: function () {
            this.$refs.Bms_CHG_Over_Time_Unit_Current.open();
          },
          Bms_CHG_Over_Time_Unit_Current_cancel: function () {
            this.setData({ CHG_Over_Time_Unit_Current_hide: !0 });
          },
          Bms_CHG_Over_Time_Unit_Current_confirm: function (e) {
            if ("" != e) {
              e = Number(4 * e);
              var t = this.cm.Bms_CHG_Over_Time_Unit_Current_confirm;
              ((t[9] = e >> 8), (t[10] = 255 & e));
              var n = $(t, t.length);
              (this.sendInstruction(n),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_CHG_Over_Time_Unit_Current.close());
            }
          },
          Bms_CHG_Over_Time_Unit_Current_Text: function (e) {
            var t = e.detail.value;
            "" != t &&
              this.setData({ SetCHG_Over_Time_Unit_Current: parseInt(t) });
          },
          Bms_Set_mosOverTemp: function () {
            this.$refs.Bms_Set_mosOverTemp.open();
          },
          Bms_mosOverTemp_confirm: function (e) {
            if ("" != e) {
              ((this.mosOverTemp = e),
                uni.setStorageSync("mosOverTemp", e),
                (e = Number(10 * e + 2731)));
              var t = this.cm.Bms_mosOverTemp_confirm;
              ((t[9] = e >> 8), (t[10] = 255 & e));
              var n = $(t, t.length);
              (this.sendInstruction(n),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_Set_mosOverTemp.close());
            }
          },
          Bms_mosOverTemp_Text: function (t) {
            var n = t.detail.value;
            "" != n &&
              (this.setData({ setMosOverTemp: parseInt(n) }),
              e("log", n, " at pages/bmsIndex/bmsIndex.vue:2748"));
          },
          Bms_mosResetTemp: function () {
            this.$refs.Bms_mosResetTemp.open();
          },
          Bms_mosResetTemp_confirm: function (e) {
            if ("" != e) {
              ((this.mosResetTemp = e),
                uni.setStorageSync("mosResetTemp", e),
                (e = Number(10 * e + 2731)));
              var t = this.cm.Bms_mosResetTemp_confirm;
              ((t[9] = e >> 8), (t[10] = 255 & e));
              var n = $(t, t.length);
              (this.sendInstruction(n),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_mosResetTemp.close());
            }
          },
          Bms_mosResetTemp_Text: function (t) {
            var n = t.detail.value;
            "" != n &&
              (this.setData({ setMosResetTemp: parseInt(n) }),
              e("log", n, " at pages/bmsIndex/bmsIndex.vue:2778"));
          },
          Bms_Set_Unitnei_Over_Temp: function () {
            this.$refs.Bms_Set_Unitnei_Over_Temp.open();
          },
          Bms_Unitnei_Over_Temp_confirm: function (e) {
            if ("" != e) {
              e = Number(e);
              var t = this.cm.Bms_Unitnei_Over_Temp_confirm;
              ((t[12] = e >> 8), (t[13] = 255 & e));
              var n = E(t, t.length - 4);
              ((t[t.length - 2] = n >> 8),
                (t[t.length - 1] = 255 & n),
                this.sendInstruction(t),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_Set_Unitnei_Over_Temp.close());
            }
          },
          Bms_Unitnei_Over_Temp_Text: function (t) {
            var n = t.detail.value;
            "" != n &&
              (this.setData({ SetUnitnei_Over_Temp: parseInt(n) }),
              e("log", n, " at pages/bmsIndex/bmsIndex.vue:2805"));
          },
          Bms_Unitnei_Re_Temp: function () {
            this.$refs.Bms_Unitnei_Re_Temp.open();
          },
          Bms_Unitnei_Re_Temp_cancel: function () {
            this.setData({ Unitnei_Re_Temp_hide: !0 });
          },
          Bms_Unitnei_Re_Temp_confirm: function (e) {
            if ("" != e) {
              e = Number(e);
              var t = this.cm.Bms_Unitnei_Re_Temp_confirm;
              ((t[12] = e >> 8), (t[13] = 255 & e));
              var n = E(t, t.length - 4);
              ((t[t.length - 2] = n >> 8),
                (t[t.length - 1] = 255 & n),
                this.sendInstruction(t),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_Unitnei_Re_Temp.close());
            }
          },
          Bms_Unitnei_Re_Temp_Text: function (t) {
            var n = t.detail.value;
            "" != n &&
              (this.setData({ SetUnitnei_Re_Temp: parseInt(n) }),
              e("log", n, " at pages/bmsIndex/bmsIndex.vue:2837"));
          },
          Bms_Set_Unit_Yacha_Temp: function () {
            this.$refs.Bms_Set_Unit_Yacha_Temp.open();
          },
          Bms_Unit_Yacha_Temp_cancel: function () {
            this.setData({ Unit_Yacha_Temp_hide: !0 });
          },
          Bms_Unit_Yacha_Temp_confirm: function (e) {
            if ("" != e) {
              e = Number(e);
              var t = this.cm.Bms_Unit_Yacha_Temp_confirm;
              ((t[12] = e >> 8), (t[13] = 255 & e));
              var n = E(t, t.length - 4);
              ((t[t.length - 2] = n >> 8),
                (t[t.length - 1] = 255 & n),
                this.sendInstruction(t),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_Set_Unit_Yacha_Temp.close());
            }
          },
          Bms_Unit_Yacha_Temp_Text: function (t) {
            var n = t.detail.value;
            "" != n &&
              (this.setData({ SetUnit_Yacha_Temp: parseInt(n) }),
              e("log", n, " at pages/bmsIndex/bmsIndex.vue:2869"));
          },
          Bms_Set_UnitCHG_Over_Temp: function () {
            this.$refs.Bms_Set_UnitCHG_Over_Temp.open();
          },
          Bms_UnitCHG_Over_Temp_cancel: function () {
            this.setData({ UnitCHG_Over_Temp_hide: !0 });
          },
          Bms_UnitCHG_Over_Temp_confirm: function (e) {
            if ("" != e) {
              e = Number(e);
              var t = this.cm.Bms_UnitCHG_Over_Temp_confirm;
              ((t[12] = e >> 8), (t[13] = 255 & e));
              var n = E(t, t.length - 4);
              ((t[t.length - 2] = n >> 8),
                (t[t.length - 1] = 255 & n),
                this.sendInstruction(t),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_Set_UnitCHG_Over_Temp.close());
            }
          },
          Bms_UnitCHG_Over_Temp_Text: function (t) {
            var n = t.detail.value;
            "" != n &&
              (this.setData({ SetUnitCHG_Over_Temp: parseInt(n) }),
              e("log", n, " at pages/bmsIndex/bmsIndex.vue:2901"));
          },
          Bms_UnitDSG_Over_Temp: function () {
            this.$refs.Bms_UnitDSG_Over_Temp.open();
          },
          Bms_UnitDSG_Over_Temp_cancel: function () {
            this.setData({ UnitDSG_Over_Temp_hide: !0 });
          },
          Bms_UnitDSG_Over_Temp_confirm: function (e) {
            if ("" != e) {
              e = Number(e);
              var t = this.cm.Bms_UnitDSG_Over_Temp_confirm;
              ((t[12] = e >> 8), (t[13] = 255 & e));
              var n = E(t, t.length - 4);
              ((t[t.length - 2] = n >> 8),
                (t[t.length - 1] = 255 & n),
                this.sendInstruction(t),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_UnitDSG_Over_Temp.close());
            }
          },
          Bms_UnitDSG_Over_Temp_Text: function (t) {
            var n = t.detail.value;
            "" != n &&
              (this.setData({ SetUnitDSG_Over_Temp: parseInt(n) }),
              e("log", n, " at pages/bmsIndex/bmsIndex.vue:2933"));
          },
          Bms_Set_UnitCHG_Under_Temp: function () {
            this.$refs.Bms_Set_UnitCHG_Under_Temp.open();
          },
          Bms_UnitCHG_Under_Temp_cancel: function () {
            this.setData({ UnitCHG_Under_Temp_hide: !0 });
          },
          Bms_UnitCHG_Under_Temp_confirm: function (e) {
            if ("" != e) {
              e = Number(e);
              var t = this.cm.Bms_UnitCHG_Under_Temp_confirm;
              ((t[12] = e >> 8), (t[13] = 255 & e));
              var n = E(t, t.length - 4);
              ((t[t.length - 2] = n >> 8),
                (t[t.length - 1] = 255 & n),
                this.sendInstruction(t),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_Set_UnitCHG_Under_Temp.close());
            }
          },
          Bms_UnitCHG_Under_Temp_Text: function (t) {
            var n = t.detail.value;
            "" != n &&
              (this.setData({ SetUnitCHG_Under_Temp: parseInt(n) }),
              e("log", n, " at pages/bmsIndex/bmsIndex.vue:2965"));
          },
          Bms_UnitCHG_ReUnder_Temp: function () {
            this.$refs.Bms_UnitCHG_ReUnder_Temp.open();
          },
          Bms_UnitCHG_ReUnder_Temp_cancel: function () {
            this.setData({ UnitCHG_ReUnder_Temp_hide: !0 });
          },
          Bms_UnitCHG_ReUnder_Temp_confirm: function (e) {
            if ("" != e) {
              e = Number(e);
              var t = this.cm.Bms_UnitCHG_ReUnder_Temp_confirm;
              ((t[12] = e >> 8), (t[13] = 255 & e));
              var n = E(t, t.length - 4);
              ((t[t.length - 2] = n >> 8),
                (t[t.length - 1] = 255 & n),
                this.sendInstruction(t),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_UnitCHG_ReUnder_Temp.close());
            }
          },
          Bms_UnitCHG_ReUnder_Temp_Text: function (t) {
            var n = t.detail.value;
            "" != n &&
              (this.setData({ SetUnitCHG_ReUnder_Temp: parseInt(n) }),
              e("log", n, " at pages/bmsIndex/bmsIndex.vue:2997"));
          },
          Bms_Set_UnitDSG_Under_Temp: function () {
            this.$refs.Bms_Set_UnitDSG_Under_Temp.open();
          },
          Bms_UnitDSG_Under_Temp_cancel: function () {
            this.setData({ UnitDSG_Under_Temp_hide: !0 });
          },
          Bms_UnitDSG_Under_Temp_confirm: function (e) {
            if ("" != e) {
              e = Number(e);
              var t = this.cm.Bms_UnitDSG_Under_Temp_confirm;
              ((t[12] = e >> 8), (t[13] = 255 & e));
              var n = E(t, t.length - 4);
              ((t[t.length - 2] = n >> 8),
                (t[t.length - 1] = 255 & n),
                this.sendInstruction(t),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_Set_UnitDSG_Under_Temp.close());
            }
          },
          Bms_UnitDSG_Under_Temp_Text: function (t) {
            var n = t.detail.value;
            "" != n &&
              (this.setData({ SetUnitDSG_Under_Temp: parseInt(n) }),
              e("log", n, " at pages/bmsIndex/bmsIndex.vue:3029"));
          },
          Bms_UnitDSG_ReUnder_Temp: function () {
            this.$refs.Bms_UnitDSG_ReUnder_Temp.open();
          },
          Bms_UnitDSG_ReUnder_Temp_cancel: function () {
            this.setData({ UnitDSG_ReUnder_Temp_hide: !0 });
          },
          Bms_UnitDSG_ReUnder_Temp_confirm: function (e) {
            if ("" != e) {
              e = Number(e);
              var t = this.cm.Bms_UnitDSG_ReUnder_Temp_confirm;
              ((t[12] = e >> 8), (t[13] = 255 & e));
              var n = E(t, t.length - 4);
              ((t[t.length - 2] = n >> 8),
                (t[t.length - 1] = 255 & n),
                this.sendInstruction(t),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_UnitDSG_ReUnder_Temp.close());
            }
          },
          Bms_UnitDSG_ReUnder_Temp_Text: function (t) {
            var n = t.detail.value;
            "" != n &&
              (this.setData({ SetUnitDSG_ReUnder_Temp: parseInt(n) }),
              e("log", n, " at pages/bmsIndex/bmsIndex.vue:3061"));
          },
          Bms_Set_DesignCapacity: function () {
            this.$refs.Bms_Set_DesignCapacity.open();
          },
          Bms_DesignCapacity_confirm: function (t) {
            if ("" != t) {
              t = 100 * parseInt(t);
              var n = this.cm.Bms_DesignCapacity_confirm,
                r = Number(65535 & t);
              ((n[9] = r >> 8),
                (n[10] = 255 & r),
                e("log", n[9], " at pages/bmsIndex/bmsIndex.vue:3076"),
                e("log", n[10], " at pages/bmsIndex/bmsIndex.vue:3077"));
              var a = $(n, n.length);
              (e("log", a, " at pages/bmsIndex/bmsIndex.vue:3079"),
                this.sendInstruction(a),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_Set_DesignCapacity.close());
            }
          },
          Bms_DesignCapacity_Text: function (t) {
            var n = t.detail.value;
            "" != n &&
              (this.setData({ Bms_Set_DesignCapacity: parseInt(n) }),
              e(
                "log",
                this.Bms_Set_DesignCapacity,
                " at pages/bmsIndex/bmsIndex.vue:3092",
              ));
          },
          Bms_Set_CurrentCapacity: function () {
            this.$refs.Bms_Set_CurrentCapacity.open();
          },
          Bms_CurrentCapacity_confirm: function (t) {
            if ("" != t) {
              t = 100 * parseInt(t);
              var n = this.cm.Bms_CurrentCapacity_confirm,
                r = Number(65535 & t);
              ((n[9] = r >> 8),
                (n[10] = 255 & r),
                e("log", n[9], " at pages/bmsIndex/bmsIndex.vue:3109"),
                e("log", n[10], " at pages/bmsIndex/bmsIndex.vue:3110"));
              var a = $(n, n.length);
              (e("log", a, " at pages/bmsIndex/bmsIndex.vue:3112"),
                this.sendInstruction(a),
                uni.showToast({
                  title: this.$t("commandSent"),
                  icon: "success",
                  duration: 1500,
                }),
                this.$refs.Bms_Set_CurrentCapacity.close());
            }
          },
          Bms_CurrentCapacity_Text: function (e) {
            var t = e.detail.value;
            "" != t && this.setData({ SetCurrentCapacity: parseInt(t) });
          },
          changePassword: function () {
            uni.navigateTo({ url: "/pages/change-password/change-password" });
          },
          messageToggle: function (e, t) {
            ((this.msgType = e),
              (this.messageText = t),
              this.$refs.message.open());
          },
          getUserInfo: function () {
            var t = this;
            this.getInfo()
              .then(function (n) {
                e(
                  "log",
                  "\u83b7\u53d6\u4fe1\u606f\u6210\u529f",
                  " at pages/bmsIndex/bmsIndex.vue:3141",
                );
                var r = n.newToken,
                  a = n.deadLine;
                (r &&
                  (e(
                    "log",
                    "\u8fd4\u56de\u65b0token,\u66f4\u65b0token",
                    " at pages/bmsIndex/bmsIndex.vue:3144",
                  ),
                  (0, l.setToken)(r)),
                  a &&
                    (e(
                      "log",
                      "\u8fd4\u56de\u65b0deadLine,\u66f4\u65b0deadLine",
                      " at pages/bmsIndex/bmsIndex.vue:3148",
                    ),
                    (t.deadLine = a),
                    uni.setStorageSync("deadLine", t.deadLine)));
              })
              .catch(
                (function () {
                  var n = (0, i.default)(
                    a.default.mark(function n(r) {
                      return a.default.wrap(function (n) {
                        while (1)
                          switch ((n.prev = n.next)) {
                            case 0:
                              (0, l.getToken)()
                                ? (e(
                                    "log",
                                    "token\u5b58\u5728",
                                    " at pages/bmsIndex/bmsIndex.vue:3154",
                                  ),
                                  new Date().getTime() - t.deadLine > 0
                                    ? (e(
                                        "log",
                                        "token\u8fc7\u671f,\u81ea\u52a8\u9000\u51fa",
                                        " at pages/bmsIndex/bmsIndex.vue:3156",
                                      ),
                                      t.logOut())
                                    : (e(
                                        "log",
                                        "token\u672a\u8fc7\u671f,\u5224\u65ad\u662f\u5426\u6709\u63a5\u53e3\u8fd4\u56de",
                                        " at pages/bmsIndex/bmsIndex.vue:3159",
                                      ),
                                      (0, u.getCodeImg)()
                                        .then(function (n) {
                                          var r;
                                          null !== n &&
                                          void 0 !== n &&
                                          null !== (r = n.data) &&
                                          void 0 !== r &&
                                          r.img
                                            ? (e(
                                                "log",
                                                "\u9a8c\u8bc1\u7801\u63a5\u53e3-then\u6709\u56fe\u7247\u8fd4\u56de,\u518d\u6b21\u83b7\u53d6\u4fe1\u606f",
                                                " at pages/bmsIndex/bmsIndex.vue:3163",
                                              ),
                                              t
                                                .getInfo()
                                                .then(function (n) {
                                                  e(
                                                    "log",
                                                    "\u7b2c2\u6b21\u83b7\u53d6\u4fe1\u606f-\u6210\u529f",
                                                    " at pages/bmsIndex/bmsIndex.vue:3165",
                                                  );
                                                  var r = n.newToken,
                                                    a = n.deadLine;
                                                  (r &&
                                                    (e(
                                                      "log",
                                                      "\u7b2c2\u6b21\u83b7\u53d6\u4fe1\u606f-\u8fd4\u56de\u65b0token,\u66f4\u65b0token",
                                                      " at pages/bmsIndex/bmsIndex.vue:3168",
                                                    ),
                                                    (0, l.setToken)(r)),
                                                    a &&
                                                      (e(
                                                        "log",
                                                        "\u7b2c2\u6b21\u83b7\u53d6\u4fe1\u606f-\u8fd4\u56de\u65b0deadLine,\u66f4\u65b0deadLine",
                                                        " at pages/bmsIndex/bmsIndex.vue:3172",
                                                      ),
                                                      (t.deadLine = a),
                                                      uni.setStorageSync(
                                                        "deadLine",
                                                        t.deadLine,
                                                      )));
                                                })
                                                .catch(
                                                  (function () {
                                                    var n = (0, i.default)(
                                                      a.default.mark(
                                                        function n(r) {
                                                          return a.default.wrap(
                                                            function (n) {
                                                              while (1)
                                                                switch (
                                                                  (n.prev =
                                                                    n.next)
                                                                ) {
                                                                  case 0:
                                                                    (e(
                                                                      "log",
                                                                      "\u7b2c2\u6b21\u83b7\u53d6\u4fe1\u606f-\u5931\u8d25,\u518d\u6b21\u5224\u65ad\u662f\u5426\u6709\u63a5\u53e3\u8fd4\u56de",
                                                                      " at pages/bmsIndex/bmsIndex.vue:3177",
                                                                    ),
                                                                      (0,
                                                                      u.getCodeImg)()
                                                                        .then(
                                                                          function (
                                                                            n,
                                                                          ) {
                                                                            var r;
                                                                            null !==
                                                                              n &&
                                                                            void 0 !==
                                                                              n &&
                                                                            null !==
                                                                              (r =
                                                                                n.data) &&
                                                                            void 0 !==
                                                                              r &&
                                                                            r.img
                                                                              ? (e(
                                                                                  "log",
                                                                                  "\u7b2c2\u6b21\u9a8c\u8bc1\u7801\u63a5\u53e3-then\u6709\u56fe\u7247\u8fd4\u56de\uff0c\u5224\u5b9a\u7528\u6237token\u5931\u6548\u4e86\uff0c\u81ea\u52a8\u9000\u51fa",
                                                                                  " at pages/bmsIndex/bmsIndex.vue:3180",
                                                                                ),
                                                                                t.logOut())
                                                                              : e(
                                                                                  "log",
                                                                                  "\u7b2c2\u6b21\u9a8c\u8bc1\u7801\u63a5\u53e3-then\u6ca1\u6709\u56fe\u7247\u8fd4\u56de,\u53ef\u80fd\u670d\u52a1\u5668\u6302\u4e86,\u4e0d\u66f4\u65b0deadline,\u4e0d\u9000\u51fa",
                                                                                  " at pages/bmsIndex/bmsIndex.vue:3183",
                                                                                );
                                                                          },
                                                                        )
                                                                        .catch(
                                                                          function (
                                                                            t,
                                                                          ) {
                                                                            e(
                                                                              "log",
                                                                              "\u7b2c2\u6b21\u9a8c\u8bc1\u7801\u63a5\u53e3-catch\u6ca1\u6709\u8fd4\u56de,\u53ef\u80fd\u670d\u52a1\u5668\u6302\u4e86,\u4e0d\u66f4\u65b0deadline,\u4e0d\u9000\u51fa",
                                                                              " at pages/bmsIndex/bmsIndex.vue:3186",
                                                                            );
                                                                          },
                                                                        ));
                                                                  case 2:
                                                                  case "end":
                                                                    return n.stop();
                                                                }
                                                            },
                                                            n,
                                                          );
                                                        },
                                                      ),
                                                    );
                                                    return function (e) {
                                                      return n.apply(
                                                        this,
                                                        arguments,
                                                      );
                                                    };
                                                  })(),
                                                ))
                                            : e(
                                                "log",
                                                "\u9a8c\u8bc1\u7801\u63a5\u53e3-then\u6ca1\u6709\u56fe\u7247\u8fd4\u56de,\u53ef\u80fd\u670d\u52a1\u5668\u6302\u4e86,\u4e0d\u66f4\u65b0deadline,\u4e0d\u9000\u51fa",
                                                " at pages/bmsIndex/bmsIndex.vue:3190",
                                              );
                                        })
                                        .catch(function (t) {
                                          e(
                                            "log",
                                            "\u9a8c\u8bc1\u7801\u63a5\u53e3-catch\u6ca1\u6709\u8fd4\u56de,\u53ef\u80fd\u670d\u52a1\u5668\u6302\u4e86,\u4e0d\u66f4\u65b0deadline,\u4e0d\u9000\u51fa",
                                            " at pages/bmsIndex/bmsIndex.vue:3193",
                                          );
                                        })))
                                : (e(
                                    "log",
                                    "token\u4e0d\u5b58\u5728,\u81ea\u52a8\u9000\u51fa",
                                    " at pages/bmsIndex/bmsIndex.vue:3197",
                                  ),
                                  t.logOut());
                            case 1:
                            case "end":
                              return n.stop();
                          }
                      }, n);
                    }),
                  );
                  return function (e) {
                    return n.apply(this, arguments);
                  };
                })(),
              );
          },
          getChcpInfo: function () {
            var t = this;
            uni.request({
              url: "https://nas.navbar.top:507/chcp.json?timestamp=".concat(
                new Date().getTime(),
              ),
              data: {},
              success: function (n) {
                var r;
                ((t.chcpInfo =
                  null !== (r = null === n || void 0 === n ? void 0 : n.data) &&
                  void 0 !== r
                    ? r
                    : {}),
                  e(
                    "log",
                    "chcpInfo",
                    t.chcpInfo,
                    " at pages/bmsIndex/bmsIndex.vue:3208",
                  ));
              },
            });
          },
          cellAmountChange: function (e) {
            var t,
              n = e.detail.value,
              r = void 0;
            if (0 === (null === n || void 0 === n ? void 0 : n[0]))
              ((r = null === (t = this.cm) || void 0 === t ? void 0 : t["20s"]),
                (r[10] = 20 - (null === n || void 0 === n ? void 0 : n[1])),
                (r[12] = 177 - r[10]));
            else if (1 === (null === n || void 0 === n ? void 0 : n[0])) {
              var a, i;
              r =
                null === (a = this.cm) ||
                void 0 === a ||
                null === (i = a["16s"]) ||
                void 0 === i
                  ? void 0
                  : i[null === n || void 0 === n ? void 0 : n[1]];
            }
            r &&
              (this.sendInstruction(r),
              uni.showToast({
                title: this.$t("commandSent"),
                icon: "success",
                duration: 1500,
              }));
          },
          cellAmountColumnChange: function (e) {
            var t = e.detail,
              n = t.column,
              r = t.value;
            (0 === n &&
              0 === r &&
              ((this.cellAmountArray = [
                [
                  "\u5c0620\u4e32\u7535\u6c60\u8bbe\u7f6e\u4e3a",
                  "\u5c0616\u4e32\u7535\u6c60\u8bbe\u7f6e\u4e3a",
                ],
                [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4],
              ]),
              (this.cellAmountIndex = [0, 0])),
              0 === n &&
                1 === r &&
                ((this.cellAmountArray = [
                  [
                    "\u5c0620\u4e32\u7535\u6c60\u8bbe\u7f6e\u4e3a",
                    "\u5c0616\u4e32\u7535\u6c60\u8bbe\u7f6e\u4e3a",
                  ],
                  [16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4],
                ]),
                (this.cellAmountIndex = [1, 0])));
          },
          onload: function (t) {
            e("log", "onload", " at pages/bmsIndex/bmsIndex.vue:3245");
          },
          onclose: function (t) {
            e(
              "log",
              "onclose: " + t.detail,
              " at pages/bmsIndex/bmsIndex.vue:3248",
            );
          },
          onerror: function (t) {
            e(
              "log",
              "onerror: " + t.detail.errCode + " message:: " + t.detail.errMsg,
              " at pages/bmsIndex/bmsIndex.vue:3251",
            );
          },
          visitorClick: function () {
            this.isVisitor &&
              this.messageToggle("warn", this.$t("error.onlyForPaidUsers"));
          },
        },
      ),
      onLoad: function () {
        var e = this;
        return (0, i.default)(
          a.default.mark(function t() {
            return a.default.wrap(function (t) {
              while (1)
                switch ((t.prev = t.next)) {
                  case 0:
                    (e.resetBatteryInfo(), e.getChcpInfo());
                  case 2:
                  case "end":
                    return t.stop();
                }
            }, t);
          }),
        )();
      },
      onReady: function () {
        uni.setNavigationBarTitle({ title: this.computedBmsName });
      },
      onShow: function () {
        var t = this;
        (e("log", "onShow", " at pages/bmsIndex/bmsIndex.vue:3313"),
          this.getUserInfo(),
          (this.isAutoConnectEnable = !!this.autoConnetDeviceName),
          this.isConnected || this.bluetooth(),
          this.deviceId &&
            uni.getConnectedBluetoothDevices({
              services: [],
              success: function (n) {
                (e(
                  "log",
                  "\u83b7\u53d6\u5df2\u8fde\u63a5\u8bbe\u5907getConnectedBluetoothDevices-success",
                  n,
                  " at pages/bmsIndex/bmsIndex.vue:3328",
                ),
                  n.devices.find(function (e) {
                    return e.deviceId === t.deviceId;
                  })
                    ? ((t.isConnected = !0),
                      e(
                        "log",
                        "\u5df2\u8fde\u63a5\u8bbe\u5907\u4e2d\u53d1\u73b0\u76ee\u6807\u8bbe\u5907\uff0c\u5df2\u8fde\u63a5",
                        " at pages/bmsIndex/bmsIndex.vue:3331",
                      ))
                    : ((t.isConnected = !1),
                      e(
                        "log",
                        "\u5df2\u8fde\u63a5\u8bbe\u5907\u4e2d\u65e0\u76ee\u6807\u8bbe\u5907\uff0c\u5df2\u65ad\u5f00",
                        " at pages/bmsIndex/bmsIndex.vue:3334",
                      )));
              },
              fail: function (t) {
                (e(
                  "log",
                  "\u83b7\u53d6\u5df2\u8fde\u63a5\u8bbe\u5907getConnectedBluetoothDevices-fail",
                  t,
                  " at pages/bmsIndex/bmsIndex.vue:3338",
                ),
                  (this.isConnected = !1));
              },
            }),
          uni.setKeepScreenOn({ keepScreenOn: !0 }));
      },
      onHide: function () {
        (e("log", "onHide", " at pages/bmsIndex/bmsIndex.vue:3349"),
          (this.isAutoConnectEnable = !!this.autoConnetDeviceName),
          this.allowConnectOnHide ||
            ((this.isAutoConnectEnable = !1), this.disconnectBluetooth()));
      },
      onUnload: function () {
        (e("log", "onUnload", " at pages/bmsIndex/bmsIndex.vue:3358"),
          this.disconnectBluetooth());
      },
      onPullDownRefresh: function () {
        (1 == Y && (3, this.updateBluetooth()), uni.stopPullDownRefresh());
      },
      onReachBottom: function () {},
      onShareAppMessage: function () {},
    };
    t.default = B;
  }).call(this, n("f3b9")["default"]);
};
