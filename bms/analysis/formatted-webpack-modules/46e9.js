// Decompiled webpack module 46e9 from app-service.js
module.exports = function (e, t, n) {
  "use strict";
  (function (e) {
    var r = n("47a9");
    (Object.defineProperty(t, "__esModule", { value: !0 }),
      (t.default = void 0));
    var a = r(n("127e")),
      i = r(n("ee10")),
      s = {
        onLaunch: (function () {
          var t = (0, i.default)(
            a.default.mark(function t() {
              return a.default.wrap(function (t) {
                while (1)
                  switch ((t.prev = t.next)) {
                    case 0:
                      (e("log", "App Launch", " at App.vue:6"),
                        plus.runtime.getProperty(
                          plus.runtime.appid,
                          function (t) {
                            uni.request({
                              url: "https://nas.navbar.top:507/chcp.json?timestamp=".concat(
                                new Date().getTime(),
                              ),
                              data: {},
                              success: function (n) {
                                e("log", "result", n.data, " at App.vue:16");
                                var r = n.data;
                                r.version !== t.version &&
                                  r.wgtUrl &&
                                  uni.downloadFile({
                                    url: r.wgtUrl,
                                    success: function (t) {
                                      200 === t.statusCode &&
                                        plus.runtime.install(
                                          t.tempFilePath,
                                          { force: !1 },
                                          function () {
                                            (e(
                                              "log",
                                              "install success...",
                                              " at App.vue:31",
                                            ),
                                              plus.runtime.restart());
                                          },
                                          function (t) {
                                            e(
                                              "error",
                                              "install fail...",
                                              " at App.vue:44",
                                            );
                                          },
                                        );
                                    },
                                  });
                              },
                            });
                          },
                        ));
                    case 2:
                    case "end":
                      return t.stop();
                  }
              }, t);
            }),
          );
          return function () {
            return t.apply(this, arguments);
          };
        })(),
        onShow: function () {
          e("log", "App Show", " at App.vue:56");
        },
        onHide: function () {
          e("log", "App Hide", " at App.vue:59");
        },
        onExit: function () {
          uni.getStorageSync("uni_id_token") &&
            uni.getStorageSync("currentDeviceName") &&
            uni.getLocation({
              type: "wgs84",
              success: function (t) {
                (e(
                  "log",
                  "\u6700\u540e\u4e00\u6b21\u4f7f\u7528\u65f6\u7684\u4fe1\u606f",
                  t,
                  " at App.vue:66",
                ),
                  wxpush({
                    appToken: "AT_yhNe6Je9ocGoTSwUr8ppmUQrlN98DgNb",
                    content: "\u8bbe\u5907\u540d\u79f0\uff1a"
                      .concat(
                        uni.getStorageSync("currentDeviceName"),
                        "\uff0c\n\t\t\t\t\t\t\t\t\t\u5269\u4f59\u7535\u91cf\uff1a",
                      )
                      .concat(
                        uni.getStorageSync("remainPercent"),
                        "%\uff0c\n\t\t\t\t\t\t\t\t\t\u66f4\u65b0\u65f6\u95f4\uff1a",
                      )
                      .concat(
                        uni.getStorageSync("updateTime"),
                        "\uff0c\n\t\t\t\t\t\t\t\t\t\u4f4d\u7f6e\uff1a",
                      )
                      .concat(JSON.stringify(t)),
                    summary: "".concat(
                      uni.getStorageSync("currentDeviceName"),
                      "\u6700\u540e\u4e00\u6b21\u4f7f\u7528\u65f6\u7684\u4fe1\u606f",
                    ),
                    contentType: 1,
                    topicIds: [11123],
                    uids: [],
                    url: "https://wxpusher.zjiecode.com",
                    verifyPay: !1,
                  }));
              },
              fail: function (t) {
                e(
                  "log",
                  "\u7528\u6237\u62d2\u7edd\u83b7\u53d6\u4f4d\u7f6e\u4fe1\u606f",
                  " at App.vue:82",
                );
              },
            });
        },
      };
    t.default = s;
  }).call(this, n("f3b9")["default"]);
};
