// Decompiled webpack module f5d8 from app-service.js
module.exports = function (e, t, n) {
  "use strict";
  (function (e) {
    var r = n("47a9");
    (Object.defineProperty(t, "__esModule", { value: !0 }),
      (t.default = void 0));
    var a = r(n("127e")),
      i = r(n("ee10")),
      s = r(n("af34")),
      o = r(n("7ca3")),
      u = (n("1887"), n("8f59")),
      c = n("d280"),
      l = r(n("739c"));
    function d(e, t) {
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
    function f(e) {
      for (var t = 1; t < arguments.length; t++) {
        var n = null != arguments[t] ? arguments[t] : {};
        t % 2
          ? d(Object(n), !0).forEach(function (t) {
              (0, o.default)(e, t, n[t]);
            })
          : Object.getOwnPropertyDescriptors
            ? Object.defineProperties(e, Object.getOwnPropertyDescriptors(n))
            : d(Object(n)).forEach(function (t) {
                Object.defineProperty(
                  e,
                  t,
                  Object.getOwnPropertyDescriptor(n, t),
                );
              });
      }
      return e;
    }
    var _ = {
      data: function () {
        return {
          formData: { account: "", password: "", code: "", uuid: "" },
          rules: {
            account: {
              rules: [
                { required: !0, errorMessage: this.$t("form.inputAccount") },
              ],
            },
            password: {
              rules: [
                { required: !0, errorMessage: this.$t("form.inputPassword") },
              ],
            },
            code: {
              rules: [
                { required: !0, errorMessage: this.$t("form.inputCode") },
              ],
            },
          },
          isAccountListShow: !1,
          msgType: "success",
          messageText: "\u8fd9\u662f\u4e00\u6761\u6210\u529f\u63d0\u793a",
          deadLineDays: 7,
          captchaEnabled: !0,
          codeUrl: "",
        };
      },
      components: { langSwitch: l.default },
      computed: f(
        f(
          {},
          (0, u.mapState)({
            accountList: function (e) {
              return e.user.accountList;
            },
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
              !this.formData.account ||
              !this.formData.password ||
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
          computedBmsName: function () {
            var e = "";
            return (
              (this.formData.account.includes("yuanbao") ||
                this.formData.account.includes("global")) &&
                (e = "Unite EV BMS\u8054\u5408\u7535\u52a8"),
              e
            );
          },
        },
      ),
      methods: f(
        f(
          f(
            {},
            (0, u.mapMutations)({ set_accountList: "user/set_accountList" }),
          ),
          (0, u.mapActions)({
            login: "user/login",
            jpushBindUser: "user/jpushBindUser",
          }),
        ),
        {},
        {
          toggleAccountList: function () {
            this.isAccountListShow = !this.isAccountListShow;
          },
          hideAccountList: function () {
            this.isAccountListShow = !1;
          },
          selectAccount: function (e) {
            ((this.formData.account = this.accountList[e].account),
              (this.formData.password = this.accountList[e].password),
              this.hideAccountList());
          },
          saveAccount: function () {
            var t = this,
              n = (0, s.default)(this.accountList),
              r = {
                account: this.formData.account,
                password: this.formData.password,
              };
            (n.find(function (e) {
              return e.account === t.formData.account;
            }) &&
              (n = n.filter(function (e) {
                return e.account !== t.formData.account;
              })),
              n.unshift(r),
              e("log", "accountList", n, " at pages/login/login.vue:220"),
              this.set_accountList(n));
          },
          clearAccount: function (e) {
            var t = (0, s.default)(this.accountList);
            (t.splice(e, 1), this.set_accountList(t));
          },
          onButtonClick: function () {
            var t = this;
            this.$refs.form
              .validate()
              .then(function (n) {
                (e(
                  "log",
                  "\u8868\u5355\u6570\u636e\u4fe1\u606f\uff1a",
                  n,
                  " at pages/login/login.vue:230",
                ),
                  e("log", t.formData, " at pages/login/login.vue:231"),
                  t.onSubmit());
              })
              .catch(function (t) {
                e(
                  "log",
                  "\u8868\u5355\u9519\u8bef\u4fe1\u606f\uff1a",
                  t,
                  " at pages/login/login.vue:234",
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
                          username: n.formData.account,
                          password: n.formData.password,
                          code: n.formData.code,
                          uuid: n.formData.uuid,
                        }),
                          n
                            .login(r)
                            .then(function () {
                              n.saveAccount();
                              var t =
                                new Date().getTime() +
                                24 * n.deadLineDays * 3600 * 1e3 +
                                "";
                              (uni.setStorageSync("deadLine", t),
                                e(
                                  "log",
                                  "\u767b\u5f55\u6210\u529f",
                                  " at pages/login/login.vue:249",
                                ),
                                n.messageToggle(
                                  "success",
                                  "\u767b\u5f55\u6210\u529f",
                                ),
                                setTimeout(function () {
                                  uni.reLaunch({
                                    url: "/pages/bmsIndex/bmsIndex",
                                  });
                                }, 1e3));
                            })
                            .catch(function (t) {
                              (e(
                                "log",
                                "\u767b\u5f55\u5931\u8d25",
                                t,
                                " at pages/login/login.vue:257",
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
                        (0, c.getCodeImg)().then(function (t) {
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
        },
      ),
      onShow: function () {
        this.getCode();
      },
    };
    t.default = _;
  }).call(this, n("f3b9")["default"]);
};
