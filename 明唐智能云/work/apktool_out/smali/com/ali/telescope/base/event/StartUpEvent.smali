.class public Lcom/ali/telescope/base/event/StartUpEvent;
.super Lcom/ali/telescope/base/event/Event;
.source "StartUpEvent.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 8
    invoke-direct {p0}, Lcom/ali/telescope/base/event/Event;-><init>()V

    const/4 v0, 0x3

    .line 9
    iput v0, p0, Lcom/ali/telescope/base/event/StartUpEvent;->eventType:I

    return-void
.end method
