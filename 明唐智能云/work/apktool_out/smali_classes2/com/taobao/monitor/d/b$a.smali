.class Lcom/taobao/monitor/d/b$a;
.super Ljava/lang/Object;
.source "NetworkSenderProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/monitor/d/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field static final b:Lcom/taobao/monitor/d/b;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 31
    new-instance v0, Lcom/taobao/monitor/d/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/taobao/monitor/d/b;-><init>(Lcom/taobao/monitor/d/b$1;)V

    sput-object v0, Lcom/taobao/monitor/d/b$a;->b:Lcom/taobao/monitor/d/b;

    return-void
.end method
