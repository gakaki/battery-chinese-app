.class Lcom/taobao/application/common/impl/b$a;
.super Ljava/lang/Object;
.source "ApmImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/application/common/impl/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field static final a:Lcom/taobao/application/common/impl/b;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 277
    new-instance v0, Lcom/taobao/application/common/impl/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/taobao/application/common/impl/b;-><init>(Lcom/taobao/application/common/impl/b$1;)V

    sput-object v0, Lcom/taobao/application/common/impl/b$a;->a:Lcom/taobao/application/common/impl/b;

    return-void
.end method
