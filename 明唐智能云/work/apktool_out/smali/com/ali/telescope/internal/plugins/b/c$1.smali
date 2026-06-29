.class Lcom/ali/telescope/internal/plugins/b/c$1;
.super Ljava/lang/Object;
.source "AppEventDetectPlugin.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/b/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/b/c;

.field private a:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private c:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/app/Activity;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private d:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private e:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/b/c;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->c:Ljava/util/HashMap;

    .line 89
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Ljava/util/Set;

    .line 91
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->d:Ljava/util/HashMap;

    .line 92
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->e:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 2

    const/4 p2, 0x1

    .line 96
    invoke-static {p2, p1}, Lcom/ali/telescope/base/event/ActivityEvent;->obtain(ILandroid/app/Activity;)Lcom/ali/telescope/base/event/ActivityEvent;

    move-result-object p2

    .line 97
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/plugin/ITelescopeContext;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->broadcastEvent(Lcom/ali/telescope/base/event/Event;)V

    .line 99
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->c:Ljava/util/HashMap;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {p2}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/plugin/INameConverter;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/ali/telescope/data/PageGetter;->getPageName(Landroid/app/Activity;Lcom/ali/telescope/base/plugin/INameConverter;)Ljava/lang/String;

    move-result-object p2

    .line 102
    invoke-static {p1}, Lcom/ali/telescope/data/PageGetter;->getPageHashCode(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    .line 103
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->d:Ljava/util/HashMap;

    invoke-virtual {v1, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->e:Ljava/util/HashMap;

    invoke-virtual {p2, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 7

    .line 200
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/lang/String;

    .line 201
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->e:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/lang/String;

    const/4 v0, 0x6

    .line 202
    invoke-static {v0, p1}, Lcom/ali/telescope/base/event/ActivityEvent;->obtain(ILandroid/app/Activity;)Lcom/ali/telescope/base/event/ActivityEvent;

    move-result-object p1

    .line 203
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/plugin/ITelescopeContext;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->broadcastEvent(Lcom/ali/telescope/base/event/Event;)V

    .line 205
    new-instance p1, Lcom/ali/telescope/internal/plugins/b/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v6, 0x6

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lcom/ali/telescope/internal/plugins/b/a;-><init>(JLjava/lang/String;Ljava/lang/String;I)V

    .line 206
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 7

    const/4 v0, 0x4

    .line 154
    invoke-static {v0, p1}, Lcom/ali/telescope/base/event/ActivityEvent;->obtain(ILandroid/app/Activity;)Lcom/ali/telescope/base/event/ActivityEvent;

    move-result-object v0

    .line 155
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/plugin/ITelescopeContext;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->broadcastEvent(Lcom/ali/telescope/base/event/Event;)V

    .line 157
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/lang/String;

    .line 158
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->e:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Ljava/lang/String;

    .line 160
    new-instance p1, Lcom/ali/telescope/internal/plugins/b/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v6, 0x4

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lcom/ali/telescope/internal/plugins/b/a;-><init>(JLjava/lang/String;Ljava/lang/String;I)V

    .line 161
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 7

    const/4 v0, 0x3

    .line 141
    invoke-static {v0, p1}, Lcom/ali/telescope/base/event/ActivityEvent;->obtain(ILandroid/app/Activity;)Lcom/ali/telescope/base/event/ActivityEvent;

    move-result-object v0

    .line 142
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/plugin/ITelescopeContext;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->broadcastEvent(Lcom/ali/telescope/base/event/Event;)V

    .line 144
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/lang/String;

    .line 145
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->e:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Ljava/lang/String;

    .line 147
    new-instance p1, Lcom/ali/telescope/internal/plugins/b/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v6, 0x3

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lcom/ali/telescope/internal/plugins/b/a;-><init>(JLjava/lang/String;Ljava/lang/String;I)V

    .line 148
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 10

    const/4 v0, 0x2

    .line 110
    invoke-static {v0, p1}, Lcom/ali/telescope/base/event/ActivityEvent;->obtain(ILandroid/app/Activity;)Lcom/ali/telescope/base/event/ActivityEvent;

    move-result-object v1

    .line 111
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/plugin/ITelescopeContext;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->broadcastEvent(Lcom/ali/telescope/base/event/Event;)V

    .line 112
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->d:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 113
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->e:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Ljava/lang/String;

    .line 115
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->c:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 116
    new-instance v9, Lcom/ali/telescope/internal/plugins/b/a;

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->c:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const/4 v7, 0x1

    move-object v2, v9

    move-object v5, v1

    move-object v6, v8

    invoke-direct/range {v2 .. v7}, Lcom/ali/telescope/internal/plugins/b/a;-><init>(JLjava/lang/String;Ljava/lang/String;I)V

    .line 117
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v2

    invoke-interface {v2, v9}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    .line 118
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->c:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    :cond_0
    new-instance v9, Lcom/ali/telescope/internal/plugins/b/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v7, 0x2

    move-object v2, v9

    move-object v5, v1

    move-object v6, v8

    invoke-direct/range {v2 .. v7}, Lcom/ali/telescope/internal/plugins/b/a;-><init>(JLjava/lang/String;Ljava/lang/String;I)V

    .line 123
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v1

    invoke-interface {v1, v9}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    .line 124
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 125
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)I

    .line 127
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 128
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    const/4 v1, 0x1

    invoke-static {p1, v1}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;Z)Z

    .line 129
    invoke-static {v0}, Lcom/ali/telescope/base/event/AppEvent;->obtain(I)Lcom/ali/telescope/base/event/AppEvent;

    move-result-object p1

    .line 130
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/plugin/ITelescopeContext;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->broadcastEvent(Lcom/ali/telescope/base/event/Event;)V

    .line 132
    new-instance p1, Lcom/ali/telescope/internal/plugins/b/b;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {p1, v0, v1, v2}, Lcom/ali/telescope/internal/plugins/b/b;-><init>(IJ)V

    .line 133
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    const-string p1, "APP ENTER FOREGROUND"

    .line 135
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const-string v0, "EventDetectPlugin"

    invoke-static {v0, p1}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 7

    const/4 v0, 0x5

    .line 167
    invoke-static {v0, p1}, Lcom/ali/telescope/base/event/ActivityEvent;->obtain(ILandroid/app/Activity;)Lcom/ali/telescope/base/event/ActivityEvent;

    move-result-object v0

    .line 168
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/plugin/ITelescopeContext;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->broadcastEvent(Lcom/ali/telescope/base/event/Event;)V

    .line 170
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/lang/String;

    .line 171
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->e:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/lang/String;

    .line 173
    new-instance v0, Lcom/ali/telescope/internal/plugins/b/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v6, 0x5

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/ali/telescope/internal/plugins/b/a;-><init>(JLjava/lang/String;Ljava/lang/String;I)V

    .line 174
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    .line 176
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 177
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/b/c;->b(Lcom/ali/telescope/internal/plugins/b/c;)I

    .line 178
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 181
    :cond_0
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/b/c;->c(Lcom/ali/telescope/internal/plugins/b/c;)I

    move-result p1

    if-gtz p1, :cond_1

    .line 182
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;I)I

    .line 183
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {p1, v0}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;Z)Z

    const/4 p1, 0x1

    .line 184
    invoke-static {p1}, Lcom/ali/telescope/base/event/AppEvent;->obtain(I)Lcom/ali/telescope/base/event/AppEvent;

    move-result-object v0

    .line 185
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/plugin/ITelescopeContext;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->broadcastEvent(Lcom/ali/telescope/base/event/Event;)V

    .line 187
    new-instance v0, Lcom/ali/telescope/internal/plugins/b/b;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, p1, v1, v2}, Lcom/ali/telescope/internal/plugins/b/b;-><init>(IJ)V

    .line 188
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/b/c$1;->a:Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/b/c;->a(Lcom/ali/telescope/internal/plugins/b/c;)Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object p1

    invoke-interface {p1, v0}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    const-string p1, "APP ENTER BACKGROUND"

    .line 190
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const-string v0, "EventDetectPlugin"

    invoke-static {v0, p1}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return-void
.end method
