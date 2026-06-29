.class public Lcom/ali/telescope/base/event/ActivityEvent;
.super Lcom/ali/telescope/base/event/Event;
.source "ActivityEvent.java"


# static fields
.field public static final ACTIVITY_CREATED:I = 0x1

.field public static final ACTIVITY_DESTROYED:I = 0x6

.field public static final ACTIVITY_PAUSED:I = 0x4

.field public static final ACTIVITY_RESUMED:I = 0x3

.field public static final ACTIVITY_STARTED:I = 0x2

.field public static final ACTIVITY_STOPPED:I = 0x5


# instance fields
.field public subEvent:I

.field public target:Landroid/app/Activity;


# direct methods
.method private constructor <init>(ILandroid/app/Activity;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/ali/telescope/base/event/Event;-><init>()V

    .line 28
    iput p1, p0, Lcom/ali/telescope/base/event/ActivityEvent;->subEvent:I

    .line 29
    iput-object p2, p0, Lcom/ali/telescope/base/event/ActivityEvent;->target:Landroid/app/Activity;

    const/4 p1, 0x1

    .line 30
    iput p1, p0, Lcom/ali/telescope/base/event/ActivityEvent;->eventType:I

    return-void
.end method

.method public static obtain(ILandroid/app/Activity;)Lcom/ali/telescope/base/event/ActivityEvent;
    .locals 1

    .line 34
    new-instance v0, Lcom/ali/telescope/base/event/ActivityEvent;

    invoke-direct {v0, p0, p1}, Lcom/ali/telescope/base/event/ActivityEvent;-><init>(ILandroid/app/Activity;)V

    return-object v0
.end method
