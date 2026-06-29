.class final Lcom/ali/telescope/data/DeviceInfoManager$InstanceHolder;
.super Ljava/lang/Object;
.source "DeviceInfoManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/data/DeviceInfoManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "InstanceHolder"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/ali/telescope/data/DeviceInfoManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 145
    new-instance v0, Lcom/ali/telescope/data/DeviceInfoManager;

    invoke-direct {v0}, Lcom/ali/telescope/data/DeviceInfoManager;-><init>()V

    sput-object v0, Lcom/ali/telescope/data/DeviceInfoManager$InstanceHolder;->INSTANCE:Lcom/ali/telescope/data/DeviceInfoManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
