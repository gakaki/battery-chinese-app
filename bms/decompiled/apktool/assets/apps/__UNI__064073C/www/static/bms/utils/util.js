var t = {
    toFix: function(t) {
        return t.toFixed(2)
    },
    toFix3: function(t) {
        return t.toFixed(3)
    },
    toStr: function(t) {
        return t.toString()
    },
    toNum: function(t) {
        return t.toNumber()
    }
};
function r(t) {
    return (t = t.toString())[1] ? t: "0" + t
}
var e = function(t, r, e) {
    var n, o, a;
    if (0 == r) n = o = a = e;
    else {
        var i = function(t, r, e) {
            return e < 0 && (e += 1),
            e > 1 && (e -= 1),
            e < 1 / 6 ? t + 6 * (r - t) * e: e < .5 ? r: e < 2 / 3 ? t + (r - t) * (2 / 3 - e) * 6 : t
        },
        c = e < .5 ? e * (1 + r) : e + r - e * r,
        u = 2 * e - c;
        n = i(u, c, t + 1 / 3),
        o = i(u, c, t),
        a = i(u, c, t - 1 / 3)
    }
    return [Math.round(255 * n), Math.round(255 * o), Math.round(255 * a)]
};
module.exports = {
    formatTime: function(t) {
        var e = t.getFullYear(),
        n = t.getMonth() + 1,
        o = t.getDate(),
        a = t.getHours(),
        i = t.getMinutes(),
        c = t.getSeconds();
        return [e, n, o].map(r).join("/") + " " + [a, i, c].map(r).join(":")
    },
    trim: function(t) {
        return t.replace(/(^\s*)|(\s*$)/g, "")
    },
    toFix: t.toFix,
    toFix3: t.toFix3,
    toStr: t.toStr,
    toNum: t.toNum
};