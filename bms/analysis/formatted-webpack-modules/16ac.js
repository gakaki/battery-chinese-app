// Decompiled webpack module 16ac from app-service.js
module.exports = function (e, t, n) {
  "use strict";
  var r = n("47a9");
  (Object.defineProperty(t, "__esModule", { value: !0 }),
    (t.wxpush = function (e) {
      return (0, a.default)({
        url: "https://wxpusher.zjiecode.com/api/send/message",
        method: "post",
        data: e,
      });
    }));
  var a = r(n("14a6"));
};
