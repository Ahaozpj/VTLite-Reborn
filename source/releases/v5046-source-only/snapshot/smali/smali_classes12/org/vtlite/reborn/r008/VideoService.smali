.class public final Lorg/vtlite/reborn/r008/VideoService;
.super Landroid/app/Service;
.source "VideoService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/vtlite/reborn/r008/VideoService$Api26;
    }
.end annotation


# static fields
.field static final CHANNEL:Ljava/lang/String; = "reborn_r008_video"

.field static final NOTICE:I = 0x52303038


# instance fields
.field private bound:Lorg/vtlite/reborn/r008/VideoModes$Session;

.field private deliveredStartId:I

.field private displayed:I

.field private lastState:J

.field private media:Landroid/media/session/MediaSession;

.field private renewed:J

.field private wake:Landroid/os/PowerManager$WakeLock;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 7
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 13
    const/4 v0, -0x1

    iput v0, p0, Lorg/vtlite/reborn/r008/VideoService;->displayed:I

    .line 14
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lorg/vtlite/reborn/r008/VideoService;->lastState:J

    return-void
.end method

.method static synthetic access$000(Lorg/vtlite/reborn/r008/VideoService;)Lorg/vtlite/reborn/r008/VideoModes$Session;
    .registers 1

    .line 7
    iget-object p0, p0, Lorg/vtlite/reborn/r008/VideoService;->bound:Lorg/vtlite/reborn/r008/VideoModes$Session;

    return-object p0
.end method

.method static synthetic access$102(Lorg/vtlite/reborn/r008/VideoService;J)J
    .registers 3

    .line 7
    iput-wide p1, p0, Lorg/vtlite/reborn/r008/VideoService;->lastState:J

    return-wide p1
.end method

.method static begin(Lorg/vtlite/reborn/r008/VideoModes$Session;)Z
    .registers 5

    .line 22
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    const-class v3, Lorg/vtlite/reborn/r008/VideoService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "r008.token"

    iget-object v3, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->token:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 23
    iget-object p0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    invoke-virtual {p0, v1}, Lcom/vk/video/VideoActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    move-result-object p0
    :try_end_18
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_18} :catch_1c

    if-eqz p0, :cond_1b

    const/4 v0, 0x1

    :cond_1b
    return v0

    .line 24
    :catch_1c
    move-exception p0

    return v0
.end method

.method private clean()V
    .registers 4

    .line 127
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoService;->bound:Lorg/vtlite/reborn/r008/VideoModes$Session;

    .line 128
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/vtlite/reborn/r008/VideoService;->bound:Lorg/vtlite/reborn/r008/VideoModes$Session;

    .line 129
    if-eqz v0, :cond_d

    iget-object v2, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->service:Lorg/vtlite/reborn/r008/VideoService;

    if-ne v2, p0, :cond_d

    iput-object v1, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->service:Lorg/vtlite/reborn/r008/VideoService;

    .line 130
    :cond_d
    :try_start_d
    invoke-direct {p0}, Lorg/vtlite/reborn/r008/VideoService;->freeWake()V
    :try_end_10
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_10} :catch_11

    goto :goto_12

    :catch_11
    move-exception v0

    .line 131
    :goto_12
    iput-object v1, p0, Lorg/vtlite/reborn/r008/VideoService;->wake:Landroid/os/PowerManager$WakeLock;

    .line 132
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoService;->media:Landroid/media/session/MediaSession;

    .line 133
    iput-object v1, p0, Lorg/vtlite/reborn/r008/VideoService;->media:Landroid/media/session/MediaSession;

    .line 134
    if-eqz v0, :cond_25

    .line 135
    const/4 v1, 0x0

    :try_start_1b
    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setActive(Z)V
    :try_end_1e
    .catch Ljava/lang/RuntimeException; {:try_start_1b .. :try_end_1e} :catch_1f

    goto :goto_20

    :catch_1f
    move-exception v1

    .line 136
    :goto_20
    :try_start_20
    invoke-virtual {v0}, Landroid/media/session/MediaSession;->release()V
    :try_end_23
    .catch Ljava/lang/RuntimeException; {:try_start_20 .. :try_end_23} :catch_24

    goto :goto_25

    :catch_24
    move-exception v0

    .line 138
    :cond_25
    :goto_25
    const/4 v0, -0x1

    iput v0, p0, Lorg/vtlite/reborn/r008/VideoService;->displayed:I

    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lorg/vtlite/reborn/r008/VideoService;->lastState:J

    .line 139
    return-void
.end method

.method private end(I)V
    .registers 3

    .line 141
    invoke-direct {p0}, Lorg/vtlite/reborn/r008/VideoService;->clean()V

    .line 142
    const/4 v0, 0x1

    :try_start_4
    invoke-virtual {p0, v0}, Lorg/vtlite/reborn/r008/VideoService;->stopForeground(Z)V
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_7} :catch_8

    goto :goto_9

    :catch_8
    move-exception v0

    .line 143
    :goto_9
    invoke-virtual {p0, p1}, Lorg/vtlite/reborn/r008/VideoService;->stopSelfResult(I)Z

    .line 144
    return-void
.end method

.method private freeWake()V
    .registers 2

    .line 125
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoService;->wake:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoService;->wake:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoService;->wake:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_11
    return-void
.end method

.method private reject(Lorg/vtlite/reborn/r008/VideoModes$Session;I)V
    .registers 7

    .line 81
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_e

    iget-object v2, p1, Lorg/vtlite/reborn/r008/VideoModes$Session;->service:Lorg/vtlite/reborn/r008/VideoService;

    if-eqz v2, :cond_c

    iget-object v2, p1, Lorg/vtlite/reborn/r008/VideoModes$Session;->service:Lorg/vtlite/reborn/r008/VideoService;

    if-ne v2, p0, :cond_e

    :cond_c
    const/4 v2, 0x1

    goto :goto_f

    :cond_e
    const/4 v2, 0x0

    .line 83
    :goto_f
    :try_start_f
    iget-object v3, p0, Lorg/vtlite/reborn/r008/VideoService;->bound:Lorg/vtlite/reborn/r008/VideoModes$Session;

    if-eq v3, p1, :cond_17

    iget-object v3, p0, Lorg/vtlite/reborn/r008/VideoService;->bound:Lorg/vtlite/reborn/r008/VideoModes$Session;

    if-nez v3, :cond_1a

    :cond_17
    invoke-direct {p0, p2}, Lorg/vtlite/reborn/r008/VideoService;->end(I)V
    :try_end_1a
    .catchall {:try_start_f .. :try_end_1a} :catchall_20

    .line 85
    :cond_1a
    if-eqz v2, :cond_1f

    invoke-virtual {p1, v0, v1}, Lorg/vtlite/reborn/r008/VideoModes$Session;->stop(ZZ)V

    .line 87
    :cond_1f
    return-void

    .line 85
    :catchall_20
    move-exception p2

    if-eqz v2, :cond_26

    invoke-virtual {p1, v0, v1}, Lorg/vtlite/reborn/r008/VideoModes$Session;->stop(ZZ)V

    .line 86
    :cond_26
    throw p2
.end method


# virtual methods
.method notice(Z)Landroid/app/Notification;
    .registers 7

    .line 89
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoService;->bound:Lorg/vtlite/reborn/r008/VideoModes$Session;

    .line 90
    iget-object v1, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->toggle:Landroid/app/PendingIntent;

    if-nez v1, :cond_e

    const-string v1, "TOGGLE"

    invoke-virtual {v0, v1}, Lorg/vtlite/reborn/r008/VideoModes$Session;->action(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v1

    iput-object v1, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->toggle:Landroid/app/PendingIntent;

    .line 91
    :cond_e
    iget-object v1, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->stop:Landroid/app/PendingIntent;

    if-nez v1, :cond_1a

    const-string v1, "STOP"

    invoke-virtual {v0, v1}, Lorg/vtlite/reborn/r008/VideoModes$Session;->action(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v1

    iput-object v1, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->stop:Landroid/app/PendingIntent;

    .line 92
    :cond_1a
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_28

    new-instance v1, Landroid/app/Notification$Builder;

    const-string v2, "reborn_r008_video"

    invoke-direct {v1, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_2d

    :cond_28
    new-instance v1, Landroid/app/Notification$Builder;

    invoke-direct {v1, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 93
    :goto_2d
    const v2, 0x1080024

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v3, "VTLite Reborn"

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 94
    const-string v3, "\u0424\u043e\u043d\u043e\u0432\u043e\u0435 \u0432\u0438\u0434\u0435\u043e"

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 95
    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v0}, Lorg/vtlite/reborn/r008/VideoModes$Session;->open()Landroid/app/PendingIntent;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v1

    iget-object v4, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->stop:Landroid/app/PendingIntent;

    invoke-virtual {v1, v4}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 96
    if-eqz p1, :cond_60

    const v2, 0x1080023

    :cond_60
    if-eqz p1, :cond_65

    const-string p1, "\u041f\u0430\u0443\u0437\u0430"

    goto :goto_67

    :cond_65
    const-string p1, "\u0418\u0433\u0440\u0430\u0442\u044c"

    :goto_67
    iget-object v4, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->toggle:Landroid/app/PendingIntent;

    invoke-virtual {v1, v2, p1, v4}, Landroid/app/Notification$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object v0, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->stop:Landroid/app/PendingIntent;

    .line 97
    const v1, 0x1080038

    const-string v2, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-virtual {p1, v1, v2, v0}, Landroid/app/Notification$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance v0, Landroid/app/Notification$MediaStyle;

    invoke-direct {v0}, Landroid/app/Notification$MediaStyle;-><init>()V

    iget-object v1, p0, Lorg/vtlite/reborn/r008/VideoService;->media:Landroid/media/session/MediaSession;

    .line 98
    invoke-virtual {v1}, Landroid/media/session/MediaSession;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$MediaStyle;->setMediaSession(Landroid/media/session/MediaSession$Token;)Landroid/app/Notification$MediaStyle;

    move-result-object v0

    const/4 v1, 0x0

    filled-new-array {v1, v3}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$MediaStyle;->setShowActionsInCompactView([I)Landroid/app/Notification$MediaStyle;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 99
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    .line 93
    return-object p1
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    .line 31
    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .registers 5

    .line 149
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoService;->bound:Lorg/vtlite/reborn/r008/VideoModes$Session;

    .line 150
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_c

    iget-object v3, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->service:Lorg/vtlite/reborn/r008/VideoService;

    if-ne v3, p0, :cond_c

    const/4 v3, 0x1

    goto :goto_d

    :cond_c
    const/4 v3, 0x0

    .line 151
    :goto_d
    invoke-direct {p0}, Lorg/vtlite/reborn/r008/VideoService;->clean()V

    .line 152
    if-eqz v3, :cond_1b

    :try_start_12
    invoke-virtual {v0, v1, v2}, Lorg/vtlite/reborn/r008/VideoModes$Session;->stop(ZZ)V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_16

    goto :goto_1b

    .line 153
    :catchall_16
    move-exception v0

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    throw v0

    :cond_1b
    :goto_1b
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 154
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 10

    .line 33
    iput p3, p0, Lorg/vtlite/reborn/r008/VideoService;->deliveredStartId:I

    .line 34
    nop

    .line 36
    const/4 p2, 0x2

    const/4 v0, 0x0

    if-nez p1, :cond_9

    move-object p1, v0

    goto :goto_f

    :cond_9
    :try_start_9
    const-string v1, "r008.token"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_f
    invoke-static {p1}, Lorg/vtlite/reborn/r008/VideoModes;->find(Ljava/lang/String;)Lorg/vtlite/reborn/r008/VideoModes$Session;

    move-result-object v0

    .line 37
    if-eqz v0, :cond_dc

    iget p1, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->mode:I

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1c

    goto/16 :goto_dc

    .line 41
    :cond_1c
    invoke-virtual {v0}, Lorg/vtlite/reborn/r008/VideoModes$Session;->allowed()Z

    move-result p1

    if-eqz p1, :cond_d8

    iget-object p1, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->service:Lorg/vtlite/reborn/r008/VideoService;

    if-nez p1, :cond_35

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->created:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xfa0

    cmp-long p1, v2, v4

    if-ltz p1, :cond_35

    goto/16 :goto_d8

    .line 45
    :cond_35
    iget-object p1, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->service:Lorg/vtlite/reborn/r008/VideoService;

    if-eqz p1, :cond_45

    iget-object p1, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->service:Lorg/vtlite/reborn/r008/VideoService;

    if-eq p1, p0, :cond_45

    .line 46
    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoService;->bound:Lorg/vtlite/reborn/r008/VideoModes$Session;

    if-nez p1, :cond_44

    invoke-virtual {p0, p3}, Lorg/vtlite/reborn/r008/VideoService;->stopSelfResult(I)Z

    .line 47
    :cond_44
    return p2

    .line 49
    :cond_45
    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoService;->bound:Lorg/vtlite/reborn/r008/VideoModes$Session;

    if-eqz p1, :cond_53

    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoService;->bound:Lorg/vtlite/reborn/r008/VideoModes$Session;

    if-eq p1, v0, :cond_53

    .line 50
    invoke-direct {p0}, Lorg/vtlite/reborn/r008/VideoService;->clean()V

    .line 51
    invoke-virtual {p0, v1}, Lorg/vtlite/reborn/r008/VideoService;->stopForeground(Z)V

    .line 53
    :cond_53
    const-string p1, "notification"

    invoke-virtual {p0, p1}, Lorg/vtlite/reborn/r008/VideoService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;
    :try_end_5b
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_5b} :catch_e4

    .line 54
    const-string v2, "Media controls unavailable"

    if-eqz p1, :cond_d2

    .line 55
    :try_start_5f
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1a

    if-lt v3, v4, :cond_68

    invoke-static {p1}, Lorg/vtlite/reborn/r008/VideoService$Api26;->channel(Landroid/app/NotificationManager;)V

    .line 56
    :cond_68
    invoke-static {p0}, Lorg/vtlite/reborn/r008/VideoModes;->notices(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_cc

    .line 57
    iput-object v0, p0, Lorg/vtlite/reborn/r008/VideoService;->bound:Lorg/vtlite/reborn/r008/VideoModes$Session;

    .line 58
    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoService;->media:Landroid/media/session/MediaSession;

    if-nez p1, :cond_9e

    .line 59
    new-instance p1, Landroid/media/session/MediaSession;

    const-string v2, "RebornVideoR008"

    invoke-direct {p1, p0, v2}, Landroid/media/session/MediaSession;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object p1, p0, Lorg/vtlite/reborn/r008/VideoService;->media:Landroid/media/session/MediaSession;

    .line 60
    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoService;->media:Landroid/media/session/MediaSession;

    invoke-virtual {v0}, Lorg/vtlite/reborn/r008/VideoModes$Session;->open()Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/media/session/MediaSession;->setSessionActivity(Landroid/app/PendingIntent;)V

    .line 61
    nop

    .line 62
    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoService;->media:Landroid/media/session/MediaSession;

    new-instance v2, Lorg/vtlite/reborn/r008/VideoService$1;

    invoke-direct {v2, p0, v0}, Lorg/vtlite/reborn/r008/VideoService$1;-><init>(Lorg/vtlite/reborn/r008/VideoService;Lorg/vtlite/reborn/r008/VideoModes$Session;)V

    sget-object v3, Lorg/vtlite/reborn/r008/VideoModes;->MAIN:Landroid/os/Handler;

    invoke-virtual {p1, v2, v3}, Landroid/media/session/MediaSession;->setCallback(Landroid/media/session/MediaSession$Callback;Landroid/os/Handler;)V

    .line 69
    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoService;->media:Landroid/media/session/MediaSession;

    const/4 v2, 0x3

    invoke-virtual {p1, v2}, Landroid/media/session/MediaSession;->setFlags(I)V

    .line 70
    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoService;->media:Landroid/media/session/MediaSession;

    invoke-virtual {p1, v1}, Landroid/media/session/MediaSession;->setActive(Z)V

    .line 72
    :cond_9e
    iget-object p1, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    invoke-virtual {p1}, Lcom/vk/libvideo/autoplay/VideoAutoPlay;->o()Lcom/vk/media/player/ExoPlayerBase;

    move-result-object p1

    const/4 v2, 0x0

    if-eqz p1, :cond_b5

    iget-object p1, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    invoke-virtual {p1}, Lcom/vk/libvideo/autoplay/VideoAutoPlay;->o()Lcom/vk/media/player/ExoPlayerBase;

    move-result-object p1

    invoke-virtual {p1}, Lcom/vk/media/player/ExoPlayerBase;->C()Z

    move-result p1

    if-eqz p1, :cond_b5

    const/4 p1, 0x1

    goto :goto_b6

    :cond_b5
    const/4 p1, 0x0

    .line 73
    :goto_b6
    invoke-virtual {p0, p1}, Lorg/vtlite/reborn/r008/VideoService;->notice(Z)Landroid/app/Notification;

    move-result-object v3

    const v4, 0x52303038

    invoke-virtual {p0, v4, v3}, Lorg/vtlite/reborn/r008/VideoService;->startForeground(ILandroid/app/Notification;)V

    .line 74
    if-eqz p1, :cond_c3

    goto :goto_c4

    :cond_c3
    const/4 v1, 0x0

    :goto_c4
    iput v1, p0, Lorg/vtlite/reborn/r008/VideoService;->displayed:I

    .line 75
    iput-object p0, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->service:Lorg/vtlite/reborn/r008/VideoService;

    .line 76
    invoke-virtual {v0}, Lorg/vtlite/reborn/r008/VideoModes$Session;->tick()V

    .line 77
    goto :goto_e8

    .line 56
    :cond_cc
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 54
    :cond_d2
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 42
    :cond_d8
    :goto_d8
    invoke-direct {p0, v0, p3}, Lorg/vtlite/reborn/r008/VideoService;->reject(Lorg/vtlite/reborn/r008/VideoModes$Session;I)V

    .line 43
    return p2

    .line 38
    :cond_dc
    :goto_dc
    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoService;->bound:Lorg/vtlite/reborn/r008/VideoModes$Session;

    if-nez p1, :cond_e3

    invoke-virtual {p0, p3}, Lorg/vtlite/reborn/r008/VideoService;->stopSelfResult(I)Z
    :try_end_e3
    .catch Ljava/lang/RuntimeException; {:try_start_5f .. :try_end_e3} :catch_e4

    .line 39
    :cond_e3
    return p2

    .line 77
    :catch_e4
    move-exception p1

    invoke-direct {p0, v0, p3}, Lorg/vtlite/reborn/r008/VideoService;->reject(Lorg/vtlite/reborn/r008/VideoModes$Session;I)V

    .line 78
    :goto_e8
    return p2
.end method

.method release(Lorg/vtlite/reborn/r008/VideoModes$Session;)V
    .registers 3

    .line 146
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoService;->bound:Lorg/vtlite/reborn/r008/VideoModes$Session;

    if-ne v0, p1, :cond_d

    iget-object p1, p1, Lorg/vtlite/reborn/r008/VideoModes$Session;->service:Lorg/vtlite/reborn/r008/VideoService;

    if-ne p1, p0, :cond_d

    iget p1, p0, Lorg/vtlite/reborn/r008/VideoService;->deliveredStartId:I

    invoke-direct {p0, p1}, Lorg/vtlite/reborn/r008/VideoService;->end(I)V

    .line 147
    :cond_d
    return-void
.end method

.method sync(ZIJ)V
    .registers 18

    .line 102
    move-object v1, p0

    move v0, p1

    move-wide/from16 v9, p3

    iget-object v2, v1, Lorg/vtlite/reborn/r008/VideoService;->media:Landroid/media/session/MediaSession;

    if-eqz v2, :cond_c3

    iget-object v2, v1, Lorg/vtlite/reborn/r008/VideoService;->bound:Lorg/vtlite/reborn/r008/VideoModes$Session;

    if-nez v2, :cond_e

    goto/16 :goto_c3

    .line 104
    :cond_e
    :try_start_e
    iget-wide v2, v1, Lorg/vtlite/reborn/r008/VideoService;->lastState:J

    const-wide/high16 v4, -0x8000000000000000L

    const/4 v11, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_27

    iget v2, v1, Lorg/vtlite/reborn/r008/VideoService;->displayed:I

    if-ne v2, v0, :cond_27

    if-eqz v0, :cond_54

    iget-wide v2, v1, Lorg/vtlite/reborn/r008/VideoService;->lastState:J

    sub-long v2, v9, v2

    const-wide/16 v4, 0x1388

    cmp-long v6, v2, v4

    if-ltz v6, :cond_54

    .line 105
    :cond_27
    iget-object v12, v1, Lorg/vtlite/reborn/r008/VideoService;->media:Landroid/media/session/MediaSession;

    new-instance v2, Landroid/media/session/PlaybackState$Builder;

    invoke-direct {v2}, Landroid/media/session/PlaybackState$Builder;-><init>()V

    .line 106
    const-wide/16 v3, 0x307

    invoke-virtual {v2, v3, v4}, Landroid/media/session/PlaybackState$Builder;->setActions(J)Landroid/media/session/PlaybackState$Builder;

    move-result-object v2

    .line 108
    if-eqz v0, :cond_38

    const/4 v3, 0x3

    goto :goto_39

    :cond_38
    const/4 v3, 0x2

    :goto_39
    move v4, p2

    invoke-static {p2, v11}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-long v4, v4

    if-eqz v0, :cond_44

    const/high16 v6, 0x3f800000    # 1.0f

    goto :goto_45

    :cond_44
    const/4 v6, 0x0

    :goto_45
    move-wide/from16 v7, p3

    invoke-virtual/range {v2 .. v8}, Landroid/media/session/PlaybackState$Builder;->setState(IJFJ)Landroid/media/session/PlaybackState$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/session/PlaybackState$Builder;->build()Landroid/media/session/PlaybackState;

    move-result-object v2

    .line 105
    invoke-virtual {v12, v2}, Landroid/media/session/MediaSession;->setPlaybackState(Landroid/media/session/PlaybackState;)V

    .line 109
    iput-wide v9, v1, Lorg/vtlite/reborn/r008/VideoService;->lastState:J

    .line 111
    :cond_54
    iget v2, v1, Lorg/vtlite/reborn/r008/VideoService;->displayed:I

    const/4 v3, 0x1

    if-eq v2, v0, :cond_72

    .line 112
    const-string v2, "notification"

    invoke-virtual {p0, v2}, Lorg/vtlite/reborn/r008/VideoService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationManager;

    invoke-virtual {p0, p1}, Lorg/vtlite/reborn/r008/VideoService;->notice(Z)Landroid/app/Notification;

    move-result-object v4

    const v5, 0x52303038

    invoke-virtual {v2, v5, v4}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 113
    if-eqz v0, :cond_6f

    const/4 v2, 0x1

    goto :goto_70

    :cond_6f
    const/4 v2, 0x0

    :goto_70
    iput v2, v1, Lorg/vtlite/reborn/r008/VideoService;->displayed:I

    .line 115
    :cond_72
    if-eqz v0, :cond_ae

    iget-object v2, v1, Lorg/vtlite/reborn/r008/VideoService;->wake:Landroid/os/PowerManager$WakeLock;

    if-eqz v2, :cond_8b

    iget-object v2, v1, Lorg/vtlite/reborn/r008/VideoService;->wake:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v2}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v2

    if-eqz v2, :cond_8b

    iget-wide v4, v1, Lorg/vtlite/reborn/r008/VideoService;->renewed:J

    sub-long v4, v9, v4

    const-wide/32 v6, 0x3a980

    cmp-long v2, v4, v6

    if-ltz v2, :cond_ae

    .line 116
    :cond_8b
    iget-object v2, v1, Lorg/vtlite/reborn/r008/VideoService;->wake:Landroid/os/PowerManager$WakeLock;

    if-nez v2, :cond_a4

    .line 117
    const-string v2, "power"

    invoke-virtual {p0, v2}, Lorg/vtlite/reborn/r008/VideoService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerManager;

    const-string v4, "Reborn:VideoR008"

    invoke-virtual {v2, v3, v4}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v2

    iput-object v2, v1, Lorg/vtlite/reborn/r008/VideoService;->wake:Landroid/os/PowerManager$WakeLock;

    .line 118
    iget-object v2, v1, Lorg/vtlite/reborn/r008/VideoService;->wake:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v2, v11}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 120
    :cond_a4
    iget-object v2, v1, Lorg/vtlite/reborn/r008/VideoService;->wake:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v3, 0x493e0

    invoke-virtual {v2, v3, v4}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    iput-wide v9, v1, Lorg/vtlite/reborn/r008/VideoService;->renewed:J

    .line 122
    :cond_ae
    if-nez v0, :cond_c1

    invoke-direct {p0}, Lorg/vtlite/reborn/r008/VideoService;->freeWake()V
    :try_end_b3
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_b3} :catch_b4

    goto :goto_c1

    .line 123
    :catch_b4
    move-exception v0

    iget-object v0, v1, Lorg/vtlite/reborn/r008/VideoService;->bound:Lorg/vtlite/reborn/r008/VideoModes$Session;

    if-eqz v0, :cond_c1

    iget-object v0, v1, Lorg/vtlite/reborn/r008/VideoService;->bound:Lorg/vtlite/reborn/r008/VideoModes$Session;

    iget v2, v1, Lorg/vtlite/reborn/r008/VideoService;->deliveredStartId:I

    invoke-direct {p0, v0, v2}, Lorg/vtlite/reborn/r008/VideoService;->reject(Lorg/vtlite/reborn/r008/VideoModes$Session;I)V

    goto :goto_c2

    :cond_c1
    :goto_c1
    nop

    .line 124
    :goto_c2
    return-void

    .line 102
    :cond_c3
    :goto_c3
    return-void
.end method
