.class public Lc/t/m/g/v6$c;
.super Lc/t/m/g/r4;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/v6;->a(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic c:Ljava/util/HashMap;


# direct methods
.method public constructor <init>(Lc/t/m/g/v6;Ljava/util/HashMap;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lc/t/m/g/v6$c;->c:Ljava/util/HashMap;

    invoke-direct {p0}, Lc/t/m/g/r4;-><init>()V

    return-void
.end method


# virtual methods
.method public c()V
    .locals 4

    const/4 v0, 0x0

    .line 1
    new-array v0, v0, [B

    iget-object v1, p0, Lc/t/m/g/v6$c;->c:Ljava/util/HashMap;

    new-instance v2, Lc/t/m/g/v6$c$a;

    invoke-direct {v2, p0}, Lc/t/m/g/v6$c$a;-><init>(Lc/t/m/g/v6$c;)V

    const-string v3, "https://corssdk.map.qq.com/ephdata"

    invoke-static {v3, v0, v1, v2}, Lc/t/m/g/o4;->b(Ljava/lang/String;[BLjava/util/HashMap;Ljava/lang/Object;)V

    return-void
.end method
