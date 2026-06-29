.class Lio/dcloud/sdk/base/entry/AdData$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/sdk/base/entry/AdData;->a(Lorg/json/JSONObject;Lio/dcloud/sdk/base/entry/AdData$e;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lio/dcloud/sdk/base/entry/AdData$e;

.field final synthetic c:Lio/dcloud/sdk/base/entry/AdData;


# direct methods
.method constructor <init>(Lio/dcloud/sdk/base/entry/AdData;Ljava/lang/String;Lio/dcloud/sdk/base/entry/AdData$e;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/sdk/base/entry/AdData$a;->c:Lio/dcloud/sdk/base/entry/AdData;

    iput-object p2, p0, Lio/dcloud/sdk/base/entry/AdData$a;->a:Ljava/lang/String;

    iput-object p3, p0, Lio/dcloud/sdk/base/entry/AdData$a;->b:Lio/dcloud/sdk/base/entry/AdData$e;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/String;

    iget-object v2, p0, Lio/dcloud/sdk/base/entry/AdData$a;->c:Lio/dcloud/sdk/base/entry/AdData;

    .line 2
    invoke-static {v2}, Lio/dcloud/sdk/base/entry/AdData;->a(Lio/dcloud/sdk/base/entry/AdData;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3, v0, v1}, Lio/dcloud/h/a/e/d;->a(Ljava/lang/String;Ljava/util/HashMap;Z[Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lio/dcloud/sdk/base/entry/AdData$a;->c:Lio/dcloud/sdk/base/entry/AdData;

    .line 4
    invoke-static {v1, v0}, Lio/dcloud/sdk/base/entry/AdData;->a(Lio/dcloud/sdk/base/entry/AdData;[B)[B

    iget-object v0, p0, Lio/dcloud/sdk/base/entry/AdData$a;->c:Lio/dcloud/sdk/base/entry/AdData;

    .line 5
    invoke-static {v0}, Lio/dcloud/sdk/base/entry/AdData;->b(Lio/dcloud/sdk/base/entry/AdData;)[B

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/sdk/base/entry/AdData$a;->a:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lio/dcloud/h/a/e/c;->a([BILjava/lang/String;)V

    iget-object v0, p0, Lio/dcloud/sdk/base/entry/AdData$a;->c:Lio/dcloud/sdk/base/entry/AdData;

    iget-object v1, p0, Lio/dcloud/sdk/base/entry/AdData$a;->a:Ljava/lang/String;

    .line 6
    invoke-static {v0, v1}, Lio/dcloud/sdk/base/entry/AdData;->a(Lio/dcloud/sdk/base/entry/AdData;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lio/dcloud/sdk/base/entry/AdData$a;->b:Lio/dcloud/sdk/base/entry/AdData$e;

    if-eqz v0, :cond_1

    .line 7
    invoke-interface {v0}, Lio/dcloud/sdk/base/entry/AdData$e;->a()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/sdk/base/entry/AdData$a;->b:Lio/dcloud/sdk/base/entry/AdData$e;

    if-eqz v0, :cond_1

    const v1, 0xea69

    const-string/jumbo v2, "\u56fe\u7247\u4e0b\u8f7d\u5931\u8d25"

    .line 10
    invoke-interface {v0, v1, v2}, Lio/dcloud/sdk/base/entry/AdData$e;->a(ILjava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
