.class final Lcom/taobao/sophix/d/c/a$a;
.super Ljava/lang/Object;
.source "Sophix"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/sophix/d/c/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/taobao/sophix/d/c/a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 46
    new-instance v0, Lcom/taobao/sophix/d/c/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/taobao/sophix/d/c/a;-><init>(Lcom/taobao/sophix/d/c/a$1;)V

    sput-object v0, Lcom/taobao/sophix/d/c/a$a;->a:Lcom/taobao/sophix/d/c/a;

    return-void
.end method

.method static synthetic a()Lcom/taobao/sophix/d/c/a;
    .locals 1

    .line 45
    sget-object v0, Lcom/taobao/sophix/d/c/a$a;->a:Lcom/taobao/sophix/d/c/a;

    return-object v0
.end method
