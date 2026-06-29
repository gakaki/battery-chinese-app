.class public final Lcom/alipay/sdk/m/o/b;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/alipay/sdk/m/o/b$b;
    }
.end annotation


# static fields
.field public static final A0:Ljava/lang/String; = "use_sc_lck_a"

.field public static final B0:Ljava/lang/String; = "utdid_factor"

.field public static final C0:Ljava/lang/String; = "cfg_max_time"

.field public static final D0:Ljava/lang/String; = "get_oa_id"

.field public static final E0:Ljava/lang/String; = "notifyFailApp"

.field public static final F0:Ljava/lang/String; = "startactivity_in_ui_thread"

.field public static final G0:Ljava/lang/String; = "optimize_trans_activity_degrade"

.field public static final H0:Ljava/lang/String; = "register_app_degrade_2"

.field public static final I0:Ljava/lang/String; = "sdk_pre_heat"

.field public static final J0:Ljava/lang/String; = "external_sdk_data_degrade"

.field public static final K:Ljava/lang/String; = "DynCon"

.field public static final K0:Ljava/lang/String; = "local_web_pay"

.field public static final L:I = 0x2710

.field public static final L0:Ljava/lang/String; = "degrade_web_ua_version"

.field public static final M:Ljava/lang/String; = "https://h5.m.taobao.com/mlapp/olist.html"

.field public static final M0:Ljava/lang/String; = "intercept_batch"

.field public static final N:I = 0xa

.field public static final N0:Ljava/lang/String; = "debug_upgrade_warn"

.field public static final O:Z = true

.field public static final O0:Ljava/lang/String; = "fetch_config_when_register_app"

.field public static final P:Z = false

.field public static final P0:Ljava/lang/String; = "gray_log_print_performance"

.field public static final Q:Z = true

.field public static final Q0:Ljava/lang/String; = "bind_with_startActivity"

.field public static final R:Z = true

.field public static final R0:Ljava/lang/String; = "enableStartActivityFallback"

.field public static final S:Z = false

.field public static final S0:Ljava/lang/String; = "enableBindExFallback"

.field public static final T:Z = true

.field public static T0:Lcom/alipay/sdk/m/o/b; = null

.field public static final U:Z = false

.field public static final V:Z = false

.field public static final W:Z = false

.field public static final X:Z = true

.field public static final Y:Ljava/lang/String; = ""

.field public static final Z:Z = false

.field public static final a0:Z = false

.field public static final b0:I = 0x3e8

.field public static final c0:Z = true

.field public static final d0:Ljava/lang/String; = ""

.field public static final e0:Z = false

.field public static final f0:Z = false

.field public static final g0:I = 0x3e8

.field public static final h0:I = 0x4e20

.field public static final i0:Z = false

.field public static final j0:Ljava/lang/String; = "alipay_cashier_dynamic_config"

.field public static final k0:Ljava/lang/String; = "timeout"

.field public static final l0:Ljava/lang/String; = "h5_port_degrade"

.field public static final m0:Ljava/lang/String; = "st_sdk_config"

.field public static final n0:Ljava/lang/String; = "tbreturl"

.field public static final o0:Ljava/lang/String; = "launchAppSwitch"

.field public static final p0:Ljava/lang/String; = "configQueryInterval"

.field public static final q0:Ljava/lang/String; = "deg_log_mcgw"

.field public static final r0:Ljava/lang/String; = "deg_start_srv_first"

.field public static final s0:Ljava/lang/String; = "prev_jump_dual"

.field public static final t0:Ljava/lang/String; = "bind_use_imp"

.field public static final u0:Ljava/lang/String; = "bind_use_allow_activity_starts"

.field public static final v0:Ljava/lang/String; = "retry_bnd_once"

.field public static final w0:Ljava/lang/String; = "skip_trans"

.field public static final x0:Ljava/lang/String; = "start_trans"

.field public static final y0:Ljava/lang/String; = "up_before_pay"

.field public static final z0:Ljava/lang/String; = "lck_k"


# instance fields
.field public A:Ljava/lang/Boolean;

.field public B:Ljava/lang/Boolean;

.field public C:Ljava/lang/Boolean;

.field public D:Lcom/alipay/sdk/m/o/a;

.field public E:Ljava/lang/Boolean;

.field public F:Ljava/lang/Boolean;

.field public G:Lorg/json/JSONObject;

.field public H:Z

.field public I:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/alipay/sdk/m/o/b$b;",
            ">;"
        }
    .end annotation
.end field

.field public J:I

.field public a:I

.field public b:Z

.field public c:Ljava/lang/String;

.field public d:I

.field public e:Z

.field public f:Z

.field public g:Z

.field public h:Z

.field public i:Z

.field public j:Z

.field public k:Z

.field public l:Z

.field public m:Z

.field public n:Z

.field public o:Z

.field public p:Z

.field public q:Ljava/lang/String;

.field public r:Ljava/lang/String;

.field public s:Z

.field public t:Z

.field public u:Z

.field public v:I

.field public w:Z

.field public x:Ljava/lang/Boolean;

.field public y:Ljava/lang/Boolean;

.field public z:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2710

    .line 80
    iput v0, p0, Lcom/alipay/sdk/m/o/b;->a:I

    const/4 v0, 0x0

    .line 81
    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->b:Z

    .line 82
    const-string v1, "https://h5.m.taobao.com/mlapp/olist.html"

    iput-object v1, p0, Lcom/alipay/sdk/m/o/b;->c:Ljava/lang/String;

    const/16 v1, 0xa

    .line 83
    iput v1, p0, Lcom/alipay/sdk/m/o/b;->d:I

    const/4 v1, 0x1

    .line 88
    iput-boolean v1, p0, Lcom/alipay/sdk/m/o/b;->e:Z

    .line 90
    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->f:Z

    .line 97
    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->g:Z

    .line 102
    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->h:Z

    .line 104
    iput-boolean v1, p0, Lcom/alipay/sdk/m/o/b;->i:Z

    .line 106
    iput-boolean v1, p0, Lcom/alipay/sdk/m/o/b;->j:Z

    .line 111
    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->k:Z

    .line 116
    iput-boolean v1, p0, Lcom/alipay/sdk/m/o/b;->l:Z

    .line 121
    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->m:Z

    .line 126
    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->n:Z

    .line 128
    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->o:Z

    .line 133
    iput-boolean v1, p0, Lcom/alipay/sdk/m/o/b;->p:Z

    .line 138
    const-string v2, ""

    iput-object v2, p0, Lcom/alipay/sdk/m/o/b;->q:Ljava/lang/String;

    .line 143
    iput-object v2, p0, Lcom/alipay/sdk/m/o/b;->r:Ljava/lang/String;

    .line 145
    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->s:Z

    .line 147
    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->t:Z

    .line 152
    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->u:Z

    const/16 v2, 0x3e8

    .line 157
    iput v2, p0, Lcom/alipay/sdk/m/o/b;->v:I

    .line 162
    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->w:Z

    const/4 v0, 0x0

    .line 167
    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->x:Ljava/lang/Boolean;

    .line 172
    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->y:Ljava/lang/Boolean;

    .line 177
    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->z:Ljava/lang/Boolean;

    .line 182
    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->A:Ljava/lang/Boolean;

    .line 187
    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->B:Ljava/lang/Boolean;

    .line 192
    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->C:Ljava/lang/Boolean;

    .line 197
    new-instance v2, Lcom/alipay/sdk/m/o/a;

    invoke-direct {v2}, Lcom/alipay/sdk/m/o/a;-><init>()V

    iput-object v2, p0, Lcom/alipay/sdk/m/o/b;->D:Lcom/alipay/sdk/m/o/a;

    .line 202
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/alipay/sdk/m/o/b;->E:Ljava/lang/Boolean;

    .line 207
    iput-object v2, p0, Lcom/alipay/sdk/m/o/b;->F:Ljava/lang/Boolean;

    .line 218
    iput-boolean v1, p0, Lcom/alipay/sdk/m/o/b;->H:Z

    .line 225
    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->I:Ljava/util/List;

    const/4 v0, -0x1

    .line 227
    iput v0, p0, Lcom/alipay/sdk/m/o/b;->J:I

    return-void
.end method

.method public static synthetic a(Lcom/alipay/sdk/m/o/b;Lcom/alipay/sdk/m/w/a;)V
    .locals 0

    .line 2
    invoke-virtual {p0, p1}, Lcom/alipay/sdk/m/o/b;->h(Lcom/alipay/sdk/m/w/a;)V

    return-void
.end method

.method public static synthetic a(Lcom/alipay/sdk/m/o/b;Lcom/alipay/sdk/m/w/a;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/alipay/sdk/m/o/b;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;)V

    return-void
.end method

.method public static i()Lcom/alipay/sdk/m/o/b;
    .locals 1

    .line 1
    sget-object v0, Lcom/alipay/sdk/m/o/b;->T0:Lcom/alipay/sdk/m/o/b;

    if-nez v0, :cond_0

    .line 2
    new-instance v0, Lcom/alipay/sdk/m/o/b;

    invoke-direct {v0}, Lcom/alipay/sdk/m/o/b;-><init>()V

    sput-object v0, Lcom/alipay/sdk/m/o/b;->T0:Lcom/alipay/sdk/m/o/b;

    .line 3
    invoke-virtual {v0}, Lcom/alipay/sdk/m/o/b;->u()V

    .line 5
    :cond_0
    sget-object v0, Lcom/alipay/sdk/m/o/b;->T0:Lcom/alipay/sdk/m/o/b;

    return-object v0
.end method


# virtual methods
.method public A()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->b:Z

    return v0
.end method

.method public B()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->f:Z

    return v0
.end method

.method public C()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->o:Z

    return v0
.end method

.method public final D()Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 2
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->l()I

    move-result v1

    const-string v2, "timeout"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 3
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->A()Z

    move-result v1

    const-string v2, "h5_port_degrade"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 4
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->s()Ljava/lang/String;

    move-result-object v1

    const-string v2, "tbreturl"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 5
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->e()I

    move-result v1

    const-string v2, "configQueryInterval"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 6
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->m()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/alipay/sdk/m/o/b$b;->a(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object v1

    const-string v2, "launchAppSwitch"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 7
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->j()Z

    move-result v1

    const-string v2, "intercept_batch"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 8
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->g()Z

    move-result v1

    const-string v2, "deg_log_mcgw"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 9
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->h()Z

    move-result v1

    const-string v2, "deg_start_srv_first"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 10
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->o()Z

    move-result v1

    const-string v2, "prev_jump_dual"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 11
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->c()Z

    move-result v1

    const-string v2, "bind_use_imp"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 12
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->b()Z

    move-result v1

    const-string v2, "bind_use_allow_activity_starts"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 13
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->p()Z

    move-result v1

    const-string v2, "retry_bnd_once"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 14
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->r()Z

    move-result v1

    const-string v2, "skip_trans"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 15
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->C()Z

    move-result v1

    const-string v2, "start_trans"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 16
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->t()Z

    move-result v1

    const-string v2, "up_before_pay"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 17
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->q()Z

    move-result v1

    const-string v2, "use_sc_lck_a"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 18
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->k()Ljava/lang/String;

    move-result-object v1

    const-string v2, "lck_k"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 19
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->d()Ljava/lang/String;

    move-result-object v1

    const-string v2, "bind_with_startActivity"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 20
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->f()I

    move-result v1

    const-string v2, "cfg_max_time"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 21
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->z()Z

    move-result v1

    const-string v2, "get_oa_id"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 22
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->x()Z

    move-result v1

    const-string v2, "notifyFailApp"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 23
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->y()Z

    move-result v1

    const-string v2, "enableStartActivityFallback"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 24
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->w()Z

    move-result v1

    const-string v2, "enableBindExFallback"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 25
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->B()Z

    move-result v1

    const-string v2, "startactivity_in_ui_thread"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 26
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->a()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "ap_args"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 27
    iget-object v1, p0, Lcom/alipay/sdk/m/o/b;->x:Ljava/lang/Boolean;

    const-string v2, "optimize_trans_activity_degrade"

    invoke-static {v0, v2, v1}, Lcom/alipay/sdk/m/y/e;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 28
    iget-object v1, p0, Lcom/alipay/sdk/m/o/b;->y:Ljava/lang/Boolean;

    const-string v2, "register_app_degrade_2"

    invoke-static {v0, v2, v1}, Lcom/alipay/sdk/m/y/e;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 29
    iget-object v1, p0, Lcom/alipay/sdk/m/o/b;->A:Ljava/lang/Boolean;

    const-string v2, "sdk_pre_heat"

    invoke-static {v0, v2, v1}, Lcom/alipay/sdk/m/y/e;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 30
    iget-object v1, p0, Lcom/alipay/sdk/m/o/b;->B:Ljava/lang/Boolean;

    const-string v2, "external_sdk_data_degrade"

    invoke-static {v0, v2, v1}, Lcom/alipay/sdk/m/y/e;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 31
    iget-object v1, p0, Lcom/alipay/sdk/m/o/b;->C:Ljava/lang/Boolean;

    const-string v2, "local_web_pay"

    invoke-static {v0, v2, v1}, Lcom/alipay/sdk/m/y/e;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 32
    iget-object v1, p0, Lcom/alipay/sdk/m/o/b;->z:Ljava/lang/Boolean;

    const-string v2, "degrade_web_ua_version"

    invoke-static {v0, v2, v1}, Lcom/alipay/sdk/m/y/e;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 33
    iget-object v1, p0, Lcom/alipay/sdk/m/o/b;->D:Lcom/alipay/sdk/m/o/a;

    invoke-virtual {v1}, Lcom/alipay/sdk/m/o/a;->a()Ljava/lang/String;

    move-result-object v1

    const-string v2, "debug_upgrade_warn"

    invoke-static {v0, v2, v1}, Lcom/alipay/sdk/m/y/e;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    iget-object v1, p0, Lcom/alipay/sdk/m/o/b;->E:Ljava/lang/Boolean;

    const-string v2, "fetch_config_when_register_app"

    invoke-static {v0, v2, v1}, Lcom/alipay/sdk/m/y/e;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 35
    iget-object v1, p0, Lcom/alipay/sdk/m/o/b;->F:Ljava/lang/Boolean;

    const-string v2, "gray_log_print_performance"

    invoke-static {v0, v2, v1}, Lcom/alipay/sdk/m/y/e;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Boolean;)V

    return-object v0
.end method

.method public a()Lorg/json/JSONObject;
    .locals 1

    .line 3
    iget-object v0, p0, Lcom/alipay/sdk/m/o/b;->G:Lorg/json/JSONObject;

    return-object v0
.end method

.method public a(Lcom/alipay/sdk/m/w/a;Landroid/content/Context;ZI)V
    .locals 8

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "oncfg|"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "biz"

    invoke-static {p1, v1, v0}, Lcom/alipay/sdk/m/m/a;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    new-instance v2, Lcom/alipay/sdk/m/o/b$a;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/alipay/sdk/m/o/b$a;-><init>(Lcom/alipay/sdk/m/o/b;Lcom/alipay/sdk/m/w/a;Landroid/content/Context;ZI)V

    if-eqz v6, :cond_1

    .line 115
    invoke-static {}, Lcom/alipay/sdk/m/y/o;->h()Z

    move-result p1

    if-nez p1, :cond_1

    .line 116
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->f()I

    move-result p1

    int-to-long p2, p1

    .line 117
    const-string p4, "AlipayDCPBlok"

    invoke-static {p2, p3, v2, p4}, Lcom/alipay/sdk/m/y/o;->a(JLjava/lang/Runnable;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 119
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, ""

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "LogAppFetchConfigTimeout"

    invoke-static {v4, v1, p2, p1}, Lcom/alipay/sdk/m/m/a;->b(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    .line 122
    :cond_1
    new-instance p1, Ljava/lang/Thread;

    invoke-direct {p1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 123
    const-string p2, "AlipayDCP"

    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 124
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;)V
    .locals 1

    .line 16
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 21
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 22
    const-string p2, "st_sdk_config"

    invoke-virtual {v0, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 23
    invoke-static {p1, v0}, Lcom/alipay/sdk/m/y/a;->a(Lcom/alipay/sdk/m/w/a;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    .line 24
    invoke-static {p1, p2, v0}, Lcom/alipay/sdk/m/y/a;->a(Lcom/alipay/sdk/m/w/a;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    if-eqz p2, :cond_1

    .line 26
    invoke-virtual {p0, p2}, Lcom/alipay/sdk/m/o/b;->a(Lorg/json/JSONObject;)V

    return-void

    .line 28
    :cond_1
    const-string p1, "DynCon"

    const-string p2, "empty config"

    invoke-static {p1, p2}, Lcom/alipay/sdk/m/y/f;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 31
    invoke-static {p1}, Lcom/alipay/sdk/m/y/f;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 130
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "|"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "biz"

    const-string v0, "getConfig"

    invoke-static {p1, p3, v0, p2}, Lcom/alipay/sdk/m/m/a;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 1

    .line 7
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 12
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 13
    invoke-virtual {p0, v0}, Lcom/alipay/sdk/m/o/b;->a(Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 15
    invoke-static {p1}, Lcom/alipay/sdk/m/y/f;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final a(Lorg/json/JSONObject;)V
    .locals 4

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "readFromJson:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mspl"

    invoke-static {v1, v0}, Lcom/alipay/sdk/m/y/f;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    const-string v0, "timeout"

    const/16 v1, 0x2710

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/alipay/sdk/m/o/b;->a:I

    .line 34
    const-string v0, "h5_port_degrade"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->b:Z

    .line 35
    const-string v0, "tbreturl"

    const-string v2, "https://h5.m.taobao.com/mlapp/olist.html"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->c:Ljava/lang/String;

    .line 36
    const-string v0, "configQueryInterval"

    const/16 v2, 0xa

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/alipay/sdk/m/o/b;->d:I

    .line 37
    const-string v0, "launchAppSwitch"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/alipay/sdk/m/o/b$b;->a(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->I:Ljava/util/List;

    .line 38
    const-string v0, "intercept_batch"

    const/4 v2, 0x1

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->e:Z

    .line 39
    const-string v0, "deg_log_mcgw"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->h:Z

    .line 40
    const-string v0, "deg_start_srv_first"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->i:Z

    .line 41
    const-string v0, "prev_jump_dual"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->j:Z

    .line 42
    const-string v0, "bind_use_imp"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->k:Z

    .line 43
    const-string v0, "bind_use_allow_activity_starts"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->l:Z

    .line 44
    const-string v0, "retry_bnd_once"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->m:Z

    .line 45
    const-string v0, "skip_trans"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->n:Z

    .line 46
    const-string v0, "start_trans"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->o:Z

    .line 47
    const-string v0, "up_before_pay"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->p:Z

    .line 48
    const-string v0, "lck_k"

    const-string v3, ""

    invoke-virtual {p1, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->q:Ljava/lang/String;

    .line 49
    const-string v0, "use_sc_lck_a"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->u:Z

    .line 50
    const-string v0, "notifyFailApp"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->w:Z

    .line 51
    const-string v0, "bind_with_startActivity"

    invoke-virtual {p1, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->r:Ljava/lang/String;

    .line 52
    const-string v0, "cfg_max_time"

    const/16 v3, 0x3e8

    invoke-virtual {p1, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/alipay/sdk/m/o/b;->v:I

    .line 53
    const-string v0, "get_oa_id"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->H:Z

    .line 54
    const-string v0, "enableStartActivityFallback"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->s:Z

    .line 55
    const-string v0, "enableBindExFallback"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->t:Z

    .line 56
    const-string v0, "startactivity_in_ui_thread"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->f:Z

    .line 57
    const-string v0, "ap_args"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->G:Lorg/json/JSONObject;

    .line 58
    const-string v0, "optimize_trans_activity_degrade"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 59
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->x:Ljava/lang/Boolean;

    goto :goto_0

    .line 61
    :cond_0
    iput-object v3, p0, Lcom/alipay/sdk/m/o/b;->x:Ljava/lang/Boolean;

    .line 63
    :goto_0
    const-string v0, "register_app_degrade_2"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 64
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->y:Ljava/lang/Boolean;

    goto :goto_1

    .line 66
    :cond_1
    iput-object v3, p0, Lcom/alipay/sdk/m/o/b;->y:Ljava/lang/Boolean;

    .line 68
    :goto_1
    const-string v0, "sdk_pre_heat"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 69
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->A:Ljava/lang/Boolean;

    goto :goto_2

    .line 71
    :cond_2
    iput-object v3, p0, Lcom/alipay/sdk/m/o/b;->A:Ljava/lang/Boolean;

    .line 73
    :goto_2
    const-string v0, "external_sdk_data_degrade"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 74
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->B:Ljava/lang/Boolean;

    goto :goto_3

    .line 76
    :cond_3
    iput-object v3, p0, Lcom/alipay/sdk/m/o/b;->B:Ljava/lang/Boolean;

    .line 78
    :goto_3
    const-string v0, "local_web_pay"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 79
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->C:Ljava/lang/Boolean;

    goto :goto_4

    .line 81
    :cond_4
    iput-object v3, p0, Lcom/alipay/sdk/m/o/b;->C:Ljava/lang/Boolean;

    .line 83
    :goto_4
    const-string v0, "degrade_web_ua_version"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 84
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->z:Ljava/lang/Boolean;

    goto :goto_5

    .line 86
    :cond_5
    iput-object v3, p0, Lcom/alipay/sdk/m/o/b;->z:Ljava/lang/Boolean;

    .line 88
    :goto_5
    iget-object v0, p0, Lcom/alipay/sdk/m/o/b;->D:Lcom/alipay/sdk/m/o/a;

    const-string v2, "debug_upgrade_warn"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/alipay/sdk/m/o/a;->a(Ljava/lang/String;)V

    .line 89
    const-string v0, "fetch_config_when_register_app"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 90
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/alipay/sdk/m/o/b;->E:Ljava/lang/Boolean;

    goto :goto_6

    .line 92
    :cond_6
    iput-object v3, p0, Lcom/alipay/sdk/m/o/b;->E:Ljava/lang/Boolean;

    .line 94
    :goto_6
    const-string v0, "gray_log_print_performance"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 95
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/alipay/sdk/m/o/b;->F:Ljava/lang/Boolean;

    return-void

    .line 97
    :cond_7
    iput-object v3, p0, Lcom/alipay/sdk/m/o/b;->F:Ljava/lang/Boolean;

    return-void
.end method

.method public a(Z)V
    .locals 0

    .line 6
    iput-boolean p1, p0, Lcom/alipay/sdk/m/o/b;->g:Z

    return-void
.end method

.method public a(Landroid/content/Context;I)Z
    .locals 3

    .line 125
    iget v0, p0, Lcom/alipay/sdk/m/o/b;->J:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 126
    invoke-static {}, Lcom/alipay/sdk/m/y/o;->a()I

    move-result v0

    iput v0, p0, Lcom/alipay/sdk/m/o/b;->J:I

    .line 127
    invoke-static {}, Lcom/alipay/sdk/m/w/a;->f()Lcom/alipay/sdk/m/w/a;

    move-result-object v0

    iget v1, p0, Lcom/alipay/sdk/m/o/b;->J:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "utdid_factor"

    invoke-static {v0, p1, v2, v1}, Lcom/alipay/sdk/m/y/k;->b(Lcom/alipay/sdk/m/w/a;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    :cond_0
    iget p1, p0, Lcom/alipay/sdk/m/o/b;->J:I

    if-ge p1, p2, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public a(Lcom/alipay/sdk/m/w/a;)Z
    .locals 2

    .line 4
    iget-object v0, p0, Lcom/alipay/sdk/m/o/b;->B:Ljava/lang/Boolean;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "external_sdk_data_degrade"

    invoke-virtual {p0, p1, v1, v0}, Lcom/alipay/sdk/m/o/b;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    iget-object p1, p0, Lcom/alipay/sdk/m/o/b;->B:Ljava/lang/Boolean;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public b()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->l:Z

    return v0
.end method

.method public b(Lcom/alipay/sdk/m/w/a;)Z
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/alipay/sdk/m/o/b;->x:Ljava/lang/Boolean;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "optimize_trans_activity_degrade"

    invoke-virtual {p0, p1, v1, v0}, Lcom/alipay/sdk/m/o/b;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    iget-object p1, p0, Lcom/alipay/sdk/m/o/b;->x:Ljava/lang/Boolean;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public c()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->k:Z

    return v0
.end method

.method public c(Lcom/alipay/sdk/m/w/a;)Z
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/alipay/sdk/m/o/b;->y:Ljava/lang/Boolean;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "register_app_degrade_2"

    invoke-virtual {p0, p1, v1, v0}, Lcom/alipay/sdk/m/o/b;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    iget-object p1, p0, Lcom/alipay/sdk/m/o/b;->y:Ljava/lang/Boolean;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public d()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/alipay/sdk/m/o/b;->r:Ljava/lang/String;

    return-object v0
.end method

.method public d(Lcom/alipay/sdk/m/w/a;)Z
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/alipay/sdk/m/o/b;->E:Ljava/lang/Boolean;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "fetch_config_when_register_app"

    invoke-virtual {p0, p1, v1, v0}, Lcom/alipay/sdk/m/o/b;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    iget-object p1, p0, Lcom/alipay/sdk/m/o/b;->E:Ljava/lang/Boolean;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public e()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/alipay/sdk/m/o/b;->d:I

    return v0
.end method

.method public e(Lcom/alipay/sdk/m/w/a;)Z
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/alipay/sdk/m/o/b;->F:Ljava/lang/Boolean;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "gray_log_print_performance"

    invoke-virtual {p0, p1, v1, v0}, Lcom/alipay/sdk/m/o/b;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    iget-object p1, p0, Lcom/alipay/sdk/m/o/b;->F:Ljava/lang/Boolean;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final f()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/alipay/sdk/m/o/b;->v:I

    return v0
.end method

.method public f(Lcom/alipay/sdk/m/w/a;)Z
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/alipay/sdk/m/o/b;->C:Ljava/lang/Boolean;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "local_web_pay"

    invoke-virtual {p0, p1, v1, v0}, Lcom/alipay/sdk/m/o/b;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    iget-object p1, p0, Lcom/alipay/sdk/m/o/b;->C:Ljava/lang/Boolean;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public g()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->h:Z

    return v0
.end method

.method public g(Lcom/alipay/sdk/m/w/a;)Z
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/alipay/sdk/m/o/b;->A:Ljava/lang/Boolean;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "sdk_pre_heat"

    invoke-virtual {p0, p1, v1, v0}, Lcom/alipay/sdk/m/o/b;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    iget-object p1, p0, Lcom/alipay/sdk/m/o/b;->A:Ljava/lang/Boolean;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final h(Lcom/alipay/sdk/m/w/a;)V
    .locals 3

    .line 2
    :try_start_0
    invoke-virtual {p0}, Lcom/alipay/sdk/m/o/b;->D()Lorg/json/JSONObject;

    move-result-object v0

    .line 5
    invoke-static {}, Lcom/alipay/sdk/m/w/b;->c()Lcom/alipay/sdk/m/w/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/alipay/sdk/m/w/b;->b()Landroid/content/Context;

    move-result-object v1

    .line 6
    const-string v2, "alipay_cashier_dynamic_config"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v1, v2, v0}, Lcom/alipay/sdk/m/y/k;->b(Lcom/alipay/sdk/m/w/a;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 8
    invoke-static {p1}, Lcom/alipay/sdk/m/y/f;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public h()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->i:Z

    return v0
.end method

.method public j()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->e:Z

    return v0
.end method

.method public k()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/alipay/sdk/m/o/b;->q:Ljava/lang/String;

    return-object v0
.end method

.method public l()I
    .locals 3

    .line 1
    iget v0, p0, Lcom/alipay/sdk/m/o/b;->a:I

    const/16 v1, 0x3e8

    const-string v2, "DynCon"

    if-lt v0, v1, :cond_1

    const/16 v1, 0x4e20

    if-le v0, v1, :cond_0

    goto :goto_0

    .line 5
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "time = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/alipay/sdk/m/o/b;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/alipay/sdk/m/y/f;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    iget v0, p0, Lcom/alipay/sdk/m/o/b;->a:I

    return v0

    .line 7
    :cond_1
    :goto_0
    const-string v0, "time(def) = 10000"

    invoke-static {v2, v0}, Lcom/alipay/sdk/m/y/f;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x2710

    return v0
.end method

.method public m()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/alipay/sdk/m/o/b$b;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/alipay/sdk/m/o/b;->I:Ljava/util/List;

    return-object v0
.end method

.method public n()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/alipay/sdk/m/o/b;->D:Lcom/alipay/sdk/m/o/a;

    invoke-virtual {v0}, Lcom/alipay/sdk/m/o/a;->b()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public o()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->j:Z

    return v0
.end method

.method public p()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->m:Z

    return v0
.end method

.method public q()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->u:Z

    return v0
.end method

.method public r()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->n:Z

    return v0
.end method

.method public s()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/alipay/sdk/m/o/b;->c:Ljava/lang/String;

    return-object v0
.end method

.method public t()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->p:Z

    return v0
.end method

.method public u()V
    .locals 5

    .line 1
    invoke-static {}, Lcom/alipay/sdk/m/w/b;->c()Lcom/alipay/sdk/m/w/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/alipay/sdk/m/w/b;->b()Landroid/content/Context;

    move-result-object v0

    .line 2
    invoke-static {}, Lcom/alipay/sdk/m/w/a;->f()Lcom/alipay/sdk/m/w/a;

    move-result-object v1

    const-string v2, "alipay_cashier_dynamic_config"

    const/4 v3, 0x0

    invoke-static {v1, v0, v2, v3}, Lcom/alipay/sdk/m/y/k;->a(Lcom/alipay/sdk/m/w/a;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3
    invoke-static {}, Lcom/alipay/sdk/m/w/a;->f()Lcom/alipay/sdk/m/w/a;

    move-result-object v2

    const-string v3, "utdid_factor"

    const-string v4, "-1"

    invoke-static {v2, v0, v3, v4}, Lcom/alipay/sdk/m/y/k;->a(Lcom/alipay/sdk/m/w/a;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 5
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/alipay/sdk/m/o/b;->J:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 9
    :catch_0
    invoke-virtual {p0, v1}, Lcom/alipay/sdk/m/o/b;->a(Ljava/lang/String;)V

    return-void
.end method

.method public v()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/alipay/sdk/m/o/b;->z:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public w()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->t:Z

    return v0
.end method

.method public x()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->w:Z

    return v0
.end method

.method public y()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->s:Z

    return v0
.end method

.method public z()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/alipay/sdk/m/o/b;->H:Z

    return v0
.end method
