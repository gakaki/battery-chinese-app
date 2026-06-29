.class public Lcom/ali/telescope/base/event/AppEvent;
.super Lcom/ali/telescope/base/event/Event;
.source "AppEvent.java"


# static fields
.field public static final APP_BACKGROUND:I = 0x1

.field public static final APP_FORGROUND:I = 0x2

.field private static final BACKGROUND_EVENT:Lcom/ali/telescope/base/event/AppEvent;

.field private static final FORGROUND_EVENT:Lcom/ali/telescope/base/event/AppEvent;


# instance fields
.field public subEvent:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 17
    new-instance v0, Lcom/ali/telescope/base/event/AppEvent;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/ali/telescope/base/event/AppEvent;-><init>(I)V

    sput-object v0, Lcom/ali/telescope/base/event/AppEvent;->BACKGROUND_EVENT:Lcom/ali/telescope/base/event/AppEvent;

    .line 18
    new-instance v0, Lcom/ali/telescope/base/event/AppEvent;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lcom/ali/telescope/base/event/AppEvent;-><init>(I)V

    sput-object v0, Lcom/ali/telescope/base/event/AppEvent;->FORGROUND_EVENT:Lcom/ali/telescope/base/event/AppEvent;

    return-void
.end method

.method private constructor <init>(I)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/ali/telescope/base/event/Event;-><init>()V

    .line 21
    iput p1, p0, Lcom/ali/telescope/base/event/AppEvent;->subEvent:I

    const/4 p1, 0x2

    .line 22
    iput p1, p0, Lcom/ali/telescope/base/event/AppEvent;->eventType:I

    return-void
.end method

.method public static obtain(I)Lcom/ali/telescope/base/event/AppEvent;
    .locals 3

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    .line 27
    sget-object p0, Lcom/ali/telescope/base/event/AppEvent;->BACKGROUND_EVENT:Lcom/ali/telescope/base/event/AppEvent;

    return-object p0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    .line 29
    sget-object p0, Lcom/ali/telescope/base/event/AppEvent;->FORGROUND_EVENT:Lcom/ali/telescope/base/event/AppEvent;

    return-object p0

    .line 31
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "subEvent : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " is not valid"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
