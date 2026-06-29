.class final Lcom/efs/sdk/base/core/c/b$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/base/core/c/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/efs/sdk/base/core/c/b;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 142
    new-instance v0, Lcom/efs/sdk/base/core/c/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/efs/sdk/base/core/c/b;-><init>(B)V

    sput-object v0, Lcom/efs/sdk/base/core/c/b$a;->a:Lcom/efs/sdk/base/core/c/b;

    return-void
.end method

.method static synthetic a()Lcom/efs/sdk/base/core/c/b;
    .locals 1

    .line 141
    sget-object v0, Lcom/efs/sdk/base/core/c/b$a;->a:Lcom/efs/sdk/base/core/c/b;

    return-object v0
.end method
