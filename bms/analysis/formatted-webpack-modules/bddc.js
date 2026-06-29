// Decompiled webpack module bddc from app-service.js
module.exports = function (e, t, n) {
  "use strict";
  (function (e) {
    var r = n("47a9");
    (Object.defineProperty(t, "__esModule", { value: !0 }),
      (t.default = void 0));
    var a = r(n("127e")),
      i = r(n("ee10")),
      s = r(n("7ca3")),
      o = n("8f59"),
      u = n("d280"),
      c = r(n("0d66"));
    function l(e, t) {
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
    function d(e) {
      for (var t = 1; t < arguments.length; t++) {
        var n = null != arguments[t] ? arguments[t] : {};
        t % 2
          ? l(Object(n), !0).forEach(function (t) {
              (0, s.default)(e, t, n[t]);
            })
          : Object.getOwnPropertyDescriptors
            ? Object.defineProperties(e, Object.getOwnPropertyDescriptors(n))
            : l(Object(n)).forEach(function (t) {
                Object.defineProperty(
                  e,
                  t,
                  Object.getOwnPropertyDescriptor(n, t),
                );
              });
      }
      return e;
    }
    var f = {
      name: "changePassword",
      components: {},
      props: {},
      data: function () {
        var t = this;
        return {
          msgType: "success",
          messageText: "\u8fd9\u662f\u4e00\u6761\u6210\u529f\u63d0\u793a",
          formData: {
            oldPassword: "",
            newPassword: "",
            confirmNewPassword: "",
          },
          rules: {
            oldPassword: {
              rules: [
                {
                  required: !0,
                  errorMessage: "\u8bf7\u8f93\u5165\u539f\u5bc6\u7801",
                },
              ],
            },
            newPassword: {
              rules: [
                {
                  required: !0,
                  errorMessage: this.$t("form.inputNewPassword"),
                },
              ],
            },
            confirmNewPassword: {
              rules: [
                {
                  required: !0,
                  errorMessage: this.$t("form.inputPasswordAgain"),
                },
                {
                  validateFunction: function (n, r, a, i) {
                    var s = a.newPassword;
                    return (
                      e(
                        "log",
                        r,
                        a,
                        " at pages/change-password/change-password.vue:80",
                      ),
                      r !== s && i(t.$t("form.passwordDoNotMatch")),
                      !0
                    );
                  },
                },
              ],
            },
          },
          oldPasswordShow: !1,
          newPasswordShow: !1,
          confirmNewPasswordShow: !1,
          pattern: /(?!^[0-9]+$)(?!^[A-z]+$)(?!^[^A-z0-9]+$)^.{8,16}$/,
        };
      },
      computed: d(
        d(
          {},
          (0, o.mapState)({
            uid: function (e) {
              return e.user.uid;
            },
          }),
        ),
        {},
        {
          userId: function () {
            return this.uid || uni.getStorageSync("userId") || "--";
          },
          confirmDisabled: function () {
            return (
              !this.formData.oldPassword ||
              !this.formData.newPassword ||
              !this.formData.confirmNewPassword
            );
          },
        },
      ),
      watch: {},
      methods: d(
        d(
          {},
          (0, o.mapActions)({
            Logout: "user/Logout",
            jpushUnbindUser: "user/jpushUnbindUser",
          }),
        ),
        {},
        {
          back: function () {
            uni.navigateBack({ delta: 1 });
          },
          messageToggle: function (e, t) {
            ((this.msgType = e),
              (this.messageText = t),
              this.$refs.message.open());
          },
          onButtonClick: function () {
            var t = this;
            this.$refs.form
              .validate()
              .then(
                (function () {
                  var n = (0, i.default)(
                    a.default.mark(function n(r) {
                      return a.default.wrap(function (n) {
                        while (1)
                          switch ((n.prev = n.next)) {
                            case 0:
                              (e(
                                "log",
                                "\u8868\u5355\u6570\u636e\u4fe1\u606f\uff1a",
                                r,
                                " at pages/change-password/change-password.vue:126",
                              ),
                                e(
                                  "log",
                                  t.formData,
                                  " at pages/change-password/change-password.vue:127",
                                ),
                                (0, u.updateUserPwd)(
                                  t.formData.oldPassword,
                                  t.formData.newPassword,
                                )
                                  .then(function (n) {
                                    (e(
                                      "log",
                                      "\u4fee\u6539\u6210\u529f\uff0c\u65b0\u5bc6\u7801\u662f\uff1a" +
                                        t.formData.newPassword,
                                      " at pages/change-password/change-password.vue:130",
                                    ),
                                      uni.showModal({
                                        title: t.$t(
                                          "form.passwordChangeSuccess",
                                        ),
                                        content: ""
                                          .concat(t.$t("form.newPasswordIs"))
                                          .concat(t.formData.newPassword),
                                        confirmText: t.$t("common.logout"),
                                        showCancel: !1,
                                        success: function (e) {
                                          e.confirm
                                            ? c.default
                                                .dispatch("user/logOut")
                                                .then(function () {})
                                            : e.cancel;
                                        },
                                      }));
                                  })
                                  .catch(function (n) {
                                    (e(
                                      "log",
                                      "\u4fee\u6539\u5bc6\u7801\u5931\u8d25",
                                      " at pages/change-password/change-password.vue:145",
                                    ),
                                      t.messageToggle(
                                        "error",
                                        n || t.$t("form.passwordChangeFailed"),
                                      ));
                                  }));
                            case 3:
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
              )
              .catch(function (t) {
                e(
                  "log",
                  "\u8868\u5355\u9519\u8bef\u4fe1\u606f\uff1a",
                  t,
                  " at pages/change-password/change-password.vue:149",
                );
              });
          },
          onButtonClick1: function () {
            var t = this;
            this.$refs.form
              .validate()
              .then(
                (function () {
                  var n = (0, i.default)(
                    a.default.mark(function n(r) {
                      var i, s, o, c, l, f, _, m, h, p;
                      return a.default.wrap(function (n) {
                        while (1)
                          switch ((n.prev = n.next)) {
                            case 0:
                              if (
                                (e(
                                  "log",
                                  "\u8868\u5355\u6570\u636e\u4fe1\u606f\uff1a",
                                  r,
                                  " at pages/change-password/change-password.vue:154",
                                ),
                                e(
                                  "log",
                                  t.formData,
                                  " at pages/change-password/change-password.vue:155",
                                ),
                                (i = JSON.parse(
                                  uni.getStorageSync("userInfo") || "{}",
                                )),
                                !i.id)
                              ) {
                                n.next = 25;
                                break;
                              }
                              return (
                                (n.next = 6),
                                (0, u.getUserInfoById)({ id: i.id })
                              );
                            case 6:
                              if (
                                ((s = n.sent),
                                (o = s.errno),
                                (c = s.data),
                                (l = s.errmsg),
                                (f = d(
                                  d({}, c),
                                  {},
                                  { newpassword: t.formData.newPassword },
                                )),
                                0 !== o)
                              ) {
                                n.next = 23;
                                break;
                              }
                              return (
                                e(
                                  "log",
                                  "\u83b7\u53d6\u7528\u6237\u4fe1\u606f\u6210\u529f",
                                  " at pages/change-password/change-password.vue:166",
                                ),
                                (_ = { change: !0, user: f }),
                                (n.next = 16),
                                (0, u.changePassword)(_)
                              );
                            case 16:
                              ((m = n.sent),
                                (h = m.errno),
                                m.data,
                                (p = m.errmsg),
                                0 === h
                                  ? (e(
                                      "log",
                                      "\u4fee\u6539\u5bc6\u7801\u6210\u529f",
                                      " at pages/change-password/change-password.vue:173",
                                    ),
                                    t.messageToggle(
                                      "success",
                                      t.$t("form.passwordChangeSuccess"),
                                    ),
                                    uni.navigateBack())
                                  : (e(
                                      "log",
                                      "\u4fee\u6539\u5bc6\u7801\u5931\u8d25",
                                      " at pages/change-password/change-password.vue:177",
                                    ),
                                    t.messageToggle(
                                      "error",
                                      p || t.$t("form.passwordChangeFailed"),
                                    )),
                                (n.next = 25));
                              break;
                            case 23:
                              (e(
                                "log",
                                "\u83b7\u53d6\u7528\u6237\u4fe1\u606f\u5931\u8d25",
                                " at pages/change-password/change-password.vue:181",
                              ),
                                t.messageToggle(
                                  "error",
                                  l ||
                                    t.$t("form.failedToObtainUserInformation"),
                                ));
                            case 25:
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
              )
              .catch(function (t) {
                e(
                  "log",
                  "\u8868\u5355\u9519\u8bef\u4fe1\u606f\uff1a",
                  t,
                  " at pages/change-password/change-password.vue:186",
                );
              });
          },
          onSubmit: function (t) {
            var n = this;
            (e(
              "log",
              "submit",
              t,
              " at pages/change-password/change-password.vue:190",
            ),
              this.$dialog
                .confirm({ title: "\u786e\u8ba4\u63d0\u4ea4\uff1f" })
                .then(
                  (0, i.default)(
                    a.default.mark(function t() {
                      var r, i, s, o, u, c;
                      return a.default.wrap(
                        function (t) {
                          while (1)
                            switch ((t.prev = t.next)) {
                              case 0:
                                return (
                                  (t.prev = 0),
                                  (r = new FormData()),
                                  r.append("deviceType", "SMART_APP"),
                                  r.append(
                                    "userCode",
                                    window.btoa(n.userInfo.userName || ""),
                                  ),
                                  r.append(
                                    "passwordOld",
                                    window.btoa(n.oldPassword),
                                  ),
                                  r.append(
                                    "passwordNew",
                                    window.btoa(n.newPassword),
                                  ),
                                  (t.next = 8),
                                  n.$Ajax.changePassword(r)
                                );
                              case 8:
                                ((i = t.sent),
                                  (s = i.code),
                                  (o = void 0 === s ? "" : s),
                                  (u = i.message),
                                  (c = void 0 === u ? "" : u),
                                  0 === o
                                    ? (n.$common.notify({
                                        type: "success",
                                        message:
                                          "\u5bc6\u7801\u4fee\u6539\u6210\u529f, \u8bf7\u91cd\u65b0\u767b\u5f55",
                                      }),
                                      n.jpushUnbindUser().then(function () {
                                        n.Logout().then(function () {
                                          n.$router.push({ name: "login" });
                                        });
                                      }))
                                    : n.$common.notify({
                                        type: "warning",
                                        message: c,
                                      }),
                                  (t.next = 20));
                                break;
                              case 16:
                                ((t.prev = 16),
                                  (t.t0 = t["catch"](0)),
                                  e(
                                    "error",
                                    t.t0,
                                    " at pages/change-password/change-password.vue:216",
                                  ),
                                  n.$common.notify({
                                    type: "warning",
                                    message:
                                      "\u5bc6\u7801\u4fee\u6539\u5931\u8d25",
                                  }));
                              case 20:
                              case "end":
                                return t.stop();
                            }
                        },
                        t,
                        null,
                        [[0, 16]],
                      );
                    }),
                  ),
                )
                .catch(function () {}));
          },
          showPassword: function (e) {
            this[e] = !this[e];
          },
          validatorNewPassword: function (e) {
            return e !== this.oldPassword;
          },
          validatorConfirmNewPassword: function (e) {
            return e === this.newPassword;
          },
        },
      ),
      created: function () {},
      mounted: function () {},
    };
    t.default = f;
  }).call(this, n("f3b9")["default"]);
};
