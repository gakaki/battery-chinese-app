// Decompiled webpack module 0aff from app-service.js
module.exports = function (e, t, n) {
  "use strict";
  (function (e) {
    var r = n("47a9");
    (Object.defineProperty(t, "__esModule", { value: !0 }),
      (t.default = void 0));
    var a = r(n("5bc5")),
      i = {
        data: function () {
          return {
            title: "Hello World",
            mapKey: "5a889a8ac200840de55aa8443b0084b9",
            amapPlugin: null,
            longitude: void 0,
            latitude: void 0,
          };
        },
        onLoad: function () {
          var t = this;
          ((this.amapPlugin = new a.default.AMapWX({ key: this.mapKey })),
            this.amapPlugin.getRegeo({
              type: "gcj02",
              success: function (e) {
                var n = e[0].latitude,
                  r = e[0].longitude;
                ((t.longitude = r), (t.latitude = n));
              },
              fail: function (t) {
                e("log", JSON.stringify(t), " at demos/map-wx/map-wx.vue:40");
              },
            }));
        },
        methods: {},
      };
    t.default = i;
  }).call(this, n("f3b9")["default"]);
};
