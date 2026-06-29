.class Lcom/taobao/monitor/a$a;
.super Ljava/lang/Object;
.source "ProcedureGlobal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/monitor/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field static final a:Lcom/taobao/monitor/a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 43
    new-instance v0, Lcom/taobao/monitor/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/taobao/monitor/a;-><init>(Lcom/taobao/monitor/a$1;)V

    sput-object v0, Lcom/taobao/monitor/a$a;->a:Lcom/taobao/monitor/a;

    return-void
.end method
