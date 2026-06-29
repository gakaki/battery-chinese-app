.class public Lcom/ali/ha/fulltrace/event/LauncherUsableEvent;
.super Lcom/ali/ha/fulltrace/event/UsableEvent;
.source "LauncherUsableEvent.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Lcom/ali/ha/fulltrace/event/UsableEvent;-><init>()V

    return-void
.end method


# virtual methods
.method public getType()S
    .locals 1

    .line 9
    sget-short v0, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_LAUNCHER_USABLE:S

    return v0
.end method
