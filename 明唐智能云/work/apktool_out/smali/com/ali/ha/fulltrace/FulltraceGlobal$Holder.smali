.class Lcom/ali/ha/fulltrace/FulltraceGlobal$Holder;
.super Ljava/lang/Object;
.source "FulltraceGlobal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/ha/fulltrace/FulltraceGlobal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field static final INSTANCE:Lcom/ali/ha/fulltrace/FulltraceGlobal;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 35
    new-instance v0, Lcom/ali/ha/fulltrace/FulltraceGlobal;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ali/ha/fulltrace/FulltraceGlobal;-><init>(Lcom/ali/ha/fulltrace/FulltraceGlobal$1;)V

    sput-object v0, Lcom/ali/ha/fulltrace/FulltraceGlobal$Holder;->INSTANCE:Lcom/ali/ha/fulltrace/FulltraceGlobal;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
