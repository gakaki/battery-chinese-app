// Decompiled webpack module d280 from app-service.js
module.exports = function (e, t, n) {
  "use strict";
  var r = n("47a9");
  (Object.defineProperty(t, "__esModule", { value: !0 }),
    (t.changePassword = function (e) {
      return (0, a.default)({
        url: "/admin/adminSave",
        data: e,
        method: "post",
      });
    }),
    (t.getAdminList = function (e) {
      return (0, a.default)({ url: "/admin", data: e, method: "get" });
    }),
    (t.getChcpInfo = function (e) {
      return (0, a.default)({
        url: "https://nas.navbar.top:507/chcp.json",
        data: e,
        method: "get",
      });
    }),
    (t.getCodeImg = function (e) {
      return (0, a.default)({ url: "/captchaImage", data: e, method: "get" });
    }),
    (t.getInfo = function () {
      return (0, a.default)({ url: "/getInfo", method: "get" });
    }),
    (t.getNoticeList = function (e) {
      return (0, a.default)({ url: "/notice", data: e, method: "get" });
    }),
    (t.getUserInfoById = function (e) {
      return (0, a.default)({
        url: "/admin/adminDetail",
        data: e,
        method: "post",
      });
    }),
    (t.login = function (e) {
      return (0, a.default)({ url: "/login", data: e, method: "post" });
    }),
    (t.logout = function () {
      return (0, a.default)({ url: "/logout", method: "post" });
    }),
    (t.register = function (e) {
      return (0, a.default)({ url: "/register", data: e, method: "post" });
    }),
    (t.resetUserPwd = function (e, t) {
      var n = { userId: e, password: t };
      return (0, a.default)({
        url: "/system/user/resetPwd",
        method: "put",
        data: n,
      });
    }),
    (t.updateUserPwd = function (e, t) {
      var n = { oldPassword: e, newPassword: t };
      return (0, a.default)({
        url: "/system/user/profile/updatePwd",
        method: "put",
        data: n,
      });
    }),
    (t.validEmail = function (e) {
      return (0, a.default)({ url: "/validEmail", data: e, method: "post" });
    }));
  var a = r(n("14a6"));
};
