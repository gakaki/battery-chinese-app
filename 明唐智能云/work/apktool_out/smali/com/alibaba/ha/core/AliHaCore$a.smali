.class Lcom/alibaba/ha/core/AliHaCore$a;
.super Ljava/lang/Object;
.source "AliHaCore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/alibaba/ha/core/AliHaCore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static a:Lcom/alibaba/ha/core/AliHaCore;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 36
    new-instance v0, Lcom/alibaba/ha/core/AliHaCore;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/alibaba/ha/core/AliHaCore;-><init>(Lcom/alibaba/ha/core/AliHaCore$1;)V

    sput-object v0, Lcom/alibaba/ha/core/AliHaCore$a;->a:Lcom/alibaba/ha/core/AliHaCore;

    return-void
.end method

.method static synthetic a()Lcom/alibaba/ha/core/AliHaCore;
    .locals 1

    .line 35
    sget-object v0, Lcom/alibaba/ha/core/AliHaCore$a;->a:Lcom/alibaba/ha/core/AliHaCore;

    return-object v0
.end method
