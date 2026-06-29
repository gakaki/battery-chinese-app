.class Lcom/ali/telescope/internal/a/a$a;
.super Ljava/lang/Object;
.source "DataManagerProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/a/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field static a:Lcom/ali/telescope/internal/a/a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 64
    new-instance v0, Lcom/ali/telescope/internal/a/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ali/telescope/internal/a/a;-><init>(Lcom/ali/telescope/internal/a/a$1;)V

    sput-object v0, Lcom/ali/telescope/internal/a/a$a;->a:Lcom/ali/telescope/internal/a/a;

    return-void
.end method
