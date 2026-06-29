// Decompiled webpack module 2e27 from app-service.js
module.exports = function (e, t, n) {
  "use strict";
  (function (e) {
    (Object.defineProperty(t, "__esModule", { value: !0 }),
      (t.default = void 0));
    var n = {
      data: function () {
        return {
          pages: [
            {
              path: "pages/bmsIndex/bmsIndex",
              style: {
                navigationBarTitleText: "bms",
                enablePullDownRefresh: !1,
              },
            },
            {
              path: "pages/login/login",
              style: {
                navigationBarTitleText: "\u767b\u5f55",
                enablePullDownRefresh: !1,
                "app-plus": { titleNView: !1 },
              },
            },
          ],
          demoPages: [
            {
              path: "demos/map-wx/map-wx",
              style: { navigationBarTitleText: "\u5730\u56fe-\u5fae\u4fe1" },
            },
          ],
        };
      },
      onLoad: function () {},
      methods: {
        change: function (t) {
          e("log", "change", t, " at pages/index/index.vue:115");
        },
      },
    };
    t.default = n;
  }).call(this, n("f3b9")["default"]);
};
