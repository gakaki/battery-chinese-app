.class Lio/dcloud/sdk/core/b/a$b;
.super Ljava/util/HashMap;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/sdk/core/b/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/HashMap<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lio/dcloud/sdk/core/b/a;


# direct methods
.method constructor <init>(Lio/dcloud/sdk/core/b/a;)V
    .locals 2

    iput-object p1, p0, Lio/dcloud/sdk/core/b/a$b;->a:Lio/dcloud/sdk/core/b/a;

    .line 1
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const-string v0, "bd"

    const-string v1, "io.dcloud.sdk.poly.adapter.bd.BDAdAdapter"

    .line 2
    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "csj"

    const-string v1, "io.dcloud.sdk.poly.adapter.csj.CSJAdAdapter"

    .line 3
    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "gdt"

    const-string v1, "io.dcloud.sdk.poly.adapter.gdt.GDTADAdapter"

    .line 4
    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "sgm"

    const-string v1, "io.dcloud.sdk.poly.adapter.sgm.SGMADAdapter"

    .line 5
    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "ks"

    const-string v1, "io.dcloud.sdk.poly.adapter.ks.KSADAdapter"

    .line 6
    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "hw"

    const-string v1, "io.dcloud.sdk.poly.adapter.hw.HWAdAdapter"

    .line 7
    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "gm"

    const-string v1, "io.dcloud.sdk.poly.adapter.gm.DGMAdAdapter"

    .line 8
    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    invoke-static {p1}, Lio/dcloud/sdk/core/b/a;->a(Lio/dcloud/sdk/core/b/a;)Ljava/util/Map;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 10
    const-class p1, Lio/dcloud/h/c/b/b/b;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "wm"

    invoke-virtual {p0, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
