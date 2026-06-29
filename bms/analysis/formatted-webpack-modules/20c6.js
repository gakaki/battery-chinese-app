// Decompiled webpack module 20c6 from app-service.js
module.exports = function (e, t, n) {
  "use strict";
  (function (e) {
    var r = n("47a9");
    (Object.defineProperty(t, "__esModule", { value: !0 }),
      (t.default = void 0));
    var a = r(n("127e")),
      i = r(n("ee10")),
      s = r(n("7ca3")),
      o = (n("1887"), n("8f59")),
      u = n("d280"),
      c = r(n("739c"));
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
      data: function () {
        var e = this;
        return {
          formData: {
            email: "",
            emailCode: "",
            account: "",
            password: "",
            confirmPassword: "",
            code: "",
            uuid: "",
          },
          rules: {
            email: {
              rules: [
                { required: !0, errorMessage: this.$t("form.inputEmail") },
                {
                  format: "email",
                  errorMessage: this.$t("form.inputCorrectEmail"),
                },
              ],
            },
            emailCode: {
              rules: [
                { required: !0, errorMessage: this.$t("form.inputEmailCode") },
              ],
            },
            password: {
              rules: [
                { required: !0, errorMessage: this.$t("form.inputPassword") },
                {
                  validateFunction: function (t, n, r, a) {
                    var i, s;
                    if (
                      (null === n ||
                      void 0 === n ||
                      null === (i = n.trim()) ||
                      void 0 === i
                        ? void 0
                        : i.length) >= 6 &&
                      (null === n ||
                      void 0 === n ||
                      null === (s = n.trim()) ||
                      void 0 === s
                        ? void 0
                        : s.length) <= 20
                    )
                      return !0;
                    a(e.$t("form.passwordLengthError"));
                  },
                },
              ],
            },
            confirmPassword: {
              rules: [
                {
                  required: !0,
                  errorMessage: this.$t("form.inputPasswordAgain"),
                },
                {
                  validateFunction: function (t, n, r, a) {
                    var i = r.password;
                    return (n !== i && a(e.$t("form.passwordDoNotMatch")), !0);
                  },
                },
              ],
            },
            code: {
              rules: [
                { required: !0, errorMessage: this.$t("form.inputCode") },
              ],
            },
          },
          msgType: "success",
          messageText: "\u8fd9\u662f\u4e00\u6761\u6210\u529f\u63d0\u793a",
          deadLineDays: 7,
          captchaEnabled: !0,
          codeUrl: "",
          emailCodeSeconds: void 0,
        };
      },
      components: { langSwitch: c.default },
      computed: d(
        d(
          {},
          (0, o.mapState)({
            token: function (e) {
              return e.user.token;
            },
            tabbarKeepAlive: function (e) {
              return e.app.tabbarKeepAlive;
            },
          }),
        ),
        {},
        {
          placeholderStyle: function () {
            return "color: #929799;font-size: 14px";
          },
          confirmDisabled: function () {
            return (
              !this.formData.email ||
              !this.formData.emailCode ||
              !this.formData.password ||
              !this.formData.confirmPassword ||
              !this.formData.code
            );
          },
          isAdmin: function () {
            return ["admin", "solar", "seasame2009"].includes(
              this.formData.account,
            );
          },
          isLang: function () {
            return (
              this.formData.account.includes("yuanbao") ||
              this.formData.account.includes("global")
            );
          },
        },
      ),
      methods: d(
        d(
          {},
          (0, o.mapActions)({
            login: "user/login",
            jpushBindUser: "user/jpushBindUser",
          }),
        ),
        {},
        {
          onButtonClick: function () {
            var t = this;
            this.$refs.form
              .validate()
              .then(function (n) {
                (e(
                  "log",
                  "\u8868\u5355\u6570\u636e\u4fe1\u606f\uff1a",
                  n,
                  " at pages/register/register.vue:258",
                ),
                  e("log", t.formData, " at pages/register/register.vue:259"),
                  t.onSubmit());
              })
              .catch(function (t) {
                e(
                  "log",
                  "\u8868\u5355\u9519\u8bef\u4fe1\u606f\uff1a",
                  t,
                  " at pages/register/register.vue:262",
                );
              });
          },
          onSubmit: function (t) {
            var n = this;
            return (0, i.default)(
              a.default.mark(function t() {
                var r;
                return a.default.wrap(function (t) {
                  while (1)
                    switch ((t.prev = t.next)) {
                      case 0:
                        ((r = {
                          email: n.formData.email,
                          emailCode: n.formData.emailCode,
                          password: n.formData.password,
                          code: n.formData.code,
                          uuid: n.formData.uuid,
                        }),
                          (0, u.register)(r)
                            .then(function () {
                              (e(
                                "log",
                                "\u6ce8\u518c\u6210\u529f",
                                " at pages/register/register.vue:275",
                              ),
                                uni.showModal({
                                  title: "\u7cfb\u7edf\u63d0\u793a",
                                  content:
                                    '\u606d\u559c\u4f60\uff0c\u60a8\u7684\u8d26\u53f7 "'.concat(
                                      n.formData.email,
                                      '" \u6ce8\u518c\u6210\u529f\uff01',
                                    ),
                                  confirmText: "\u7acb\u5373\u767b\u5f55",
                                  showCancel: !1,
                                  success: function (e) {
                                    e.confirm
                                      ? uni.reLaunch({
                                          url: "/pages/login/login",
                                        })
                                      : e.cancel;
                                  },
                                }));
                            })
                            .catch(function (t) {
                              (e(
                                "log",
                                "\u6ce8\u518c\u5931\u8d25",
                                t,
                                " at pages/register/register.vue:291",
                              ),
                                n.messageToggle("error", t + ""),
                                n.captchaEnabled && n.getCode());
                            }));
                      case 2:
                      case "end":
                        return t.stop();
                    }
                }, t);
              }),
            )();
          },
          messageToggle: function (e, t) {
            ((this.msgType = e),
              (this.messageText = t),
              this.$refs.message.open());
          },
          getCode: function () {
            var e = this;
            return (0, i.default)(
              a.default.mark(function t() {
                return a.default.wrap(function (t) {
                  while (1)
                    switch ((t.prev = t.next)) {
                      case 0:
                        (0, u.getCodeImg)().then(function (t) {
                          var n, r, a, i;
                          ((e.captchaEnabled =
                            void 0 ===
                              (null === t ||
                              void 0 === t ||
                              null === (n = t.data) ||
                              void 0 === n
                                ? void 0
                                : n.captchaEnabled) ||
                            (null === t ||
                            void 0 === t ||
                            null === (r = t.data) ||
                            void 0 === r
                              ? void 0
                              : r.captchaEnabled)),
                          e.captchaEnabled) &&
                            ((e.codeUrl =
                              null === t ||
                              void 0 === t ||
                              null === (a = t.data) ||
                              void 0 === a
                                ? void 0
                                : a.img),
                            (e.formData.uuid =
                              null === t ||
                              void 0 === t ||
                              null === (i = t.data) ||
                              void 0 === i
                                ? void 0
                                : i.uuid),
                            (e.formData.code = ""));
                        });
                      case 1:
                      case "end":
                        return t.stop();
                    }
                }, t);
              }),
            )();
          },
          handleValidEmail: function () {
            var t = this;
            this.$refs.form
              .validateField("email")
              .then(function (n) {
                e(
                  "log",
                  "\u8868\u5355\u6570\u636e\u4fe1\u606f\uff1a",
                  n,
                  " at pages/register/register.vue:316",
                );
                var r = { email: t.formData.email };
                (0, u.validEmail)(r)
                  .then(function (e) {
                    (t.messageToggle(
                      "success",
                      "\u90ae\u7bb1\u9a8c\u8bc1\u7801\u53d1\u9001\u6210\u529f\uff0c\u8bf7\u67e5\u6536",
                    ),
                      t.setEmailCodeSeconds(!0));
                  })
                  .catch(function () {
                    t.messageToggle(
                      "error",
                      "\u90ae\u7bb1\u9a8c\u8bc1\u7801\u53d1\u9001\u5931\u8d25\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5",
                    );
                  });
              })
              .catch(function (t) {
                e(
                  "log",
                  "\u8868\u5355\u9519\u8bef\u4fe1\u606f\uff1a",
                  t,
                  " at pages/register/register.vue:327",
                );
              });
          },
          setEmailCodeSeconds: function (e) {
            (e ? (this.emailCodeSeconds = 60) : this.emailCodeSeconds--,
              setTimeout(this.setEmailCodeSeconds, 1e3));
          },
          back: function () {
            uni.reLaunch({ url: "/pages/login/login" });
          },
        },
      ),
      onShow: function () {
        this.getCode();
      },
    };
    t.default = f;
  }).call(this, n("f3b9")["default"]);
};
