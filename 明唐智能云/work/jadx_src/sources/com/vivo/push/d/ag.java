package com.vivo.push.d;

import com.amap.api.services.core.AMapException;
import com.autonavi.base.amap.mapcore.tools.GLMapStaticValue;

/* JADX INFO: compiled from: PushClientTaskFactory.java */
/* JADX INFO: loaded from: classes2.dex */
public final class ag {
    public static com.vivo.push.l a(com.vivo.push.o oVar) {
        com.vivo.push.l afVar;
        int iB = oVar.b();
        if (iB == 20) {
            afVar = new af(oVar);
        } else if (iB == 100) {
            afVar = new b(oVar);
        } else if (iB != 101) {
            switch (iB) {
                case 0:
                    break;
                case 1:
                    afVar = new aa(oVar);
                    break;
                case 2:
                    afVar = new h(oVar);
                    break;
                case 3:
                    afVar = new p(oVar);
                    break;
                case 4:
                    afVar = new r(oVar);
                    break;
                case 5:
                    afVar = new u(oVar);
                    break;
                case 6:
                    afVar = new x(oVar);
                    break;
                case 7:
                    afVar = new n(oVar);
                    break;
                case 8:
                    afVar = new l(oVar);
                    break;
                case 9:
                    afVar = new g(oVar);
                    break;
                case 10:
                    afVar = new d(oVar);
                    break;
                case 11:
                    afVar = new ad(oVar);
                    break;
                case 12:
                    afVar = new f(oVar);
                    break;
                default:
                    switch (iB) {
                        case 2000:
                        case AMapException.CODE_AMAP_ID_NOT_EXIST /* 2001 */:
                        case AMapException.CODE_AMAP_SERVICE_MAINTENANCE /* 2002 */:
                        case AMapException.CODE_AMAP_ENGINE_TABLEID_NOT_EXIST /* 2003 */:
                        case 2004:
                        case 2005:
                        case 2008:
                        case 2009:
                        case GLMapStaticValue.MAP_PARAMETERNAME_TRAFFIC /* 2010 */:
                        case GLMapStaticValue.MAP_PARAMETERNAME_SATELLITE /* 2011 */:
                        case GLMapStaticValue.AM_PARAMETERNAME_SETISSTIMAP /* 2012 */:
                        case GLMapStaticValue.AM_PARAMETERNAME_MAPMODESTATE /* 2013 */:
                        case 2014:
                        case 2015:
                            break;
                        case 2006:
                            afVar = new a(oVar);
                            break;
                        case 2007:
                            afVar = new ai(oVar);
                            break;
                        default:
                            return null;
                    }
                    break;
            }
            afVar = new ah(oVar);
        } else {
            afVar = new c(oVar);
        }
        return afVar;
    }

    public static z b(com.vivo.push.o oVar) {
        z afVar;
        int iB = oVar.b();
        if (iB == 20) {
            afVar = new af(oVar);
        } else if (iB != 2016) {
            switch (iB) {
                case 1:
                    afVar = new aa(oVar);
                    break;
                case 2:
                    afVar = new h(oVar);
                    break;
                case 3:
                    afVar = new p(oVar);
                    break;
                case 4:
                    afVar = new r(oVar);
                    break;
                case 5:
                    afVar = new u(oVar);
                    break;
                case 6:
                    afVar = new x(oVar);
                    break;
                case 7:
                    afVar = new n(oVar);
                    break;
                case 8:
                    afVar = new l(oVar);
                    break;
                case 9:
                    afVar = new g(oVar);
                    break;
                case 10:
                    afVar = new d(oVar);
                    break;
                case 11:
                    afVar = new ad(oVar);
                    break;
                default:
                    return null;
            }
        } else {
            afVar = new k(oVar);
        }
        return afVar;
    }
}
