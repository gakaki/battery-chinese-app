// Decompiled app-view webpack module 8d2d from app-view.js
module.exports = function (t, e, a) {
  "use strict";
  (a.d(e, "b", function () {
    return r;
  }),
    a.d(e, "c", function () {
      return n;
    }),
    a.d(e, "a", function () {
      return i;
    }));
  var i = {
      uniPopup: a("0a74").default,
      uniPopupDialog: a("fccf").default,
      uniPopupMessage: a("36c6").default,
    },
    r = function () {
      var t = this,
        e = t.$createElement,
        a = t._self._c || e;
      return a(
        "uni-view",
        { staticClass: t._$g(0, "sc"), attrs: { _i: 0 } },
        [
          a("uni-view", { staticClass: t._$g(1, "sc"), attrs: { _i: 1 } }),
          a(
            "uni-view",
            { staticClass: t._$g(2, "sc"), attrs: { _i: 2 } },
            [
              a(
                "uni-view",
                { staticClass: t._$g(3, "sc"), attrs: { _i: 3 } },
                [
                  a(
                    "uni-view",
                    { attrs: { _i: 4 } },
                    [
                      a("v-uni-image", {
                        class: t._$g(5, "c"),
                        staticStyle: { width: "90rpx", height: "90rpx" },
                        attrs: {
                          "data-index": "0",
                          mode: "scaleToFill",
                          src: "/static/bms/icon/home.png",
                          _i: 5,
                        },
                        on: {
                          click: function (e) {
                            return t.$handleViewEvent(e);
                          },
                        },
                      }),
                    ],
                    1,
                  ),
                  a(
                    "uni-view",
                    { attrs: { _i: 6 } },
                    [
                      a("v-uni-image", {
                        class: t._$g(7, "c"),
                        staticStyle: { width: "90rpx", height: "90rpx" },
                        attrs: {
                          "data-index": "1",
                          mode: "scaleToFill",
                          src: "/static/bms/icon/shezhi.png",
                          _i: 7,
                        },
                        on: {
                          click: function (e) {
                            return t.$handleViewEvent(e);
                          },
                        },
                      }),
                    ],
                    1,
                  ),
                  a(
                    "uni-view",
                    { attrs: { _i: 8 } },
                    [
                      a("v-uni-image", {
                        class: t._$g(9, "c"),
                        staticStyle: { width: "90rpx", height: "90rpx" },
                        attrs: {
                          "data-index": "2",
                          mode: "scaleToFill",
                          src: "/static/bms/icon/fasong.png",
                          _i: 9,
                        },
                        on: {
                          click: function (e) {
                            return t.$handleViewEvent(e);
                          },
                        },
                      }),
                    ],
                    1,
                  ),
                  a(
                    "uni-view",
                    { attrs: { _i: 10 } },
                    [
                      a("v-uni-image", {
                        staticStyle: { width: "90rpx", height: "90rpx" },
                        attrs: {
                          mode: "scaleToFill",
                          src: "/static/bms/icon/lanya.png",
                          _i: 11,
                        },
                        on: {
                          click: function (e) {
                            return t.$handleViewEvent(e);
                          },
                        },
                      }),
                    ],
                    1,
                  ),
                  t._$g(12, "i")
                    ? a("uni-view", {
                        staticClass: t._$g(12, "sc"),
                        attrs: { _i: 12 },
                      })
                    : t._e(),
                  t._$g(13, "i")
                    ? a(
                        "uni-view",
                        { staticClass: t._$g(13, "sc"), attrs: { _i: 13 } },
                        [
                          a(
                            "uni-view",
                            { staticClass: t._$g(14, "sc"), attrs: { _i: 14 } },
                            [t._v(t._$g(14, "t0-0"))],
                          ),
                          a(
                            "uni-view",
                            { staticClass: t._$g(15, "sc"), attrs: { _i: 15 } },
                            [
                              a(
                                "v-uni-scroll-view",
                                {
                                  staticStyle: {
                                    height: "800rpx",
                                    width: "100%",
                                  },
                                  attrs: { scrollY: "true", _i: 16 },
                                },
                                t._l(t._$g(17, "f"), function (e, i, r, n) {
                                  return a(
                                    "uni-view",
                                    {
                                      key: e,
                                      attrs: {
                                        "data-dev": "{item}",
                                        _i: "17-" + n,
                                      },
                                      on: {
                                        click: function (e) {
                                          return t.$handleViewEvent(e);
                                        },
                                      },
                                    },
                                    [
                                      a(
                                        "v-uni-button",
                                        {
                                          staticClass: t._$g("18-" + n, "sc"),
                                          attrs: { _i: "18-" + n },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(
                                                "19-" + n,
                                                "sc",
                                              ),
                                              class: t._$g("19-" + n, "c"),
                                              staticStyle: {
                                                "white-space": "pre-wrap",
                                                width: "100%",
                                                "line-height": "1.2em",
                                              },
                                              attrs: { _i: "19-" + n },
                                            },
                                            [t._v(t._$g("19-" + n, "t0-0"))],
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(
                                                "20-" + n,
                                                "sc",
                                              ),
                                              class: t._$g("20-" + n, "c"),
                                              staticStyle: {
                                                "white-space": "pre-wrap",
                                                width: "100%",
                                                "line-height": "1em",
                                                "font-size": "20rpx",
                                                color: "#999999",
                                              },
                                              attrs: { _i: "20-" + n },
                                            },
                                            [t._v(t._$g("20-" + n, "t0-0"))],
                                          ),
                                          t._$g("21-" + n, "i")
                                            ? a("v-uni-image", {
                                                staticStyle: {
                                                  width: "40rpx",
                                                  height: "40rpx",
                                                  position: "absolute",
                                                  right: "28rpx",
                                                  "margin-top": "0rpx",
                                                },
                                                attrs: {
                                                  mode: "scaleToFill",
                                                  src: "/static/bms/icon/ok-line.png",
                                                  _i: "21-" + n,
                                                },
                                              })
                                            : t._e(),
                                        ],
                                        1,
                                      ),
                                    ],
                                    1,
                                  );
                                }),
                                1,
                              ),
                            ],
                            1,
                          ),
                          a(
                            "uni-view",
                            { staticClass: t._$g(22, "sc"), attrs: { _i: 22 } },
                            [
                              a(
                                "uni-view",
                                {
                                  staticClass: t._$g(23, "sc"),
                                  attrs: { "data-status": "cancel", _i: 23 },
                                  on: {
                                    click: function (e) {
                                      return t.$handleViewEvent(e);
                                    },
                                  },
                                },
                                [t._v(t._$g(23, "t0-0"))],
                              ),
                              a(
                                "uni-view",
                                {
                                  staticClass: t._$g(24, "sc"),
                                  attrs: { "data-status": "confirm", _i: 24 },
                                  on: {
                                    click: function (e) {
                                      return t.$handleViewEvent(e);
                                    },
                                  },
                                },
                                [t._v(t._$g(24, "t0-0"))],
                              ),
                            ],
                            1,
                          ),
                        ],
                        1,
                      )
                    : t._e(),
                  a(
                    "uni-view",
                    { attrs: { _i: 25 } },
                    [
                      a("v-uni-image", {
                        staticStyle: { width: "90rpx", height: "90rpx" },
                        attrs: {
                          mode: "scaleToFill",
                          src: "/static/bms/icon/duankai.png",
                          _i: 26,
                        },
                        on: {
                          click: function (e) {
                            return t.$handleViewEvent(e);
                          },
                        },
                      }),
                    ],
                    1,
                  ),
                  t._$g(27, "i")
                    ? a("lang-switch", { attrs: { _i: 27 } })
                    : t._e(),
                ],
                1,
              ),
              a(
                "uni-view",
                { attrs: { _i: 28 } },
                [
                  t._$g(29, "i")
                    ? a(
                        "uni-view",
                        { staticClass: t._$g(29, "sc"), attrs: { _i: 29 } },
                        [
                          a(
                            "uni-view",
                            { staticClass: t._$g(30, "sc"), attrs: { _i: 30 } },
                            [
                              a(
                                "uni-view",
                                {
                                  staticClass: t._$g(31, "sc"),
                                  attrs: { _i: 31 },
                                  on: {
                                    click: function (e) {
                                      return t.$handleViewEvent(e);
                                    },
                                  },
                                },
                                [
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(32, "sc"),
                                      attrs: { _i: 32 },
                                    },
                                    [
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(33, "sc"),
                                          attrs: { _i: 33 },
                                        },
                                        [
                                          t._$g(34, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(34, "sc"),
                                                  attrs: { _i: 34 },
                                                },
                                                [
                                                  a("uni-view", {
                                                    staticClass: t._$g(
                                                      35,
                                                      "sc",
                                                    ),
                                                    attrs: { _i: 35 },
                                                  }),
                                                ],
                                                1,
                                              )
                                            : t._$g(36, "e")
                                              ? a(
                                                  "uni-view",
                                                  {
                                                    staticClass: t._$g(
                                                      36,
                                                      "sc",
                                                    ),
                                                    attrs: { _i: 36 },
                                                  },
                                                  [
                                                    a("uni-view", {
                                                      staticClass: t._$g(
                                                        37,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 37 },
                                                    }),
                                                  ],
                                                  1,
                                                )
                                              : t._$g(38, "e")
                                                ? a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        38,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 38 },
                                                    },
                                                    [
                                                      a("uni-view", {
                                                        staticClass: t._$g(
                                                          39,
                                                          "sc",
                                                        ),
                                                        attrs: { _i: 39 },
                                                      }),
                                                    ],
                                                    1,
                                                  )
                                                : t._$g(40, "e")
                                                  ? a(
                                                      "uni-view",
                                                      {
                                                        staticClass: t._$g(
                                                          40,
                                                          "sc",
                                                        ),
                                                        attrs: { _i: 40 },
                                                      },
                                                      [
                                                        a("uni-view", {
                                                          staticClass: t._$g(
                                                            41,
                                                            "sc",
                                                          ),
                                                          attrs: { _i: 41 },
                                                        }),
                                                      ],
                                                      1,
                                                    )
                                                  : t._$g(42, "e")
                                                    ? a(
                                                        "uni-view",
                                                        {
                                                          staticClass: t._$g(
                                                            42,
                                                            "sc",
                                                          ),
                                                          attrs: { _i: 42 },
                                                        },
                                                        [
                                                          a("uni-view", {
                                                            staticClass: t._$g(
                                                              43,
                                                              "sc",
                                                            ),
                                                            attrs: { _i: 43 },
                                                          }),
                                                        ],
                                                        1,
                                                      )
                                                    : t._$g(44, "e")
                                                      ? a(
                                                          "uni-view",
                                                          {
                                                            staticClass: t._$g(
                                                              44,
                                                              "sc",
                                                            ),
                                                            attrs: { _i: 44 },
                                                          },
                                                          [
                                                            a("uni-view", {
                                                              staticClass:
                                                                t._$g(45, "sc"),
                                                              attrs: { _i: 45 },
                                                            }),
                                                          ],
                                                          1,
                                                        )
                                                      : t._$g(46, "e")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              staticClass:
                                                                t._$g(46, "sc"),
                                                              attrs: { _i: 46 },
                                                            },
                                                            [
                                                              a("uni-view", {
                                                                staticClass:
                                                                  t._$g(
                                                                    47,
                                                                    "sc",
                                                                  ),
                                                                attrs: {
                                                                  _i: 47,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(48, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                staticClass:
                                                                  t._$g(
                                                                    48,
                                                                    "sc",
                                                                  ),
                                                                attrs: {
                                                                  _i: 48,
                                                                },
                                                              },
                                                              [
                                                                a("uni-view", {
                                                                  staticClass:
                                                                    t._$g(
                                                                      49,
                                                                      "sc",
                                                                    ),
                                                                  attrs: {
                                                                    _i: 49,
                                                                  },
                                                                }),
                                                              ],
                                                              1,
                                                            )
                                                          : t._$g(50, "e")
                                                            ? a(
                                                                "uni-view",
                                                                {
                                                                  staticClass:
                                                                    t._$g(
                                                                      50,
                                                                      "sc",
                                                                    ),
                                                                  attrs: {
                                                                    _i: 50,
                                                                  },
                                                                },
                                                                [
                                                                  a(
                                                                    "uni-view",
                                                                    {
                                                                      staticClass:
                                                                        t._$g(
                                                                          51,
                                                                          "sc",
                                                                        ),
                                                                      attrs: {
                                                                        _i: 51,
                                                                      },
                                                                    },
                                                                  ),
                                                                ],
                                                                1,
                                                              )
                                                            : t._$g(52, "e")
                                                              ? a(
                                                                  "uni-view",
                                                                  {
                                                                    staticClass:
                                                                      t._$g(
                                                                        52,
                                                                        "sc",
                                                                      ),
                                                                    attrs: {
                                                                      _i: 52,
                                                                    },
                                                                  },
                                                                  [
                                                                    a(
                                                                      "uni-view",
                                                                      {
                                                                        staticClass:
                                                                          t._$g(
                                                                            53,
                                                                            "sc",
                                                                          ),
                                                                        attrs: {
                                                                          _i: 53,
                                                                        },
                                                                      },
                                                                    ),
                                                                  ],
                                                                  1,
                                                                )
                                                              : t._e(),
                                          t._$g(54, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(54, "sc"),
                                                  attrs: { _i: 54 },
                                                },
                                                [
                                                  a("uni-view", {
                                                    staticClass: t._$g(
                                                      55,
                                                      "sc",
                                                    ),
                                                    attrs: { _i: 55 },
                                                  }),
                                                ],
                                                1,
                                              )
                                            : t._$g(56, "e")
                                              ? a(
                                                  "uni-view",
                                                  {
                                                    staticClass: t._$g(
                                                      56,
                                                      "sc",
                                                    ),
                                                    attrs: { _i: 56 },
                                                  },
                                                  [
                                                    a("uni-view", {
                                                      staticClass: t._$g(
                                                        57,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 57 },
                                                    }),
                                                  ],
                                                  1,
                                                )
                                              : t._$g(58, "e")
                                                ? a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        58,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 58 },
                                                    },
                                                    [
                                                      a("uni-view", {
                                                        staticClass: t._$g(
                                                          59,
                                                          "sc",
                                                        ),
                                                        attrs: { _i: 59 },
                                                      }),
                                                    ],
                                                    1,
                                                  )
                                                : t._$g(60, "e")
                                                  ? a(
                                                      "uni-view",
                                                      {
                                                        staticClass: t._$g(
                                                          60,
                                                          "sc",
                                                        ),
                                                        attrs: { _i: 60 },
                                                      },
                                                      [
                                                        a("uni-view", {
                                                          staticClass: t._$g(
                                                            61,
                                                            "sc",
                                                          ),
                                                          attrs: { _i: 61 },
                                                        }),
                                                      ],
                                                      1,
                                                    )
                                                  : t._$g(62, "e")
                                                    ? a(
                                                        "uni-view",
                                                        {
                                                          staticClass: t._$g(
                                                            62,
                                                            "sc",
                                                          ),
                                                          attrs: { _i: 62 },
                                                        },
                                                        [
                                                          a("uni-view", {
                                                            staticClass: t._$g(
                                                              63,
                                                              "sc",
                                                            ),
                                                            attrs: { _i: 63 },
                                                          }),
                                                        ],
                                                        1,
                                                      )
                                                    : t._$g(64, "e")
                                                      ? a(
                                                          "uni-view",
                                                          {
                                                            staticClass: t._$g(
                                                              64,
                                                              "sc",
                                                            ),
                                                            attrs: { _i: 64 },
                                                          },
                                                          [
                                                            a("uni-view", {
                                                              staticClass:
                                                                t._$g(65, "sc"),
                                                              attrs: { _i: 65 },
                                                            }),
                                                          ],
                                                          1,
                                                        )
                                                      : t._$g(66, "e")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              staticClass:
                                                                t._$g(66, "sc"),
                                                              attrs: { _i: 66 },
                                                            },
                                                            [
                                                              a("uni-view", {
                                                                staticClass:
                                                                  t._$g(
                                                                    67,
                                                                    "sc",
                                                                  ),
                                                                attrs: {
                                                                  _i: 67,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(68, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                staticClass:
                                                                  t._$g(
                                                                    68,
                                                                    "sc",
                                                                  ),
                                                                attrs: {
                                                                  _i: 68,
                                                                },
                                                              },
                                                              [
                                                                a("uni-view", {
                                                                  staticClass:
                                                                    t._$g(
                                                                      69,
                                                                      "sc",
                                                                    ),
                                                                  attrs: {
                                                                    _i: 69,
                                                                  },
                                                                }),
                                                              ],
                                                              1,
                                                            )
                                                          : t._$g(70, "e")
                                                            ? a(
                                                                "uni-view",
                                                                {
                                                                  staticClass:
                                                                    t._$g(
                                                                      70,
                                                                      "sc",
                                                                    ),
                                                                  attrs: {
                                                                    _i: 70,
                                                                  },
                                                                },
                                                                [
                                                                  a(
                                                                    "uni-view",
                                                                    {
                                                                      staticClass:
                                                                        t._$g(
                                                                          71,
                                                                          "sc",
                                                                        ),
                                                                      attrs: {
                                                                        _i: 71,
                                                                      },
                                                                    },
                                                                  ),
                                                                ],
                                                                1,
                                                              )
                                                            : t._$g(72, "e")
                                                              ? a(
                                                                  "uni-view",
                                                                  {
                                                                    staticClass:
                                                                      t._$g(
                                                                        72,
                                                                        "sc",
                                                                      ),
                                                                    attrs: {
                                                                      _i: 72,
                                                                    },
                                                                  },
                                                                  [
                                                                    a(
                                                                      "uni-view",
                                                                      {
                                                                        staticClass:
                                                                          t._$g(
                                                                            73,
                                                                            "sc",
                                                                          ),
                                                                        attrs: {
                                                                          _i: 73,
                                                                        },
                                                                      },
                                                                    ),
                                                                  ],
                                                                  1,
                                                                )
                                                              : t._e(),
                                          t._$g(74, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(74, "sc"),
                                                  attrs: { _i: 74 },
                                                },
                                                [
                                                  a("uni-view", {
                                                    staticClass: t._$g(
                                                      75,
                                                      "sc",
                                                    ),
                                                    attrs: { _i: 75 },
                                                  }),
                                                ],
                                                1,
                                              )
                                            : t._$g(76, "e")
                                              ? a(
                                                  "uni-view",
                                                  {
                                                    staticClass: t._$g(
                                                      76,
                                                      "sc",
                                                    ),
                                                    attrs: { _i: 76 },
                                                  },
                                                  [
                                                    a("uni-view", {
                                                      staticClass: t._$g(
                                                        77,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 77 },
                                                    }),
                                                  ],
                                                  1,
                                                )
                                              : t._$g(78, "e")
                                                ? a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        78,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 78 },
                                                    },
                                                    [
                                                      a("uni-view", {
                                                        staticClass: t._$g(
                                                          79,
                                                          "sc",
                                                        ),
                                                        attrs: { _i: 79 },
                                                      }),
                                                    ],
                                                    1,
                                                  )
                                                : t._$g(80, "e")
                                                  ? a(
                                                      "uni-view",
                                                      {
                                                        staticClass: t._$g(
                                                          80,
                                                          "sc",
                                                        ),
                                                        attrs: { _i: 80 },
                                                      },
                                                      [
                                                        a("uni-view", {
                                                          staticClass: t._$g(
                                                            81,
                                                            "sc",
                                                          ),
                                                          attrs: { _i: 81 },
                                                        }),
                                                      ],
                                                      1,
                                                    )
                                                  : t._$g(82, "e")
                                                    ? a(
                                                        "uni-view",
                                                        {
                                                          staticClass: t._$g(
                                                            82,
                                                            "sc",
                                                          ),
                                                          attrs: { _i: 82 },
                                                        },
                                                        [
                                                          a("uni-view", {
                                                            staticClass: t._$g(
                                                              83,
                                                              "sc",
                                                            ),
                                                            attrs: { _i: 83 },
                                                          }),
                                                        ],
                                                        1,
                                                      )
                                                    : t._$g(84, "e")
                                                      ? a(
                                                          "uni-view",
                                                          {
                                                            staticClass: t._$g(
                                                              84,
                                                              "sc",
                                                            ),
                                                            attrs: { _i: 84 },
                                                          },
                                                          [
                                                            a("uni-view", {
                                                              staticClass:
                                                                t._$g(85, "sc"),
                                                              attrs: { _i: 85 },
                                                            }),
                                                          ],
                                                          1,
                                                        )
                                                      : t._$g(86, "e")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              staticClass:
                                                                t._$g(86, "sc"),
                                                              attrs: { _i: 86 },
                                                            },
                                                            [
                                                              a("uni-view", {
                                                                staticClass:
                                                                  t._$g(
                                                                    87,
                                                                    "sc",
                                                                  ),
                                                                attrs: {
                                                                  _i: 87,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(88, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                staticClass:
                                                                  t._$g(
                                                                    88,
                                                                    "sc",
                                                                  ),
                                                                attrs: {
                                                                  _i: 88,
                                                                },
                                                              },
                                                              [
                                                                a("uni-view", {
                                                                  staticClass:
                                                                    t._$g(
                                                                      89,
                                                                      "sc",
                                                                    ),
                                                                  attrs: {
                                                                    _i: 89,
                                                                  },
                                                                }),
                                                              ],
                                                              1,
                                                            )
                                                          : t._$g(90, "e")
                                                            ? a(
                                                                "uni-view",
                                                                {
                                                                  staticClass:
                                                                    t._$g(
                                                                      90,
                                                                      "sc",
                                                                    ),
                                                                  attrs: {
                                                                    _i: 90,
                                                                  },
                                                                },
                                                                [
                                                                  a(
                                                                    "uni-view",
                                                                    {
                                                                      staticClass:
                                                                        t._$g(
                                                                          91,
                                                                          "sc",
                                                                        ),
                                                                      attrs: {
                                                                        _i: 91,
                                                                      },
                                                                    },
                                                                  ),
                                                                ],
                                                                1,
                                                              )
                                                            : t._$g(92, "e")
                                                              ? a(
                                                                  "uni-view",
                                                                  {
                                                                    staticClass:
                                                                      t._$g(
                                                                        92,
                                                                        "sc",
                                                                      ),
                                                                    attrs: {
                                                                      _i: 92,
                                                                    },
                                                                  },
                                                                  [
                                                                    a(
                                                                      "uni-view",
                                                                      {
                                                                        staticClass:
                                                                          t._$g(
                                                                            93,
                                                                            "sc",
                                                                          ),
                                                                        attrs: {
                                                                          _i: 93,
                                                                        },
                                                                      },
                                                                    ),
                                                                  ],
                                                                  1,
                                                                )
                                                              : t._e(),
                                        ],
                                        1,
                                      ),
                                    ],
                                    1,
                                  ),
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(94, "sc"),
                                      attrs: { _i: 94 },
                                    },
                                    [
                                      t._v(
                                        t._$g(94, "t0-0") + t._$g(94, "t0-1"),
                                      ),
                                    ],
                                  ),
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(95, "sc"),
                                      attrs: { _i: 95 },
                                    },
                                    [
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(96, "sc"),
                                          attrs: { _i: 96 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(97, "sc"),
                                              attrs: { _i: 97 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(98, "sc"),
                                                  attrs: { _i: 98 },
                                                },
                                                [
                                                  a(
                                                    "v-uni-text",
                                                    { attrs: { _i: 99 } },
                                                    [
                                                      t._v(
                                                        t._$g(99, "t0-0") + "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 100 } },
                                                [t._v(t._$g(100, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(101, "sc"),
                                          attrs: { _i: 101 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(102, "sc"),
                                              attrs: { _i: 102 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(103, "sc"),
                                                  attrs: { _i: 103 },
                                                },
                                                [
                                                  a(
                                                    "v-uni-text",
                                                    { attrs: { _i: 104 } },
                                                    [
                                                      t._v(
                                                        t._$g(104, "t0-0") +
                                                          "A",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 105 } },
                                                [t._v(t._$g(105, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                        ],
                                        1,
                                      ),
                                    ],
                                    1,
                                  ),
                                ],
                                1,
                              ),
                              a(
                                "uni-view",
                                {
                                  staticClass: t._$g(106, "sc"),
                                  attrs: { _i: 106 },
                                },
                                [
                                  a("uni-view", { attrs: { _i: 107 } }, [
                                    t._v(
                                      t._$g(107, "t0-0") +
                                        ": " +
                                        t._$g(107, "t0-1") +
                                        "AH",
                                    ),
                                  ]),
                                ],
                                1,
                              ),
                              a(
                                "uni-view",
                                {
                                  staticClass: t._$g(108, "sc"),
                                  attrs: { _i: 108 },
                                },
                                [
                                  a("uni-view", { attrs: { _i: 109 } }, [
                                    t._v(
                                      t._$g(109, "t0-0") +
                                        ": " +
                                        t._$g(109, "t0-1") +
                                        "(" +
                                        t._$g(109, "t0-2") +
                                        ") (" +
                                        t._$g(109, "t0-3") +
                                        t._$g(109, "t0-4") +
                                        ")",
                                    ),
                                  ]),
                                ],
                                1,
                              ),
                              a(
                                "uni-view",
                                {
                                  staticClass: t._$g(110, "sc"),
                                  attrs: { _i: 110 },
                                },
                                [
                                  a("uni-view", { attrs: { _i: 111 } }, [
                                    t._v(
                                      t._$g(111, "t0-0") +
                                        ": " +
                                        t._$g(111, "t0-1"),
                                    ),
                                  ]),
                                ],
                                1,
                              ),
                              a(
                                "uni-view",
                                {
                                  staticClass: t._$g(112, "sc"),
                                  attrs: { _i: 112 },
                                },
                                [
                                  a(
                                    "uni-view",
                                    { attrs: { _i: 113 } },
                                    [
                                      t._v(
                                        t._$g(113, "t0-0") +
                                          ": " +
                                          t._$g(113, "t0-1"),
                                      ),
                                      t._$g(114, "i")
                                        ? a(
                                            "v-uni-text",
                                            { attrs: { _i: 114 } },
                                            [t._v(t._$g(114, "t0-0"))],
                                          )
                                        : t._e(),
                                    ],
                                    1,
                                  ),
                                  a(
                                    "uni-view",
                                    {
                                      staticStyle: { float: "right" },
                                      attrs: { _i: 115 },
                                    },
                                    [
                                      t._v(
                                        t._$g(115, "t0-0") +
                                          ": " +
                                          t._$g(115, "t0-1") +
                                          "KW",
                                      ),
                                    ],
                                  ),
                                ],
                                1,
                              ),
                              a(
                                "uni-view",
                                {
                                  staticClass: t._$g(116, "sc"),
                                  attrs: { _i: 116 },
                                },
                                [
                                  a("uni-view", { attrs: { _i: 117 } }, [
                                    t._v(
                                      t._$g(117, "t0-0") +
                                        ": " +
                                        t._$g(117, "t0-1") +
                                        t._$g(117, "t0-2"),
                                    ),
                                  ]),
                                  a(
                                    "uni-view",
                                    {
                                      staticStyle: { float: "right" },
                                      attrs: { _i: 118 },
                                    },
                                    [
                                      t._v(
                                        t._$g(118, "t0-0") +
                                          ": " +
                                          t._$g(118, "t0-1") +
                                          "AH",
                                      ),
                                    ],
                                  ),
                                ],
                                1,
                              ),
                              a(
                                "uni-view",
                                {
                                  staticClass: t._$g(119, "sc"),
                                  attrs: { _i: 119 },
                                },
                                [
                                  a("uni-view", { attrs: { _i: 120 } }, [
                                    t._v(
                                      t._$g(120, "t0-0") +
                                        ": " +
                                        t._$g(120, "t0-1") +
                                        "%",
                                    ),
                                  ]),
                                  a(
                                    "uni-view",
                                    {
                                      staticStyle: { float: "right" },
                                      attrs: { _i: 121 },
                                    },
                                    [
                                      t._v(
                                        t._$g(121, "t0-0") +
                                          ": " +
                                          t._$g(121, "t0-1") +
                                          "AH",
                                      ),
                                    ],
                                  ),
                                ],
                                1,
                              ),
                            ],
                            1,
                          ),
                          a(
                            "uni-view",
                            {
                              staticClass: t._$g(122, "sc"),
                              attrs: { _i: 122 },
                            },
                            [
                              a(
                                "uni-view",
                                {
                                  staticClass: t._$g(123, "sc"),
                                  attrs: { _i: 123 },
                                },
                                [
                                  a(
                                    "uni-view",
                                    { attrs: { _i: 124 } },
                                    [
                                      a("v-uni-image", {
                                        staticStyle: {
                                          width: "64rpx",
                                          height: "64rpx",
                                        },
                                        attrs: {
                                          mode: "scaleToFill",
                                          src: "/static/bms/icon/temp.png",
                                          _i: 125,
                                        },
                                      }),
                                    ],
                                    1,
                                  ),
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(126, "sc"),
                                      attrs: { _i: 126 },
                                    },
                                    [
                                      a("uni-view", { attrs: { _i: 127 } }, [
                                        t._v(t._$g(127, "t0-0") + "\u2103"),
                                      ]),
                                      a("uni-view", { attrs: { _i: 128 } }, [
                                        t._v(t._$g(128, "t0-0")),
                                      ]),
                                    ],
                                    1,
                                  ),
                                ],
                                1,
                              ),
                              a(
                                "uni-view",
                                {
                                  staticClass: t._$g(129, "sc"),
                                  attrs: { _i: 129 },
                                },
                                [
                                  a(
                                    "uni-view",
                                    { attrs: { _i: 130 } },
                                    [
                                      a("v-uni-image", {
                                        staticStyle: {
                                          width: "64rpx",
                                          height: "64rpx",
                                        },
                                        attrs: {
                                          mode: "scaleToFill",
                                          src: "/static/bms/icon/temp.png",
                                          _i: 131,
                                        },
                                      }),
                                    ],
                                    1,
                                  ),
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(132, "sc"),
                                      attrs: { _i: 132 },
                                    },
                                    [
                                      a("uni-view", { attrs: { _i: 133 } }, [
                                        t._v(t._$g(133, "t0-0") + "\u2103"),
                                      ]),
                                      a("uni-view", { attrs: { _i: 134 } }, [
                                        t._v(t._$g(134, "t0-0")),
                                      ]),
                                    ],
                                    1,
                                  ),
                                ],
                                1,
                              ),
                              a(
                                "uni-view",
                                {
                                  staticClass: t._$g(135, "sc"),
                                  attrs: { _i: 135 },
                                },
                                [
                                  a(
                                    "uni-view",
                                    { attrs: { _i: 136 } },
                                    [
                                      a("v-uni-image", {
                                        staticStyle: {
                                          width: "64rpx",
                                          height: "64rpx",
                                        },
                                        attrs: {
                                          mode: "scaleToFill",
                                          src: "/static/bms/icon/temp.png",
                                          _i: 137,
                                        },
                                      }),
                                    ],
                                    1,
                                  ),
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(138, "sc"),
                                      attrs: { _i: 138 },
                                    },
                                    [
                                      a("uni-view", { attrs: { _i: 139 } }, [
                                        t._v(t._$g(139, "t0-0") + "\u2103"),
                                      ]),
                                      a("uni-view", { attrs: { _i: 140 } }, [
                                        t._v(t._$g(140, "t0-0")),
                                      ]),
                                    ],
                                    1,
                                  ),
                                ],
                                1,
                              ),
                            ],
                            1,
                          ),
                          a(
                            "uni-view",
                            {
                              staticClass: t._$g(141, "sc"),
                              attrs: { _i: 141 },
                            },
                            [
                              a(
                                "uni-view",
                                {
                                  staticClass: t._$g(142, "sc"),
                                  attrs: { _i: 142 },
                                },
                                [
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(143, "sc"),
                                      attrs: { _i: 143 },
                                    },
                                    [
                                      a(
                                        "uni-view",
                                        { attrs: { _i: 144 } },
                                        [
                                          a("v-uni-image", {
                                            staticStyle: {
                                              width: "70rpx",
                                              height: "70rpx",
                                            },
                                            attrs: {
                                              mode: "scaleToFill",
                                              src: "/static/bms/icon/yacha.png",
                                              _i: 145,
                                            },
                                          }),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(146, "sc"),
                                          attrs: { _i: 146 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 147 } },
                                            [t._v(t._$g(147, "t0-0"))],
                                          ),
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 148 } },
                                            [t._v(t._$g(148, "t0-0"))],
                                          ),
                                        ],
                                        1,
                                      ),
                                    ],
                                    1,
                                  ),
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(149, "sc"),
                                      attrs: { _i: 149 },
                                    },
                                    [
                                      a(
                                        "uni-view",
                                        { attrs: { _i: 150 } },
                                        [
                                          a("v-uni-image", {
                                            staticStyle: {
                                              width: "64rpx",
                                              height: "64rpx",
                                            },
                                            attrs: {
                                              mode: "scaleToFill",
                                              src: "/static/bms/icon/max.png",
                                              _i: 151,
                                            },
                                          }),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(152, "sc"),
                                          attrs: { _i: 152 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 153 } },
                                            [t._v(t._$g(153, "t0-0"))],
                                          ),
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 154 } },
                                            [t._v(t._$g(154, "t0-0"))],
                                          ),
                                        ],
                                        1,
                                      ),
                                    ],
                                    1,
                                  ),
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(155, "sc"),
                                      attrs: { _i: 155 },
                                    },
                                    [
                                      a(
                                        "uni-view",
                                        { attrs: { _i: 156 } },
                                        [
                                          a("v-uni-image", {
                                            staticStyle: {
                                              width: "64rpx",
                                              height: "64rpx",
                                            },
                                            attrs: {
                                              mode: "scaleToFill",
                                              src: "/static/bms/icon/min.png",
                                              _i: 157,
                                            },
                                          }),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(158, "sc"),
                                          attrs: { _i: 158 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 159 } },
                                            [t._v(t._$g(159, "t0-0"))],
                                          ),
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 160 } },
                                            [t._v(t._$g(160, "t0-0"))],
                                          ),
                                        ],
                                        1,
                                      ),
                                    ],
                                    1,
                                  ),
                                ],
                                1,
                              ),
                              a(
                                "uni-view",
                                {
                                  staticClass: t._$g(161, "sc"),
                                  attrs: { _i: 161 },
                                },
                                [
                                  t._$g(162, "i")
                                    ? a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(162, "sc"),
                                          attrs: { _i: 162 },
                                        },
                                        [
                                          t._$g(163, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(163, "sc"),
                                                  attrs: { _i: 163 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        164,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 164 },
                                                    },
                                                    [
                                                      t._$g(165, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 165,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 166,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(167, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 167,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 168,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 169,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 170,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 171 } },
                                                        [t._v("[1]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 172 } },
                                                    [
                                                      t._v(
                                                        t._$g(172, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(173, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(173, "sc"),
                                                  attrs: { _i: 173 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        174,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 174 },
                                                    },
                                                    [
                                                      t._$g(175, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 175,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 176,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(177, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 177,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 178,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 179,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 180,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 181 } },
                                                        [t._v("[2]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 182 } },
                                                    [
                                                      t._v(
                                                        t._$g(182, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(183, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(183, "sc"),
                                                  attrs: { _i: 183 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        184,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 184 },
                                                    },
                                                    [
                                                      t._$g(185, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 185,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 186,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(187, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 187,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 188,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 189,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 190,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 191 } },
                                                        [t._v("[3]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 192 } },
                                                    [
                                                      t._v(
                                                        t._$g(192, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(193, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(193, "sc"),
                                                  attrs: { _i: 193 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        194,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 194 },
                                                    },
                                                    [
                                                      t._$g(195, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 195,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 196,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(197, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 197,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 198,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 199,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 200,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 201 } },
                                                        [t._v("[4]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 202 } },
                                                    [
                                                      t._v(
                                                        t._$g(202, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                        ],
                                        1,
                                      )
                                    : t._e(),
                                  t._$g(203, "i")
                                    ? a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(203, "sc"),
                                          attrs: { _i: 203 },
                                        },
                                        [
                                          t._$g(204, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(204, "sc"),
                                                  attrs: { _i: 204 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        205,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 205 },
                                                    },
                                                    [
                                                      t._$g(206, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 206,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 207,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(208, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 208,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 209,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 210,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 211,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 212 } },
                                                        [t._v("[5]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 213 } },
                                                    [
                                                      t._v(
                                                        t._$g(213, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(214, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(214, "sc"),
                                                  attrs: { _i: 214 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        215,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 215 },
                                                    },
                                                    [
                                                      t._$g(216, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 216,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 217,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(218, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 218,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 219,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 220,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 221,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 222 } },
                                                        [t._v("[6]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 223 } },
                                                    [
                                                      t._v(
                                                        t._$g(223, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(224, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(224, "sc"),
                                                  attrs: { _i: 224 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        225,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 225 },
                                                    },
                                                    [
                                                      t._$g(226, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 226,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 227,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(228, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 228,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 229,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 230,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 231,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 232 } },
                                                        [t._v("[7]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 233 } },
                                                    [
                                                      t._v(
                                                        t._$g(233, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(234, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(234, "sc"),
                                                  attrs: { _i: 234 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        235,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 235 },
                                                    },
                                                    [
                                                      t._$g(236, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 236,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 237,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(238, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 238,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 239,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 240,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 241,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 242 } },
                                                        [t._v("[8]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 243 } },
                                                    [
                                                      t._v(
                                                        t._$g(243, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                        ],
                                        1,
                                      )
                                    : t._e(),
                                  t._$g(244, "i")
                                    ? a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(244, "sc"),
                                          attrs: { _i: 244 },
                                        },
                                        [
                                          t._$g(245, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(245, "sc"),
                                                  attrs: { _i: 245 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        246,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 246 },
                                                    },
                                                    [
                                                      t._$g(247, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 247,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 248,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(249, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 249,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 250,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 251,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 252,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 253 } },
                                                        [t._v("[9]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 254 } },
                                                    [
                                                      t._v(
                                                        t._$g(254, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(255, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(255, "sc"),
                                                  attrs: { _i: 255 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        256,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 256 },
                                                    },
                                                    [
                                                      t._$g(257, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 257,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 258,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(259, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 259,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 260,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 261,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 262,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 263 } },
                                                        [t._v("[10]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 264 } },
                                                    [
                                                      t._v(
                                                        t._$g(264, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(265, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(265, "sc"),
                                                  attrs: { _i: 265 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        266,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 266 },
                                                    },
                                                    [
                                                      t._$g(267, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 267,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 268,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(269, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 269,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 270,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 271,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 272,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 273 } },
                                                        [t._v("[11]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 274 } },
                                                    [
                                                      t._v(
                                                        t._$g(274, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(275, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(275, "sc"),
                                                  attrs: { _i: 275 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        276,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 276 },
                                                    },
                                                    [
                                                      t._$g(277, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 277,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 278,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(279, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 279,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 280,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 281,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 282,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 283 } },
                                                        [t._v("[12]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 284 } },
                                                    [
                                                      t._v(
                                                        t._$g(284, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                        ],
                                        1,
                                      )
                                    : t._e(),
                                  t._$g(285, "i")
                                    ? a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(285, "sc"),
                                          attrs: { _i: 285 },
                                        },
                                        [
                                          t._$g(286, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(286, "sc"),
                                                  attrs: { _i: 286 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        287,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 287 },
                                                    },
                                                    [
                                                      t._$g(288, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 288,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 289,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(290, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 290,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 291,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 292,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 293,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 294 } },
                                                        [t._v("[13]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 295 } },
                                                    [
                                                      t._v(
                                                        t._$g(295, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(296, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(296, "sc"),
                                                  attrs: { _i: 296 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        297,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 297 },
                                                    },
                                                    [
                                                      t._$g(298, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 298,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 299,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(300, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 300,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 301,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 302,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 303,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 304 } },
                                                        [t._v("[14]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 305 } },
                                                    [
                                                      t._v(
                                                        t._$g(305, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(306, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(306, "sc"),
                                                  attrs: { _i: 306 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        307,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 307 },
                                                    },
                                                    [
                                                      t._$g(308, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 308,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 309,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(310, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 310,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 311,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 312,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 313,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 314 } },
                                                        [t._v("[15]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 315 } },
                                                    [
                                                      t._v(
                                                        t._$g(315, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(316, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(316, "sc"),
                                                  attrs: { _i: 316 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        317,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 317 },
                                                    },
                                                    [
                                                      t._$g(318, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 318,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 319,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(320, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 320,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 321,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 322,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 323,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 324 } },
                                                        [t._v("[16]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 325 } },
                                                    [
                                                      t._v(
                                                        t._$g(325, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                        ],
                                        1,
                                      )
                                    : t._e(),
                                  t._$g(326, "i")
                                    ? a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(326, "sc"),
                                          attrs: { _i: 326 },
                                        },
                                        [
                                          t._$g(327, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(327, "sc"),
                                                  attrs: { _i: 327 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        328,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 328 },
                                                    },
                                                    [
                                                      t._$g(329, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 329,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 330,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(331, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 331,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 332,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 333,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 334,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 335 } },
                                                        [t._v("[17]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 336 } },
                                                    [
                                                      t._v(
                                                        t._$g(336, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(337, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(337, "sc"),
                                                  attrs: { _i: 337 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        338,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 338 },
                                                    },
                                                    [
                                                      t._$g(339, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 339,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 340,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(341, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 341,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 342,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 343,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 344,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 345 } },
                                                        [t._v("[18]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 346 } },
                                                    [
                                                      t._v(
                                                        t._$g(346, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(347, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(347, "sc"),
                                                  attrs: { _i: 347 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        348,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 348 },
                                                    },
                                                    [
                                                      t._$g(349, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 349,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 350,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(351, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 351,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 352,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 353,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 354,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 355 } },
                                                        [t._v("[19]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 356 } },
                                                    [
                                                      t._v(
                                                        t._$g(356, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(357, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(357, "sc"),
                                                  attrs: { _i: 357 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        358,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 358 },
                                                    },
                                                    [
                                                      t._$g(359, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 359,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 360,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(361, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 361,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 362,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 363,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 364,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 365 } },
                                                        [t._v("[20]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 366 } },
                                                    [
                                                      t._v(
                                                        t._$g(366, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                        ],
                                        1,
                                      )
                                    : t._e(),
                                  t._$g(367, "i")
                                    ? a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(367, "sc"),
                                          attrs: { _i: 367 },
                                        },
                                        [
                                          t._$g(368, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(368, "sc"),
                                                  attrs: { _i: 368 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        369,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 369 },
                                                    },
                                                    [
                                                      t._$g(370, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 370,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 371,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(372, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 372,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 373,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 374,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 375,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 376 } },
                                                        [t._v("[21]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 377 } },
                                                    [
                                                      t._v(
                                                        t._$g(377, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(378, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(378, "sc"),
                                                  attrs: { _i: 378 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        379,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 379 },
                                                    },
                                                    [
                                                      t._$g(380, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 380,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 381,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(382, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 382,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 383,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 384,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 385,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 386 } },
                                                        [t._v("[22]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 387 } },
                                                    [
                                                      t._v(
                                                        t._$g(387, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(388, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(388, "sc"),
                                                  attrs: { _i: 388 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        389,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 389 },
                                                    },
                                                    [
                                                      t._$g(390, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 390,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 391,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(392, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 392,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 393,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 394,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 395,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 396 } },
                                                        [t._v("[23]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 397 } },
                                                    [
                                                      t._v(
                                                        t._$g(397, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(398, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(398, "sc"),
                                                  attrs: { _i: 398 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        399,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 399 },
                                                    },
                                                    [
                                                      t._$g(400, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 400,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 401,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(402, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 402,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 403,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 404,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 405,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 406 } },
                                                        [t._v("[24]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 407 } },
                                                    [
                                                      t._v(
                                                        t._$g(407, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                        ],
                                        1,
                                      )
                                    : t._e(),
                                  t._$g(408, "i")
                                    ? a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(408, "sc"),
                                          attrs: { _i: 408 },
                                        },
                                        [
                                          t._$g(409, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(409, "sc"),
                                                  attrs: { _i: 409 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        410,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 410 },
                                                    },
                                                    [
                                                      t._$g(411, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 411,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 412,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(413, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 413,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 414,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 415,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 416,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 417 } },
                                                        [t._v("[25]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 418 } },
                                                    [
                                                      t._v(
                                                        t._$g(418, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(419, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(419, "sc"),
                                                  attrs: { _i: 419 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        420,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 420 },
                                                    },
                                                    [
                                                      t._$g(421, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 421,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 422,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(423, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 423,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 424,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 425,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 426,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 427 } },
                                                        [t._v("[26]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 428 } },
                                                    [
                                                      t._v(
                                                        t._$g(428, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(429, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(429, "sc"),
                                                  attrs: { _i: 429 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        430,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 430 },
                                                    },
                                                    [
                                                      t._$g(431, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 431,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 432,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(433, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 433,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 434,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 435,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 436,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 437 } },
                                                        [t._v("[27]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 438 } },
                                                    [
                                                      t._v(
                                                        t._$g(438, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(439, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(439, "sc"),
                                                  attrs: { _i: 439 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        440,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 440 },
                                                    },
                                                    [
                                                      t._$g(441, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 441,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 442,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(443, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 443,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 444,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 445,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 446,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 447 } },
                                                        [t._v("[28]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 448 } },
                                                    [
                                                      t._v(
                                                        t._$g(448, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                        ],
                                        1,
                                      )
                                    : t._e(),
                                  t._$g(449, "i")
                                    ? a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(449, "sc"),
                                          attrs: { _i: 449 },
                                        },
                                        [
                                          t._$g(450, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(450, "sc"),
                                                  attrs: { _i: 450 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        451,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 451 },
                                                    },
                                                    [
                                                      t._$g(452, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 452,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 453,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(454, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 454,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 455,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 456,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 457,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 458 } },
                                                        [t._v("[29]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 459 } },
                                                    [
                                                      t._v(
                                                        t._$g(459, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(460, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(460, "sc"),
                                                  attrs: { _i: 460 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        461,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 461 },
                                                    },
                                                    [
                                                      t._$g(462, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 462,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 463,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(464, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 464,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 465,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 466,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 467,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 468 } },
                                                        [t._v("[30]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 469 } },
                                                    [
                                                      t._v(
                                                        t._$g(469, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(470, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(470, "sc"),
                                                  attrs: { _i: 470 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        471,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 471 },
                                                    },
                                                    [
                                                      t._$g(472, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 472,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 473,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(474, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 474,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 475,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 476,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 477,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 478 } },
                                                        [t._v("[31]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 479 } },
                                                    [
                                                      t._v(
                                                        t._$g(479, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                          t._$g(480, "i")
                                            ? a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(480, "sc"),
                                                  attrs: { _i: 480 },
                                                },
                                                [
                                                  a(
                                                    "uni-view",
                                                    {
                                                      staticClass: t._$g(
                                                        481,
                                                        "sc",
                                                      ),
                                                      attrs: { _i: 481 },
                                                    },
                                                    [
                                                      t._$g(482, "i")
                                                        ? a(
                                                            "uni-view",
                                                            {
                                                              attrs: {
                                                                _i: 482,
                                                              },
                                                            },
                                                            [
                                                              a("v-uni-image", {
                                                                staticStyle: {
                                                                  width:
                                                                    "64rpx",
                                                                  height:
                                                                    "64rpx",
                                                                },
                                                                attrs: {
                                                                  mode: "scaleToFill",
                                                                  src: "/static/bms/icon/cellred.png",
                                                                  _i: 483,
                                                                },
                                                              }),
                                                            ],
                                                            1,
                                                          )
                                                        : t._$g(484, "e")
                                                          ? a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 484,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellblue.png",
                                                                      _i: 485,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            )
                                                          : a(
                                                              "uni-view",
                                                              {
                                                                attrs: {
                                                                  _i: 486,
                                                                },
                                                              },
                                                              [
                                                                a(
                                                                  "v-uni-image",
                                                                  {
                                                                    staticStyle:
                                                                      {
                                                                        width:
                                                                          "64rpx",
                                                                        height:
                                                                          "64rpx",
                                                                      },
                                                                    attrs: {
                                                                      mode: "scaleToFill",
                                                                      src: "/static/bms/icon/cellgreen.png",
                                                                      _i: 487,
                                                                    },
                                                                  },
                                                                ),
                                                              ],
                                                              1,
                                                            ),
                                                      a(
                                                        "uni-view",
                                                        { attrs: { _i: 488 } },
                                                        [t._v("[32]")],
                                                      ),
                                                    ],
                                                    1,
                                                  ),
                                                  a(
                                                    "uni-view",
                                                    { attrs: { _i: 489 } },
                                                    [
                                                      t._v(
                                                        t._$g(489, "t0-0") +
                                                          "V",
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                1,
                                              )
                                            : t._e(),
                                        ],
                                        1,
                                      )
                                    : t._e(),
                                ],
                                1,
                              ),
                            ],
                            1,
                          ),
                          a(
                            "uni-view",
                            {
                              staticClass: t._$g(490, "sc"),
                              attrs: { _i: 490 },
                            },
                            [
                              a(
                                "uni-view",
                                {
                                  staticClass: t._$g(491, "sc"),
                                  attrs: { _i: 491 },
                                },
                                [t._v(t._$g(491, "t0-0"))],
                              ),
                              a(
                                "uni-view",
                                {
                                  staticClass: t._$g(492, "sc"),
                                  attrs: { _i: 492 },
                                },
                                t._l(t._$g(493, "f"), function (e, i, r, n) {
                                  return a(
                                    "uni-view",
                                    {
                                      key: e,
                                      staticClass: t._$g("493-" + n, "sc"),
                                      attrs: { _i: "493-" + n },
                                    },
                                    [t._v(t._$g("493-" + n, "t0-0"))],
                                  );
                                }),
                                1,
                              ),
                            ],
                            1,
                          ),
                          t._$g(494, "i")
                            ? a(
                                "uni-view",
                                {
                                  staticClass: t._$g(494, "sc"),
                                  class: t._$g(494, "c"),
                                  attrs: { _i: 494 },
                                  on: {
                                    click: function (e) {
                                      return t.$handleViewEvent(e);
                                    },
                                  },
                                },
                                [
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(495, "sc"),
                                      staticStyle: {
                                        width: "100%",
                                        "justify-content": "center",
                                      },
                                      attrs: { _i: 495 },
                                    },
                                    [
                                      a(
                                        "uni-view",
                                        { attrs: { _i: 496 } },
                                        [
                                          a("v-uni-image", {
                                            staticStyle: {
                                              width: "44rpx",
                                              height: "44rpx",
                                            },
                                            attrs: {
                                              mode: "scaleToFill",
                                              src: "/static/bms/icon/jiesuo.png",
                                              _i: 497,
                                            },
                                          }),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(498, "sc"),
                                          attrs: { _i: 498 },
                                        },
                                        [t._v(t._$g(498, "t0-0"))],
                                      ),
                                      a(
                                        "v-uni-button",
                                        {
                                          staticClass: t._$g(499, "sc"),
                                          staticStyle: {
                                            width: "200rpx",
                                            height: "50rpx",
                                            margin: "0 0 0 20rpx",
                                          },
                                          attrs: { type: "primary", _i: 499 },
                                          on: {
                                            click: function (e) {
                                              return t.$handleViewEvent(e);
                                            },
                                          },
                                        },
                                        [t._v(t._$g(499, "t0-0"))],
                                      ),
                                    ],
                                    1,
                                  ),
                                ],
                                1,
                              )
                            : t._e(),
                        ],
                        1,
                      )
                    : t._e(),
                  t._$g(500, "i")
                    ? a(
                        "uni-view",
                        { staticClass: t._$g(500, "sc"), attrs: { _i: 500 } },
                        [
                          a(
                            "uni-view",
                            {
                              staticClass: t._$g(501, "sc"),
                              attrs: { _i: 501 },
                            },
                            [
                              a(
                                "uni-view",
                                {
                                  staticClass: t._$g(502, "sc"),
                                  attrs: { _i: 502 },
                                },
                                [t._v(t._$g(502, "t0-0"))],
                              ),
                              a(
                                "uni-view",
                                {
                                  staticClass: t._$g(503, "sc"),
                                  attrs: { _i: 503 },
                                },
                                [
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(504, "sc"),
                                      attrs: { _i: 504 },
                                    },
                                    [
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(505, "sc"),
                                          attrs: { _i: 505 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 506 } },
                                            [
                                              a("v-uni-image", {
                                                staticStyle: {
                                                  width: "30rpx",
                                                  height: "30rpx",
                                                },
                                                attrs: {
                                                  mode: "scaleToFill",
                                                  src: "/static/bms/icon/setting.png",
                                                  _i: 507,
                                                },
                                              }),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(508, "sc"),
                                              staticStyle: { color: "#da5544" },
                                              attrs: { _i: 508 },
                                            },
                                            [t._v(t._$g(508, "t0-0"))],
                                          ),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(509, "sc"),
                                          class: t._$g(509, "c"),
                                          attrs: { _i: 509 },
                                          on: {
                                            click: function (e) {
                                              return t.$handleViewEvent(e);
                                            },
                                          },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 510 } },
                                            [
                                              a("v-uni-image", {
                                                staticStyle: {
                                                  width: "30rpx",
                                                  height: "30rpx",
                                                },
                                                attrs: {
                                                  mode: "scaleToFill",
                                                  src: "/static/bms/icon/setting.png",
                                                  _i: 511,
                                                },
                                              }),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(512, "sc"),
                                              attrs: { _i: 512 },
                                            },
                                            [t._v(t._$g(512, "t0-0"))],
                                          ),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(513, "sc"),
                                          attrs: { _i: 513 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 514 } },
                                            [
                                              a("v-uni-image", {
                                                staticStyle: {
                                                  width: "30rpx",
                                                  height: "30rpx",
                                                },
                                                attrs: {
                                                  mode: "scaleToFill",
                                                  src: "/static/bms/icon/setting.png",
                                                  _i: 515,
                                                },
                                              }),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(516, "sc"),
                                              attrs: { _i: 516 },
                                            },
                                            [t._v(t._$g(516, "t0-0"))],
                                          ),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(517, "sc"),
                                          attrs: { _i: 517 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 518 } },
                                            [
                                              a("v-uni-image", {
                                                staticStyle: {
                                                  width: "30rpx",
                                                  height: "30rpx",
                                                },
                                                attrs: {
                                                  mode: "scaleToFill",
                                                  src: "/static/bms/icon/setting.png",
                                                  _i: 519,
                                                },
                                              }),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(520, "sc"),
                                              attrs: { _i: 520 },
                                            },
                                            [t._v(t._$g(520, "t0-0"))],
                                          ),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(521, "sc"),
                                          attrs: { _i: 521 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 522 } },
                                            [
                                              a("v-uni-image", {
                                                staticStyle: {
                                                  width: "30rpx",
                                                  height: "30rpx",
                                                },
                                                attrs: {
                                                  mode: "scaleToFill",
                                                  src: "/static/bms/icon/setting.png",
                                                  _i: 523,
                                                },
                                              }),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(524, "sc"),
                                              attrs: { _i: 524 },
                                            },
                                            [t._v(t._$g(524, "t0-0"))],
                                          ),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(525, "sc"),
                                          class: t._$g(525, "c"),
                                          attrs: { _i: 525 },
                                          on: {
                                            click: function (e) {
                                              return t.$handleViewEvent(e);
                                            },
                                          },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 526 } },
                                            [
                                              a("v-uni-image", {
                                                staticStyle: {
                                                  width: "30rpx",
                                                  height: "30rpx",
                                                },
                                                attrs: {
                                                  mode: "scaleToFill",
                                                  src: "/static/bms/icon/setting.png",
                                                  _i: 527,
                                                },
                                              }),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(528, "sc"),
                                              attrs: { _i: 528 },
                                            },
                                            [t._v(t._$g(528, "t0-0"))],
                                          ),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(529, "sc"),
                                          attrs: { _i: 529 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 530 } },
                                            [
                                              a("v-uni-image", {
                                                staticStyle: {
                                                  width: "30rpx",
                                                  height: "30rpx",
                                                },
                                                attrs: {
                                                  mode: "scaleToFill",
                                                  src: "/static/bms/icon/setting.png",
                                                  _i: 531,
                                                },
                                              }),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(532, "sc"),
                                              attrs: { _i: 532 },
                                            },
                                            [t._v(t._$g(532, "t0-0"))],
                                          ),
                                        ],
                                        1,
                                      ),
                                    ],
                                    1,
                                  ),
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(533, "sc"),
                                      attrs: { _i: 533 },
                                    },
                                    [
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(534, "sc"),
                                          attrs: { _i: 534 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(535, "sc"),
                                              attrs: { _i: 535 },
                                            },
                                            [t._v(t._$g(535, "t0-0"))],
                                          ),
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 536 } },
                                            [
                                              a("v-uni-image", {
                                                staticStyle: {
                                                  width: "32rpx",
                                                  height: "32rpx",
                                                },
                                                attrs: {
                                                  mode: "scaleToFill",
                                                  src: "/static/bms/icon/bianji.png",
                                                  _i: 537,
                                                },
                                                on: {
                                                  click: function (e) {
                                                    return t.$handleViewEvent(
                                                      e,
                                                    );
                                                  },
                                                },
                                              }),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-popup",
                                            {
                                              ref: "Bms_Set_BT_NAME",
                                              attrs: { _i: 538 },
                                            },
                                            [
                                              a("uni-popup-dialog", {
                                                attrs: { _i: 539 },
                                                on: {
                                                  confirm: function (e) {
                                                    return t.$handleViewEvent(
                                                      e,
                                                    );
                                                  },
                                                },
                                              }),
                                            ],
                                            1,
                                          ),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(540, "sc"),
                                          class: t._$g(540, "c"),
                                          attrs: { _i: 540 },
                                          on: {
                                            click: function (e) {
                                              return t.$handleViewEvent(e);
                                            },
                                          },
                                        },
                                        [
                                          a("uni-view", {
                                            staticClass: t._$g(541, "sc"),
                                            attrs: { _i: 541 },
                                          }),
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 542 } },
                                            [
                                              a("v-uni-switch", {
                                                staticStyle: {
                                                  transform: "scale(0.7)",
                                                },
                                                attrs: {
                                                  checked: t._$g(
                                                    543,
                                                    "a-checked",
                                                  ),
                                                  color: "#0cc18e",
                                                  _i: 543,
                                                },
                                                on: {
                                                  change: function (e) {
                                                    return t.$handleViewEvent(
                                                      e,
                                                    );
                                                  },
                                                },
                                              }),
                                            ],
                                            1,
                                          ),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(544, "sc"),
                                          attrs: { _i: 544 },
                                        },
                                        [
                                          a("uni-view", {
                                            staticClass: t._$g(545, "sc"),
                                            attrs: { _i: 545 },
                                          }),
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 546 } },
                                            [
                                              t._v(
                                                "Version " + t._$g(546, "t0-0"),
                                              ),
                                            ],
                                          ),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(547, "sc"),
                                          attrs: { _i: 547 },
                                        },
                                        [
                                          a("uni-view", {
                                            staticClass: t._$g(548, "sc"),
                                            attrs: { _i: 548 },
                                          }),
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 549 } },
                                            [
                                              t._v(
                                                "Version " + t._$g(549, "t0-0"),
                                              ),
                                            ],
                                          ),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(550, "sc"),
                                          attrs: { _i: 550 },
                                        },
                                        [
                                          a("uni-view", {
                                            staticClass: t._$g(551, "sc"),
                                            attrs: { _i: 551 },
                                          }),
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 552 } },
                                            [t._v(t._$g(552, "t0-0"))],
                                          ),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(553, "sc"),
                                          class: t._$g(553, "c"),
                                          attrs: { _i: 553 },
                                          on: {
                                            click: function (e) {
                                              return t.$handleViewEvent(e);
                                            },
                                          },
                                        },
                                        [
                                          a("uni-view", {
                                            staticClass: t._$g(554, "sc"),
                                            attrs: { _i: 554 },
                                          }),
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 555 } },
                                            [
                                              a(
                                                "v-uni-button",
                                                {
                                                  staticClass: t._$g(556, "sc"),
                                                  attrs: {
                                                    type: "default",
                                                    size: "mini",
                                                    disabled: t._$g(
                                                      556,
                                                      "a-disabled",
                                                    ),
                                                    _i: 556,
                                                  },
                                                  on: {
                                                    click: function (e) {
                                                      return t.$handleViewEvent(
                                                        e,
                                                      );
                                                    },
                                                  },
                                                },
                                                [t._v(t._$g(556, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(557, "sc"),
                                          attrs: { _i: 557 },
                                        },
                                        [
                                          a("uni-view", {
                                            staticClass: t._$g(558, "sc"),
                                            attrs: { _i: 558 },
                                          }),
                                          a(
                                            "uni-view",
                                            { attrs: { _i: 559 } },
                                            [
                                              a(
                                                "v-uni-button",
                                                {
                                                  staticClass: t._$g(560, "sc"),
                                                  attrs: {
                                                    type: "default",
                                                    size: "mini",
                                                    _i: 560,
                                                  },
                                                  on: {
                                                    click: function (e) {
                                                      return t.$handleViewEvent(
                                                        e,
                                                      );
                                                    },
                                                  },
                                                },
                                                [t._v(t._$g(560, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                        ],
                                        1,
                                      ),
                                    ],
                                    1,
                                  ),
                                ],
                                1,
                              ),
                            ],
                            1,
                          ),
                          t._$g(561, "i")
                            ? a(
                                "uni-view",
                                {
                                  staticClass: t._$g(561, "sc"),
                                  class: t._$g(561, "c"),
                                  attrs: { _i: 561 },
                                  on: {
                                    click: function (e) {
                                      return t.$handleViewEvent(e);
                                    },
                                  },
                                },
                                [
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(562, "sc"),
                                      attrs: { _i: 562 },
                                    },
                                    [t._v(t._$g(562, "t0-0"))],
                                  ),
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(563, "sc"),
                                      attrs: { _i: 563 },
                                    },
                                    [
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(564, "sc"),
                                          attrs: { _i: 564 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(565, "sc"),
                                              attrs: { _i: 565 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 566 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "30rpx",
                                                      height: "30rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/setting.png",
                                                      _i: 567,
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(568, "sc"),
                                                  attrs: { _i: 568 },
                                                },
                                                [t._v(t._$g(568, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(569, "sc"),
                                              attrs: { _i: 569 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 570 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "30rpx",
                                                      height: "30rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/setting.png",
                                                      _i: 571,
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(572, "sc"),
                                                  attrs: { _i: 572 },
                                                },
                                                [t._v(t._$g(572, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(573, "sc"),
                                              attrs: { _i: 573 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 574 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "30rpx",
                                                      height: "30rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/setting.png",
                                                      _i: 575,
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(576, "sc"),
                                                  attrs: { _i: 576 },
                                                },
                                                [t._v(t._$g(576, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(577, "sc"),
                                              attrs: { _i: 577 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 578 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "30rpx",
                                                      height: "30rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/setting.png",
                                                      _i: 579,
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(580, "sc"),
                                                  attrs: { _i: 580 },
                                                },
                                                [t._v(t._$g(580, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(581, "sc"),
                                          attrs: { _i: 581 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(582, "sc"),
                                              attrs: { _i: 582 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(583, "sc"),
                                                  attrs: { _i: 583 },
                                                },
                                                [
                                                  t._v(
                                                    t._$g(583, "t0-0") + " AH",
                                                  ),
                                                ],
                                              ),
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 584 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/bianji.png",
                                                      _i: 585,
                                                    },
                                                    on: {
                                                      click: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-popup",
                                                {
                                                  ref: "Bms_Set_DesignCapacity",
                                                  attrs: { _i: 586 },
                                                },
                                                [
                                                  a("uni-popup-dialog", {
                                                    attrs: { _i: 587 },
                                                    on: {
                                                      confirm: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(588, "sc"),
                                              attrs: { _i: 588 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(589, "sc"),
                                                  attrs: { _i: 589 },
                                                },
                                                [
                                                  t._v(
                                                    t._$g(589, "t0-0") + " AH",
                                                  ),
                                                ],
                                              ),
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 590 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/bianji.png",
                                                      _i: 591,
                                                    },
                                                    on: {
                                                      click: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-popup",
                                                {
                                                  ref: "Bms_Set_CurrentCapacity",
                                                  attrs: { _i: 592 },
                                                },
                                                [
                                                  a("uni-popup-dialog", {
                                                    attrs: { _i: 593 },
                                                    on: {
                                                      confirm: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(594, "sc"),
                                              attrs: { _i: 594 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(595, "sc"),
                                                  attrs: { _i: 595 },
                                                },
                                                [t._v(t._$g(595, "t0-0"))],
                                              ),
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 596 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/bianji.png",
                                                      _i: 597,
                                                    },
                                                    on: {
                                                      click: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-popup",
                                                {
                                                  ref: "Bms_Set_BT_ID",
                                                  attrs: { _i: 598 },
                                                },
                                                [
                                                  a("uni-popup-dialog", {
                                                    attrs: { _i: 599 },
                                                    on: {
                                                      confirm: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(600, "sc"),
                                              attrs: { _i: 600 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(601, "sc"),
                                                  attrs: { _i: 601 },
                                                },
                                                [
                                                  t._v(
                                                    t._$g(601, "t0-0") +
                                                      t._$g(601, "t0-1"),
                                                  ),
                                                ],
                                              ),
                                              a(
                                                "v-uni-picker",
                                                {
                                                  attrs: {
                                                    value: t._$g(
                                                      602,
                                                      "a-value",
                                                    ),
                                                    range: t._$g(
                                                      602,
                                                      "a-range",
                                                    ),
                                                    mode: "multiSelector",
                                                    _i: 602,
                                                  },
                                                  on: {
                                                    change: function (e) {
                                                      return t.$handleViewEvent(
                                                        e,
                                                      );
                                                    },
                                                    columnchange: function (e) {
                                                      return t.$handleViewEvent(
                                                        e,
                                                      );
                                                    },
                                                  },
                                                },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/bianji.png",
                                                      _i: 603,
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                            ],
                                            1,
                                          ),
                                        ],
                                        1,
                                      ),
                                    ],
                                    1,
                                  ),
                                ],
                                1,
                              )
                            : t._e(),
                          t._$g(604, "i")
                            ? a(
                                "uni-view",
                                {
                                  staticClass: t._$g(604, "sc"),
                                  class: t._$g(604, "c"),
                                  attrs: { _i: 604 },
                                  on: {
                                    click: function (e) {
                                      return t.$handleViewEvent(e);
                                    },
                                  },
                                },
                                [
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(605, "sc"),
                                      attrs: { _i: 605 },
                                    },
                                    [t._v(t._$g(605, "t0-0"))],
                                  ),
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(606, "sc"),
                                      attrs: { _i: 606 },
                                    },
                                    [
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(607, "sc"),
                                          attrs: { _i: 607 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(608, "sc"),
                                              attrs: { _i: 608 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 609 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/setting.png",
                                                      _i: 610,
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(611, "sc"),
                                                  attrs: { _i: 611 },
                                                },
                                                [t._v(t._$g(611, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(612, "sc"),
                                              attrs: { _i: 612 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 613 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/setting.png",
                                                      _i: 614,
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(615, "sc"),
                                                  attrs: { _i: 615 },
                                                },
                                                [t._v(t._$g(615, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(616, "sc"),
                                              attrs: { _i: 616 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 617 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/setting.png",
                                                      _i: 618,
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(619, "sc"),
                                                  attrs: { _i: 619 },
                                                },
                                                [t._v(t._$g(619, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(620, "sc"),
                                              attrs: { _i: 620 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 621 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/setting.png",
                                                      _i: 622,
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(623, "sc"),
                                                  attrs: { _i: 623 },
                                                },
                                                [t._v(t._$g(623, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(624, "sc"),
                                          attrs: { _i: 624 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(625, "sc"),
                                              attrs: { _i: 625 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(626, "sc"),
                                                  attrs: { _i: 626 },
                                                },
                                                [
                                                  t._v(
                                                    t._$g(626, "t0-0") + " A",
                                                  ),
                                                ],
                                              ),
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 627 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/bianji.png",
                                                      _i: 628,
                                                    },
                                                    on: {
                                                      click: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-popup",
                                                {
                                                  ref: "Bms_Set_CHG_Over_Unit_Current",
                                                  attrs: { _i: 629 },
                                                },
                                                [
                                                  a("uni-popup-dialog", {
                                                    attrs: { _i: 630 },
                                                    on: {
                                                      confirm: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(631, "sc"),
                                              attrs: { _i: 631 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(632, "sc"),
                                                  attrs: { _i: 632 },
                                                },
                                                [
                                                  t._v(
                                                    t._$g(632, "t0-0") + " S",
                                                  ),
                                                ],
                                              ),
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 633 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/bianji.png",
                                                      _i: 634,
                                                    },
                                                    on: {
                                                      click: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-popup",
                                                {
                                                  ref: "Bms_CHG_Over_Time_Unit_Current",
                                                  attrs: { _i: 635 },
                                                },
                                                [
                                                  a("uni-popup-dialog", {
                                                    attrs: { _i: 636 },
                                                    on: {
                                                      confirm: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(637, "sc"),
                                              attrs: { _i: 637 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(638, "sc"),
                                                  attrs: { _i: 638 },
                                                },
                                                [
                                                  t._v(
                                                    t._$g(638, "t0-0") + " A",
                                                  ),
                                                ],
                                              ),
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 639 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/bianji.png",
                                                      _i: 640,
                                                    },
                                                    on: {
                                                      click: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-popup",
                                                {
                                                  ref: "Bms_Set_DSG_Over_Unit_Current",
                                                  attrs: { _i: 641 },
                                                },
                                                [
                                                  a("uni-popup-dialog", {
                                                    attrs: { _i: 642 },
                                                    on: {
                                                      confirm: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(643, "sc"),
                                              attrs: { _i: 643 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(644, "sc"),
                                                  attrs: { _i: 644 },
                                                },
                                                [
                                                  t._v(
                                                    t._$g(644, "t0-0") + " S",
                                                  ),
                                                ],
                                              ),
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 645 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/bianji.png",
                                                      _i: 646,
                                                    },
                                                    on: {
                                                      click: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-popup",
                                                {
                                                  ref: "Bms_DSG_Over_Time_Unit_Current",
                                                  attrs: { _i: 647 },
                                                },
                                                [
                                                  a("uni-popup-dialog", {
                                                    attrs: { _i: 648 },
                                                    on: {
                                                      confirm: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                            ],
                                            1,
                                          ),
                                        ],
                                        1,
                                      ),
                                    ],
                                    1,
                                  ),
                                ],
                                1,
                              )
                            : t._e(),
                          t._$g(649, "i")
                            ? a(
                                "uni-view",
                                {
                                  staticClass: t._$g(649, "sc"),
                                  class: t._$g(649, "c"),
                                  attrs: { _i: 649 },
                                  on: {
                                    click: function (e) {
                                      return t.$handleViewEvent(e);
                                    },
                                  },
                                },
                                [
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(650, "sc"),
                                      attrs: { _i: 650 },
                                    },
                                    [t._v(t._$g(650, "t0-0"))],
                                  ),
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(651, "sc"),
                                      attrs: { _i: 651 },
                                    },
                                    [
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(652, "sc"),
                                          attrs: { _i: 652 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(653, "sc"),
                                              attrs: { _i: 653 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 654 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/setting.png",
                                                      _i: 655,
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(656, "sc"),
                                                  attrs: { _i: 656 },
                                                },
                                                [t._v(t._$g(656, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(657, "sc"),
                                              attrs: { _i: 657 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 658 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/setting.png",
                                                      _i: 659,
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(660, "sc"),
                                                  attrs: { _i: 660 },
                                                },
                                                [t._v(t._$g(660, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(661, "sc"),
                                              attrs: { _i: 661 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 662 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/setting.png",
                                                      _i: 663,
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(664, "sc"),
                                                  attrs: { _i: 664 },
                                                },
                                                [t._v(t._$g(664, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(665, "sc"),
                                              attrs: { _i: 665 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 666 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/setting.png",
                                                      _i: 667,
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(668, "sc"),
                                                  attrs: { _i: 668 },
                                                },
                                                [t._v(t._$g(668, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(669, "sc"),
                                              attrs: { _i: 669 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 670 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/setting.png",
                                                      _i: 671,
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(672, "sc"),
                                                  attrs: { _i: 672 },
                                                },
                                                [t._v(t._$g(672, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(673, "sc"),
                                              attrs: { _i: 673 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 674 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/setting.png",
                                                      _i: 675,
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(676, "sc"),
                                                  attrs: { _i: 676 },
                                                },
                                                [t._v(t._$g(676, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(677, "sc"),
                                          attrs: { _i: 677 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(678, "sc"),
                                              attrs: { _i: 678 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(679, "sc"),
                                                  attrs: { _i: 679 },
                                                },
                                                [
                                                  t._v(
                                                    t._$g(679, "t0-0") + " mV",
                                                  ),
                                                ],
                                              ),
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 680 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/bianji.png",
                                                      _i: 681,
                                                    },
                                                    on: {
                                                      click: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-popup",
                                                {
                                                  ref: "Bms_Set_Singer_Over_Unit_Vol",
                                                  attrs: { _i: 682 },
                                                },
                                                [
                                                  a("uni-popup-dialog", {
                                                    attrs: { _i: 683 },
                                                    on: {
                                                      confirm: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(684, "sc"),
                                              attrs: { _i: 684 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(685, "sc"),
                                                  attrs: { _i: 685 },
                                                },
                                                [
                                                  t._v(
                                                    t._$g(685, "t0-0") + " mV",
                                                  ),
                                                ],
                                              ),
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 686 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/bianji.png",
                                                      _i: 687,
                                                    },
                                                    on: {
                                                      click: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-popup",
                                                {
                                                  ref: "Bms_Set_Singer_Recover_Unit_Vol",
                                                  attrs: { _i: 688 },
                                                },
                                                [
                                                  a("uni-popup-dialog", {
                                                    attrs: { _i: 689 },
                                                    on: {
                                                      confirm: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(690, "sc"),
                                              attrs: { _i: 690 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(691, "sc"),
                                                  attrs: { _i: 691 },
                                                },
                                                [
                                                  t._v(
                                                    t._$g(691, "t0-0") + " S",
                                                  ),
                                                ],
                                              ),
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 692 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/bianji.png",
                                                      _i: 693,
                                                    },
                                                    on: {
                                                      click: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-popup",
                                                {
                                                  ref: "Bms_Singer_Over_Time_Unit_Vol",
                                                  attrs: { _i: 694 },
                                                },
                                                [
                                                  a("uni-popup-dialog", {
                                                    attrs: { _i: 695 },
                                                    on: {
                                                      confirm: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(696, "sc"),
                                              attrs: { _i: 696 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(697, "sc"),
                                                  attrs: { _i: 697 },
                                                },
                                                [
                                                  t._v(
                                                    t._$g(697, "t0-0") + " mV",
                                                  ),
                                                ],
                                              ),
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 698 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/bianji.png",
                                                      _i: 699,
                                                    },
                                                    on: {
                                                      click: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-popup",
                                                {
                                                  ref: "Bms_Set_Singer_Under_Unit_Vol",
                                                  attrs: { _i: 700 },
                                                },
                                                [
                                                  a("uni-popup-dialog", {
                                                    attrs: { _i: 701 },
                                                    on: {
                                                      confirm: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(702, "sc"),
                                              attrs: { _i: 702 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(703, "sc"),
                                                  attrs: { _i: 703 },
                                                },
                                                [
                                                  t._v(
                                                    t._$g(703, "t0-0") + " mV",
                                                  ),
                                                ],
                                              ),
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 704 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/bianji.png",
                                                      _i: 705,
                                                    },
                                                    on: {
                                                      click: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-popup",
                                                {
                                                  ref: "Bms_Set_Singer_Under_Recover_Unit_Vol",
                                                  attrs: { _i: 706 },
                                                },
                                                [
                                                  a("uni-popup-dialog", {
                                                    attrs: { _i: 707 },
                                                    on: {
                                                      confirm: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(708, "sc"),
                                              attrs: { _i: 708 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(709, "sc"),
                                                  attrs: { _i: 709 },
                                                },
                                                [
                                                  t._v(
                                                    t._$g(709, "t0-0") + " S",
                                                  ),
                                                ],
                                              ),
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 710 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/bianji.png",
                                                      _i: 711,
                                                    },
                                                    on: {
                                                      click: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-popup",
                                                {
                                                  ref: "Bms_Singer_Under_Time_Unit_Vol",
                                                  attrs: { _i: 712 },
                                                },
                                                [
                                                  a("uni-popup-dialog", {
                                                    attrs: { _i: 713 },
                                                    on: {
                                                      confirm: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                            ],
                                            1,
                                          ),
                                        ],
                                        1,
                                      ),
                                    ],
                                    1,
                                  ),
                                ],
                                1,
                              )
                            : t._e(),
                          t._$g(714, "i")
                            ? a(
                                "uni-view",
                                {
                                  staticClass: t._$g(714, "sc"),
                                  class: t._$g(714, "c"),
                                  attrs: { _i: 714 },
                                  on: {
                                    click: function (e) {
                                      return t.$handleViewEvent(e);
                                    },
                                  },
                                },
                                [
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(715, "sc"),
                                      attrs: { _i: 715 },
                                    },
                                    [t._v(t._$g(715, "t0-0"))],
                                  ),
                                  a(
                                    "uni-view",
                                    {
                                      staticClass: t._$g(716, "sc"),
                                      attrs: { _i: 716 },
                                    },
                                    [
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(717, "sc"),
                                          attrs: { _i: 717 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(718, "sc"),
                                              attrs: { _i: 718 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 719 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/setting.png",
                                                      _i: 720,
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(721, "sc"),
                                                  attrs: { _i: 721 },
                                                },
                                                [t._v(t._$g(721, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(722, "sc"),
                                              attrs: { _i: 722 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 723 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/setting.png",
                                                      _i: 724,
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(725, "sc"),
                                                  attrs: { _i: 725 },
                                                },
                                                [t._v(t._$g(725, "t0-0"))],
                                              ),
                                            ],
                                            1,
                                          ),
                                        ],
                                        1,
                                      ),
                                      a(
                                        "uni-view",
                                        {
                                          staticClass: t._$g(726, "sc"),
                                          attrs: { _i: 726 },
                                        },
                                        [
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(727, "sc"),
                                              attrs: { _i: 727 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(728, "sc"),
                                                  attrs: { _i: 728 },
                                                },
                                                [
                                                  t._v(
                                                    t._$g(728, "t0-0") +
                                                      " \u2103",
                                                  ),
                                                ],
                                              ),
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 729 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/bianji.png",
                                                      _i: 730,
                                                    },
                                                    on: {
                                                      click: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-popup",
                                                {
                                                  ref: "Bms_Set_mosOverTemp",
                                                  attrs: { _i: 731 },
                                                },
                                                [
                                                  a("uni-popup-dialog", {
                                                    attrs: { _i: 732 },
                                                    on: {
                                                      confirm: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                            ],
                                            1,
                                          ),
                                          a(
                                            "uni-view",
                                            {
                                              staticClass: t._$g(733, "sc"),
                                              attrs: { _i: 733 },
                                            },
                                            [
                                              a(
                                                "uni-view",
                                                {
                                                  staticClass: t._$g(734, "sc"),
                                                  attrs: { _i: 734 },
                                                },
                                                [
                                                  t._v(
                                                    t._$g(734, "t0-0") +
                                                      " \u2103",
                                                  ),
                                                ],
                                              ),
                                              a(
                                                "uni-view",
                                                { attrs: { _i: 735 } },
                                                [
                                                  a("v-uni-image", {
                                                    staticStyle: {
                                                      width: "32rpx",
                                                      height: "32rpx",
                                                    },
                                                    attrs: {
                                                      mode: "scaleToFill",
                                                      src: "/static/bms/icon/bianji.png",
                                                      _i: 736,
                                                    },
                                                    on: {
                                                      click: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                              a(
                                                "uni-popup",
                                                {
                                                  ref: "Bms_mosResetTemp",
                                                  attrs: { _i: 737 },
                                                },
                                                [
                                                  a("uni-popup-dialog", {
                                                    attrs: { _i: 738 },
                                                    on: {
                                                      confirm: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  }),
                                                ],
                                                1,
                                              ),
                                            ],
                                            1,
                                          ),
                                        ],
                                        1,
                                      ),
                                    ],
                                    1,
                                  ),
                                ],
                                1,
                              )
                            : t._e(),
                        ],
                        1,
                      )
                    : t._$g(739, "e")
                      ? a(
                          "uni-view",
                          {
                            staticClass: t._$g(739, "sc"),
                            class: t._$g(739, "c"),
                            staticStyle: { background: "none" },
                            attrs: { _i: 739 },
                            on: {
                              click: function (e) {
                                return t.$handleViewEvent(e);
                              },
                            },
                          },
                          [
                            a(
                              "uni-view",
                              {
                                staticClass: t._$g(740, "sc"),
                                attrs: { _i: 740 },
                              },
                              [
                                a(
                                  "uni-view",
                                  {
                                    staticClass: t._$g(741, "sc"),
                                    attrs: { _i: 741 },
                                  },
                                  [t._v(t._$g(741, "t0-0"))],
                                ),
                                a(
                                  "uni-view",
                                  {
                                    staticClass: t._$g(742, "sc"),
                                    attrs: { _i: 742 },
                                  },
                                  [
                                    a(
                                      "uni-view",
                                      {
                                        staticClass: t._$g(743, "sc"),
                                        attrs: { _i: 743 },
                                      },
                                      [
                                        a(
                                          "uni-view",
                                          {
                                            staticClass: t._$g(744, "sc"),
                                            attrs: { _i: 744 },
                                          },
                                          [
                                            a(
                                              "uni-view",
                                              { attrs: { _i: 745 } },
                                              [
                                                a("v-uni-image", {
                                                  staticStyle: {
                                                    width: "32rpx",
                                                    height: "32rpx",
                                                  },
                                                  attrs: {
                                                    mode: "scaleToFill",
                                                    src: "/static/bms/icon/setting.png",
                                                    _i: 746,
                                                  },
                                                }),
                                              ],
                                              1,
                                            ),
                                            a(
                                              "uni-view",
                                              {
                                                staticClass: t._$g(747, "sc"),
                                                attrs: { _i: 747 },
                                              },
                                              [t._v(t._$g(747, "t0-0"))],
                                            ),
                                          ],
                                          1,
                                        ),
                                        t._$g(748, "i")
                                          ? a(
                                              "uni-view",
                                              {
                                                staticClass: t._$g(748, "sc"),
                                                attrs: { _i: 748 },
                                              },
                                              [
                                                a(
                                                  "uni-view",
                                                  { attrs: { _i: 749 } },
                                                  [
                                                    a("v-uni-image", {
                                                      staticStyle: {
                                                        width: "32rpx",
                                                        height: "32rpx",
                                                      },
                                                      attrs: {
                                                        mode: "scaleToFill",
                                                        src: "/static/bms/icon/setting.png",
                                                        _i: 750,
                                                      },
                                                    }),
                                                  ],
                                                  1,
                                                ),
                                                a(
                                                  "uni-view",
                                                  {
                                                    staticClass: t._$g(
                                                      751,
                                                      "sc",
                                                    ),
                                                    attrs: { _i: 751 },
                                                  },
                                                  [t._v(t._$g(751, "t0-0"))],
                                                ),
                                              ],
                                              1,
                                            )
                                          : t._e(),
                                        t._$g(752, "i")
                                          ? a(
                                              "uni-view",
                                              {
                                                staticClass: t._$g(752, "sc"),
                                                attrs: { _i: 752 },
                                              },
                                              [
                                                a(
                                                  "uni-view",
                                                  { attrs: { _i: 753 } },
                                                  [
                                                    a("v-uni-image", {
                                                      staticStyle: {
                                                        width: "32rpx",
                                                        height: "32rpx",
                                                      },
                                                      attrs: {
                                                        mode: "scaleToFill",
                                                        src: "/static/bms/icon/setting.png",
                                                        _i: 754,
                                                      },
                                                    }),
                                                  ],
                                                  1,
                                                ),
                                                a(
                                                  "uni-view",
                                                  {
                                                    staticClass: t._$g(
                                                      755,
                                                      "sc",
                                                    ),
                                                    attrs: { _i: 755 },
                                                  },
                                                  [t._v(t._$g(755, "t0-0"))],
                                                ),
                                              ],
                                              1,
                                            )
                                          : t._e(),
                                        t._$g(756, "i")
                                          ? a(
                                              "uni-view",
                                              {
                                                staticClass: t._$g(756, "sc"),
                                                attrs: { _i: 756 },
                                              },
                                              [
                                                a(
                                                  "uni-view",
                                                  { attrs: { _i: 757 } },
                                                  [
                                                    a("v-uni-image", {
                                                      staticStyle: {
                                                        width: "32rpx",
                                                        height: "32rpx",
                                                      },
                                                      attrs: {
                                                        mode: "scaleToFill",
                                                        src: "/static/bms/icon/setting.png",
                                                        _i: 758,
                                                      },
                                                    }),
                                                  ],
                                                  1,
                                                ),
                                                a(
                                                  "uni-view",
                                                  {
                                                    staticClass: t._$g(
                                                      759,
                                                      "sc",
                                                    ),
                                                    attrs: { _i: 759 },
                                                  },
                                                  [t._v(t._$g(759, "t0-0"))],
                                                ),
                                              ],
                                              1,
                                            )
                                          : t._e(),
                                        t._$g(760, "i")
                                          ? a(
                                              "uni-view",
                                              {
                                                staticClass: t._$g(760, "sc"),
                                                attrs: { _i: 760 },
                                              },
                                              [
                                                a(
                                                  "uni-view",
                                                  { attrs: { _i: 761 } },
                                                  [
                                                    a("v-uni-image", {
                                                      staticStyle: {
                                                        width: "32rpx",
                                                        height: "32rpx",
                                                      },
                                                      attrs: {
                                                        mode: "scaleToFill",
                                                        src: "/static/bms/icon/setting.png",
                                                        _i: 762,
                                                      },
                                                    }),
                                                  ],
                                                  1,
                                                ),
                                                a(
                                                  "uni-view",
                                                  {
                                                    staticClass: t._$g(
                                                      763,
                                                      "sc",
                                                    ),
                                                    attrs: { _i: 763 },
                                                  },
                                                  [t._v(t._$g(763, "t0-0"))],
                                                ),
                                              ],
                                              1,
                                            )
                                          : t._e(),
                                      ],
                                      1,
                                    ),
                                    a(
                                      "uni-view",
                                      {
                                        staticClass: t._$g(764, "sc"),
                                        attrs: { _i: 764 },
                                      },
                                      [
                                        a(
                                          "uni-view",
                                          {
                                            staticClass: t._$g(765, "sc"),
                                            attrs: { _i: 765 },
                                          },
                                          [
                                            a(
                                              "uni-view",
                                              { attrs: { _i: 766 } },
                                              [
                                                a(
                                                  "v-uni-button",
                                                  {
                                                    staticClass: t._$g(
                                                      767,
                                                      "sc",
                                                    ),
                                                    staticStyle: {
                                                      width: "180rpx",
                                                      height: "50rpx",
                                                    },
                                                    attrs: {
                                                      type: "primary",
                                                      _i: 767,
                                                    },
                                                    on: {
                                                      click: function (e) {
                                                        return t.$handleViewEvent(
                                                          e,
                                                        );
                                                      },
                                                    },
                                                  },
                                                  [t._v(t._$g(767, "t0-0"))],
                                                ),
                                              ],
                                              1,
                                            ),
                                          ],
                                          1,
                                        ),
                                        t._$g(768, "i")
                                          ? a(
                                              "uni-view",
                                              {
                                                staticClass: t._$g(768, "sc"),
                                                attrs: { _i: 768 },
                                              },
                                              [
                                                a(
                                                  "uni-view",
                                                  { attrs: { _i: 769 } },
                                                  [
                                                    a(
                                                      "v-uni-button",
                                                      {
                                                        staticClass: t._$g(
                                                          770,
                                                          "sc",
                                                        ),
                                                        staticStyle: {
                                                          width: "80rpx",
                                                          height: "50rpx",
                                                        },
                                                        attrs: {
                                                          type: "primary",
                                                          _i: 770,
                                                        },
                                                        on: {
                                                          click: function (e) {
                                                            return t.$handleViewEvent(
                                                              e,
                                                            );
                                                          },
                                                        },
                                                      },
                                                      [
                                                        t._v(
                                                          t._$g(770, "t0-0"),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                  1,
                                                ),
                                                a(
                                                  "uni-view",
                                                  {
                                                    staticClass: t._$g(
                                                      771,
                                                      "sc",
                                                    ),
                                                    attrs: { _i: 771 },
                                                  },
                                                  [
                                                    a(
                                                      "v-uni-button",
                                                      {
                                                        staticClass: t._$g(
                                                          772,
                                                          "sc",
                                                        ),
                                                        staticStyle: {
                                                          width: "80rpx",
                                                          height: "50rpx",
                                                        },
                                                        attrs: {
                                                          type: "primary",
                                                          _i: 772,
                                                        },
                                                        on: {
                                                          click: function (e) {
                                                            return t.$handleViewEvent(
                                                              e,
                                                            );
                                                          },
                                                        },
                                                      },
                                                      [
                                                        t._v(
                                                          t._$g(772, "t0-0"),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                  1,
                                                ),
                                              ],
                                              1,
                                            )
                                          : t._e(),
                                        t._$g(773, "i")
                                          ? a(
                                              "uni-view",
                                              {
                                                staticClass: t._$g(773, "sc"),
                                                attrs: { _i: 773 },
                                              },
                                              [
                                                a(
                                                  "uni-view",
                                                  { attrs: { _i: 774 } },
                                                  [
                                                    a(
                                                      "v-uni-button",
                                                      {
                                                        staticClass: t._$g(
                                                          775,
                                                          "sc",
                                                        ),
                                                        staticStyle: {
                                                          width: "80rpx",
                                                          height: "50rpx",
                                                        },
                                                        attrs: {
                                                          type: "primary",
                                                          _i: 775,
                                                        },
                                                        on: {
                                                          click: function (e) {
                                                            return t.$handleViewEvent(
                                                              e,
                                                            );
                                                          },
                                                        },
                                                      },
                                                      [
                                                        t._v(
                                                          t._$g(775, "t0-0"),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                  1,
                                                ),
                                                a(
                                                  "uni-view",
                                                  {
                                                    staticClass: t._$g(
                                                      776,
                                                      "sc",
                                                    ),
                                                    attrs: { _i: 776 },
                                                  },
                                                  [
                                                    a(
                                                      "v-uni-button",
                                                      {
                                                        staticClass: t._$g(
                                                          777,
                                                          "sc",
                                                        ),
                                                        staticStyle: {
                                                          width: "80rpx",
                                                          height: "50rpx",
                                                        },
                                                        attrs: {
                                                          type: "primary",
                                                          _i: 777,
                                                        },
                                                        on: {
                                                          click: function (e) {
                                                            return t.$handleViewEvent(
                                                              e,
                                                            );
                                                          },
                                                        },
                                                      },
                                                      [
                                                        t._v(
                                                          t._$g(777, "t0-0"),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                  1,
                                                ),
                                              ],
                                              1,
                                            )
                                          : t._e(),
                                        t._$g(778, "i")
                                          ? a(
                                              "uni-view",
                                              {
                                                staticClass: t._$g(778, "sc"),
                                                attrs: { _i: 778 },
                                              },
                                              [
                                                a(
                                                  "uni-view",
                                                  { attrs: { _i: 779 } },
                                                  [
                                                    a(
                                                      "v-uni-button",
                                                      {
                                                        staticClass: t._$g(
                                                          780,
                                                          "sc",
                                                        ),
                                                        staticStyle: {
                                                          width: "80rpx",
                                                          height: "50rpx",
                                                        },
                                                        attrs: {
                                                          type: "primary",
                                                          _i: 780,
                                                        },
                                                        on: {
                                                          click: function (e) {
                                                            return t.$handleViewEvent(
                                                              e,
                                                            );
                                                          },
                                                        },
                                                      },
                                                      [
                                                        t._v(
                                                          t._$g(780, "t0-0"),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                  1,
                                                ),
                                                a(
                                                  "uni-view",
                                                  {
                                                    staticClass: t._$g(
                                                      781,
                                                      "sc",
                                                    ),
                                                    attrs: { _i: 781 },
                                                  },
                                                  [
                                                    a(
                                                      "v-uni-button",
                                                      {
                                                        staticClass: t._$g(
                                                          782,
                                                          "sc",
                                                        ),
                                                        staticStyle: {
                                                          width: "80rpx",
                                                          height: "50rpx",
                                                        },
                                                        attrs: {
                                                          type: "primary",
                                                          _i: 782,
                                                        },
                                                        on: {
                                                          click: function (e) {
                                                            return t.$handleViewEvent(
                                                              e,
                                                            );
                                                          },
                                                        },
                                                      },
                                                      [
                                                        t._v(
                                                          t._$g(782, "t0-0"),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                  1,
                                                ),
                                              ],
                                              1,
                                            )
                                          : t._e(),
                                        t._$g(783, "i")
                                          ? a(
                                              "uni-view",
                                              {
                                                staticClass: t._$g(783, "sc"),
                                                attrs: { _i: 783 },
                                              },
                                              [
                                                a(
                                                  "uni-view",
                                                  { attrs: { _i: 784 } },
                                                  [
                                                    a(
                                                      "v-uni-button",
                                                      {
                                                        staticClass: t._$g(
                                                          785,
                                                          "sc",
                                                        ),
                                                        staticStyle: {
                                                          width: "80rpx",
                                                          height: "50rpx",
                                                        },
                                                        attrs: {
                                                          type: "primary",
                                                          _i: 785,
                                                        },
                                                        on: {
                                                          click: function (e) {
                                                            return t.$handleViewEvent(
                                                              e,
                                                            );
                                                          },
                                                        },
                                                      },
                                                      [
                                                        t._v(
                                                          t._$g(785, "t0-0"),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                  1,
                                                ),
                                                a(
                                                  "uni-view",
                                                  {
                                                    staticClass: t._$g(
                                                      786,
                                                      "sc",
                                                    ),
                                                    attrs: { _i: 786 },
                                                  },
                                                  [
                                                    a(
                                                      "v-uni-button",
                                                      {
                                                        staticClass: t._$g(
                                                          787,
                                                          "sc",
                                                        ),
                                                        staticStyle: {
                                                          width: "80rpx",
                                                          height: "50rpx",
                                                        },
                                                        attrs: {
                                                          type: "primary",
                                                          _i: 787,
                                                        },
                                                        on: {
                                                          click: function (e) {
                                                            return t.$handleViewEvent(
                                                              e,
                                                            );
                                                          },
                                                        },
                                                      },
                                                      [
                                                        t._v(
                                                          t._$g(787, "t0-0"),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                  1,
                                                ),
                                              ],
                                              1,
                                            )
                                          : t._e(),
                                      ],
                                      1,
                                    ),
                                  ],
                                  1,
                                ),
                              ],
                              1,
                            ),
                          ],
                          1,
                        )
                      : t._e(),
                ],
                1,
              ),
            ],
            1,
          ),
          a("uni-view", { staticClass: t._$g(788, "sc"), attrs: { _i: 788 } }),
          a(
            "uni-popup",
            { ref: "message", attrs: { _i: 789 } },
            [a("uni-popup-message", { attrs: { _i: 790 } })],
            1,
          ),
        ],
        1,
      );
    },
    n = [];
};
