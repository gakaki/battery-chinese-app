.class final Lcom/ali/telescope/internal/report/ReportManager$SingleInstanceHolder;
.super Ljava/lang/Object;
.source "ReportManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/report/ReportManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SingleInstanceHolder"
.end annotation


# static fields
.field private static final sInstance:Lcom/ali/telescope/internal/report/ReportManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 47
    new-instance v0, Lcom/ali/telescope/internal/report/ReportManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ali/telescope/internal/report/ReportManager;-><init>(Lcom/ali/telescope/internal/report/ReportManager$1;)V

    sput-object v0, Lcom/ali/telescope/internal/report/ReportManager$SingleInstanceHolder;->sInstance:Lcom/ali/telescope/internal/report/ReportManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/ali/telescope/internal/report/ReportManager;
    .locals 1

    .line 46
    sget-object v0, Lcom/ali/telescope/internal/report/ReportManager$SingleInstanceHolder;->sInstance:Lcom/ali/telescope/internal/report/ReportManager;

    return-object v0
.end method
