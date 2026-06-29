// Decompiled webpack module 14a6 from app-service.js
module.exports = function (e, t, n) {
  "use strict";
  (function (e) {
    var r = n("47a9");
    (Object.defineProperty(t, "__esModule", { value: !0 }),
      (t.default = t.axios = t.VueAxios = void 0));
    var a = r(n("951c")),
      i = r(n("b0bc")),
      s = r(n("7d19")),
      o = r(n("9b0d")),
      u = r(n("0d66")),
      c = n("3c7e"),
      l = r(n("3cf2")),
      d = n("bddf"),
      f =
        (new a.default(),
        i.default.create({
          baseURL: "https://nas.navbar.top:8363",
          timeout: 1e4,
          adapter: s.default,
        }));
    t.axios = f;
    (f.interceptors.request.use(
      function (e) {
        var t,
          n,
          r,
          a,
          i,
          s = u.default.state.user.token,
          c =
            null !==
              (t =
                null === (n = u.default.state) ||
                void 0 === n ||
                null === (r = n.permission) ||
                void 0 === r ||
                null === (a = r.orgSystems) ||
                void 0 === a ||
                null === (i = a[0]) ||
                void 0 === i
                  ? void 0
                  : i.orgCode) && void 0 !== t
              ? t
              : "";
        return (
          s &&
            !e.headers.Authorization &&
            (e.headers["Authorization"] = "Bearer " + (0, d.getToken)()),
          c && !e.headers.orgCode && (e.headers["orgCode"] = c),
          (e.type = e.type || "json"),
          ["post", "put", "delete"].includes(e.method.toLowerCase())
            ? "json" === e.type
              ? ((e.headers["Content-Type"] = "application/json;charset=UTF-8"),
                (e.data = JSON.stringify(e.data)))
              : "form-data" === e.type
                ? ((e.headers["Content-Type"] = "multipart/form-data"),
                  (e.data = e.data))
                : ((e.headers["Content-Type"] =
                    "application/x-www-form-urlencoded"),
                  (e.data = o.default.stringify(e.data)))
            : ["get"].includes(e.method.toLowerCase()) &&
              ((e.headers["Content-Type"] =
                "application/x-www-form-urlencoded"),
              (e.data = o.default.stringify(e.data)),
              (e.url = e.url + "?" + e.data)),
          e
        );
      },
      function (e) {
        if (e.response) {
          var t = e.response.data;
          throw (e.response.status, new Error(t.message));
        }
        return Promise.reject(e);
      },
    ),
      f.interceptors.response.use(
        function (e) {
          var t,
            n,
            r =
              (null === e ||
              void 0 === e ||
              null === (t = e.data) ||
              void 0 === t
                ? void 0
                : t.code) || 200,
            a =
              l.default[r] ||
              (null === e ||
              void 0 === e ||
              null === (n = e.data) ||
              void 0 === n
                ? void 0
                : n.msg) ||
              l.default["default"];
          return 401 === r
            ? (uni.showModal({
                title: "\u7cfb\u7edf\u63d0\u793a",
                content:
                  "\u767b\u5f55\u72b6\u6001\u5df2\u8fc7\u671f\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55",
                confirmText: "\u91cd\u65b0\u767b\u5f55",
                showCancel: !1,
                success: function (e) {
                  e.confirm
                    ? u.default.dispatch("user/logOut").then(function () {})
                    : e.cancel;
                },
              }),
              Promise.reject(
                "\u65e0\u6548\u7684\u4f1a\u8bdd\uff0c\u6216\u8005\u4f1a\u8bdd\u5df2\u8fc7\u671f\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55\u3002",
              ))
            : 500 === r || 601 === r
              ? (uni.showToast({
                  title: a,
                  icon: "error",
                  duration: 2e3,
                  position: "top",
                }),
                Promise.reject(new Error(a)))
              : 200 !== r
                ? (uni.showToast({
                    title: a,
                    icon: "error",
                    duration: 2e3,
                    position: "top",
                  }),
                  Promise.reject("error"))
                : Promise.resolve(e.data);
        },
        function (t) {
          e("log", "err" + t, " at utils/request.js:183");
          var n = t.message;
          return (
            "Network Error" == n
              ? (n = "\u540e\u7aef\u63a5\u53e3\u8fde\u63a5\u5f02\u5e38")
              : n.includes("timeout")
                ? (n = "\u7cfb\u7edf\u63a5\u53e3\u8bf7\u6c42\u8d85\u65f6")
                : n.includes("Request failed with status code") &&
                  (n =
                    "\u7cfb\u7edf\u63a5\u53e3" +
                    n.substr(n.length - 3) +
                    "\u5f02\u5e38"),
            uni.showToast({
              title: n,
              icon: "error",
              duration: 2e3,
              position: "top",
            }),
            Promise.reject(t)
          );
        },
      ));
    var _ = {
      vm: {},
      install: function (e) {
        e.use(c.VueAxios, f);
      },
    };
    t.VueAxios = _;
    var m = f;
    t.default = m;
  }).call(this, n("f3b9")["default"]);
};
