// Decompiled webpack module b511 from app-service.js
module.exports = function (e, t, n) {
  "use strict";
  (function (e) {
    var r = n("47a9");
    (Object.defineProperty(t, "__esModule", { value: !0 }),
      (t.default = void 0));
    var a = n("d280"),
      i = n("bddf"),
      s =
        (r(n("43b8")),
        r(n("9472")),
        {
          token: (0, i.getToken)(),
          name: "",
          uid: "",
          avatar: "",
          roles: [],
          permissions: [],
          accountList: [],
        }),
      o = {
        login: function (t, n) {
          var r = t.commit;
          t.state;
          return (
            e("log", "userInfo", n, " at store/modules/user.js:55"),
            new Promise(function (e, t) {
              (0, a.login)(n)
                .then(function (n) {
                  (n.code, n.data);
                  var a,
                    s = n.msg;
                  null !== n &&
                  void 0 !== n &&
                  null !== (a = n.data) &&
                  void 0 !== a &&
                  a.token
                    ? ((0, i.setToken)(n.data.token),
                      r("set_token", n.data.token),
                      e(n))
                    : t(s);
                })
                .catch(function (e) {
                  t(e);
                });
            })
          );
        },
        getInfo: function (e) {
          var t = e.commit;
          e.state;
          return new Promise(function (e, n) {
            (0, a.getInfo)()
              .then(function (n) {
                var r = n.user;
                (n.roles && n.roles.length > 0
                  ? (t("set_roles", n.roles),
                    t("set_permissions", n.permissions))
                  : t("set_roles", ["ROLE_DEFAULT"]),
                  t("set_name", r.userName),
                  t("set_uid", r.userId),
                  t("set_avatar", ""),
                  uni.setStorageSync("userName", r.userName),
                  uni.setStorageSync("userId", r.userId),
                  e(n));
              })
              .catch(function (e) {
                n(e);
              });
          });
        },
        logOut: function (e) {
          var t = e.commit,
            n = e.state;
          return new Promise(function (e, r) {
            (0, a.logout)(n.token)
              .then(function () {
                e();
              })
              .catch(function (e) {
                r(e);
              })
              .finally(function () {
                (t("set_token", ""),
                  t("set_roles", []),
                  t("set_permissions", []),
                  (0, i.removeToken)(),
                  uni.redirectTo({ url: "/pages/login/login" }));
              });
          });
        },
      },
      u = {
        namespaced: !0,
        state: s,
        getters: {},
        mutations: {
          set_token: function (e, t) {
            e.token = t;
          },
          set_name: function (e, t) {
            e.name = t;
          },
          set_uid: function (e, t) {
            e.uid = t;
          },
          set_avatar: function (e, t) {
            e.avatar = t;
          },
          set_roles: function (e, t) {
            e.roles = t;
          },
          set_permissions: function (e, t) {
            e.permissions = t;
          },
          set_accountList: function (e, t) {
            e.accountList = t;
          },
        },
        actions: o,
      };
    t.default = u;
  }).call(this, n("f3b9")["default"]);
};
