function(e, s, r, gg) {
              var z = gz$gwx_9()
              var cJD = _n('view')
              _rz(z, cJD, 'class', 0, e, s, gg)
              var hKD = _n('view')
              var oLD = _oz(z, 1, e, s, gg)
              _(hKD, oLD)
              _(cJD, hKD)
              var cMD = _n('view')
              _rz(z, cMD, 'class', 2, e, s, gg)
              var lOD = _v()
              _(cMD, lOD)
              var aPD = function(eRD, tQD, bSD, gg) {
                  var xUD = _mz(z, 'view', ['class', 5, 'style', 1], [], eRD, tQD, gg)
                  var fWD = _mz(z, 'image', ['bindtap', 7, 'class', 1, 'data-event-opts', 2, 'data-index', 3, 'mode', 4, 'src', 5, 'style', 6], [], eRD, tQD, gg)
                  _(xUD, fWD)
                  var oVD = _v()
                  _(xUD, oVD)
                  if (_oz(z, 14, eRD, tQD, gg)) {
                      oVD.wxVkey = 1
                      var cXD = _mz(z, 'text', ['bindtap', 15, 'class', 1, 'data-event-opts', 2, 'style', 3], [], eRD, tQD, gg)
                      _(oVD, cXD)
                  }
                  oVD.wxXCkey = 1
                  _(bSD, xUD)
                  return bSD
              }
              lOD.wxXCkey = 2
              _2z(z, 3, aPD, e, s, gg, lOD, 'item', 'index', 'index')
              var oND = _v()
              _(cMD, oND)
              if (_oz(z, 19, e, s, gg)) {
                  oND.wxVkey = 1
                  var hYD = _mz(z, 'image', ['bindtap', 20, 'class', 1, 'data-event-opts', 2, 'src', 3, 'style', 4], [], e, s, gg)
                  _(oND, hYD)
              }
              oND.wxXCkey = 1
              _(cJD, cMD)
              _(r, cJD)
              return r
          }