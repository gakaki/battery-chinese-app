.class final Lcom/amap/api/col/3sl/ax$1;
.super Ljava/lang/Object;
.source "AMapReflectionLocationSource.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/ax;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/ax;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/ax;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 195
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "onLocationChanged"

    .line 196
    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_18

    iget-object p1, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 197
    invoke-static {p1}, Lcom/amap/api/col/3sl/ax;->a(Lcom/amap/api/col/3sl/ax;)Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    move-result-object p1

    if-nez p1, :cond_0

    return-object p2

    :cond_0
    if-nez p3, :cond_1

    return-object p2

    .line 205
    :cond_1
    array-length p1, p3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    return-object p2

    :cond_2
    const/4 p1, 0x0

    .line 209
    aget-object p3, p3, p1

    .line 210
    move-object v0, p3

    check-cast v0, Landroid/location/Location;

    .line 214
    invoke-virtual {v0}, Landroid/location/Location;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    if-nez v1, :cond_3

    .line 221
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    :cond_3
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 223
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->b(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 224
    instance-of v3, v2, Ljava/lang/Integer;

    if-eqz v3, :cond_4

    .line 225
    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "errorCode"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    :cond_4
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 227
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->c(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 228
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_5

    const-string v3, "errorInfo"

    .line 229
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 231
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->d(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 232
    instance-of v3, v2, Ljava/lang/Integer;

    if-eqz v3, :cond_6

    .line 233
    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "locationType"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    :cond_6
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 235
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->e(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 236
    instance-of v3, v2, Ljava/lang/Float;

    if-eqz v3, :cond_7

    .line 237
    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const-string v3, "Accuracy"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    :cond_7
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 239
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->f(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 240
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_8

    const-string v3, "AdCode"

    .line 241
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 243
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->g(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 244
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_9

    const-string v3, "Address"

    .line 245
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 247
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->h(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 248
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_a

    const-string v3, "AoiName"

    .line 249
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 251
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->i(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 252
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_b

    const-string v3, "City"

    .line 253
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 255
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->j(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 256
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_c

    const-string v3, "CityCode"

    .line 257
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 259
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->k(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 260
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_d

    const-string v3, "Country"

    .line 261
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 263
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->l(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 264
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_e

    const-string v3, "District"

    .line 265
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 267
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->m(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 268
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_f

    const-string v3, "Street"

    .line 269
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 271
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->n(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 272
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_10

    const-string v3, "StreetNum"

    .line 273
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 275
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->o(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 276
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_11

    const-string v3, "PoiName"

    .line 277
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 279
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->p(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 280
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_12

    const-string v3, "Province"

    .line 281
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 283
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->q(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 284
    instance-of v3, v2, Ljava/lang/Float;

    if-eqz v3, :cond_13

    .line 285
    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const-string v3, "Speed"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    :cond_13
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 287
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->r(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 288
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_14

    const-string v3, "Floor"

    .line 289
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_14
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 291
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->s(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 292
    instance-of v3, v2, Ljava/lang/Float;

    if-eqz v3, :cond_15

    .line 293
    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const-string v3, "Bearing"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    :cond_15
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 295
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->t(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 296
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_16

    const-string v3, "BuildingId"

    .line 297
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_16
    iget-object v2, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 299
    invoke-static {v2}, Lcom/amap/api/col/3sl/ax;->u(Lcom/amap/api/col/3sl/ax;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {p3, v2, p1}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 300
    instance-of p3, p1, Ljava/lang/Double;

    if-eqz p3, :cond_17

    .line 301
    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    const-string p1, "Altitude"

    invoke-virtual {v1, p1, v2, v3}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    .line 304
    :cond_17
    invoke-virtual {v0, v1}, Landroid/location/Location;->setExtras(Landroid/os/Bundle;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/ax$1;->a:Lcom/amap/api/col/3sl/ax;

    .line 306
    invoke-static {p1}, Lcom/amap/api/col/3sl/ax;->a(Lcom/amap/api/col/3sl/ax;)Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    move-result-object p1

    invoke-interface {p1, v0}, Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;->onLocationChanged(Landroid/location/Location;)V

    :cond_18
    return-object p2
.end method
