.class public final Lorg/vtlite/reborn/cover/CoverTrace;
.super Ljava/lang/Object;


# static fields
.field private static dropped:I

.field private static rows:[I

.field private static session:J

.field private static used:I


# direct methods
.method public static declared-synchronized complete(JII)V
    .registers 10

    sget-wide v0, Lorg/vtlite/reborn/cover/CoverTrace;->session:J

    cmp-long v2, p0, v0

    if-nez v2, :cond_33

    if-lez p2, :cond_33

    sget v2, Lorg/vtlite/reborn/cover/CoverTrace;->used:I

    if-gt p2, v2, :cond_33

    const/4 v2, 0x1

    if-eq p3, v2, :cond_12

    const/4 v2, 0x2

    if-ne p3, v2, :cond_33

    :cond_12
    sget-object v3, Lorg/vtlite/reborn/cover/CoverTrace;->rows:[I

    if-eqz v3, :cond_33

    add-int/lit8 v4, p2, -0x1

    mul-int/lit8 v4, v4, 0x3

    aget v5, v3, v4

    const/4 v2, 0x7

    if-eq v5, v2, :cond_33

    add-int/lit8 v4, v4, 0x1

    aget v5, v3, v4

    or-int/2addr v5, p3

    aput v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    aget v5, v3, v4

    const v2, 0xffff

    if-ge v5, v2, :cond_33

    add-int/lit8 v5, v5, 0x1

    aput v5, v3, v4

    :cond_33
    return-void
.end method

.method public static finish([JI)V
    .registers 7

    :try_start_0
    if-eqz p0, :cond_c

    const/4 v4, 0x0

    aget-wide v0, p0, v4

    const/4 v4, 0x1

    aget-wide v2, p0, v4

    long-to-int v4, v2

    invoke-static {v0, v1, v4, p1}, Lorg/vtlite/reborn/diagnostics/DiagnosticUi;->coverComplete(JII)V
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    :cond_c
    return-void

    :catchall_d
    move-exception v4

    return-void
.end method

.method public static finishProxy([JLjava/lang/String;)V
    .registers 4

    :try_start_0
    if-eqz p0, :cond_d

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    const/4 v1, 0x2

    :cond_a
    invoke-static {p0, v1}, Lorg/vtlite/reborn/cover/CoverTrace;->finish([JI)V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    :cond_d
    return-void

    :catchall_e
    move-exception v0

    return-void
.end method

.method private static kind(Lcom/vk/dto/stories/model/StoryEntry;Ljava/lang/String;)I
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    :cond_8
    if-eqz p0, :cond_58

    iget-object v0, p0, Lcom/vk/dto/stories/model/StoryEntry;->R:Ljava/io/File;

    if-nez v0, :cond_5a

    iget-object v0, p0, Lcom/vk/dto/stories/model/StoryEntry;->F:Lcom/vk/dto/common/VideoFile;

    if-eqz v0, :cond_58

    iget-object v1, v0, Lcom/vk/dto/common/VideoFile;->E:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_56

    iget-object v1, v0, Lcom/vk/dto/common/VideoFile;->B:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_56

    iget-object v1, v0, Lcom/vk/dto/common/VideoFile;->h:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_56

    iget-object v1, v0, Lcom/vk/dto/common/VideoFile;->g:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_56

    iget-object v1, v0, Lcom/vk/dto/common/VideoFile;->f:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_56

    iget-object v1, v0, Lcom/vk/dto/common/VideoFile;->e:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_56

    iget-object v1, v0, Lcom/vk/dto/common/VideoFile;->C:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_54

    iget-object v1, v0, Lcom/vk/dto/common/VideoFile;->D:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_54

    const/4 v0, 0x3

    return v0

    :cond_54
    const/4 v0, 0x1

    return v0

    :cond_56
    const/4 v0, 0x2

    return v0

    :cond_58
    const/4 v0, 0x4

    return v0

    :cond_5a
    const/4 v0, 0x5

    return v0
.end method

.method public static playerError()V
    .registers 3

    :try_start_0
    invoke-static {}, Lorg/vtlite/reborn/diagnostics/DiagnosticUi;->rebornMemberCaptureId()J

    move-result-wide v0

    const/4 v2, 0x7

    invoke-static {v0, v1, v2}, Lorg/vtlite/reborn/diagnostics/DiagnosticUi;->coverReserve(JI)I
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return-void

    :catchall_9
    move-exception v2

    return-void
.end method

.method public static declared-synchronized reserve(JI)I
    .registers 8

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-eqz v2, :cond_33

    if-ltz p2, :cond_33

    const/4 v2, 0x7

    if-gt p2, v2, :cond_33

    sget-wide v0, Lorg/vtlite/reborn/cover/CoverTrace;->session:J

    cmp-long v2, p0, v0

    if-nez v2, :cond_15

    sget-object v3, Lorg/vtlite/reborn/cover/CoverTrace;->rows:[I

    if-nez v3, :cond_22

    :cond_15
    const/16 v3, 0xc0

    new-array v3, v3, [I

    sput-object v3, Lorg/vtlite/reborn/cover/CoverTrace;->rows:[I

    const/4 v2, 0x0

    sput v2, Lorg/vtlite/reborn/cover/CoverTrace;->used:I

    sput v2, Lorg/vtlite/reborn/cover/CoverTrace;->dropped:I

    sput-wide p0, Lorg/vtlite/reborn/cover/CoverTrace;->session:J

    :cond_22
    sget v2, Lorg/vtlite/reborn/cover/CoverTrace;->used:I

    const/16 v4, 0x40

    if-lt v2, v4, :cond_35

    sget v2, Lorg/vtlite/reborn/cover/CoverTrace;->dropped:I

    const v4, 0xffff

    if-ge v2, v4, :cond_33

    add-int/lit8 v2, v2, 0x1

    sput v2, Lorg/vtlite/reborn/cover/CoverTrace;->dropped:I

    :cond_33
    const/4 v2, 0x0

    return v2

    :cond_35
    mul-int/lit8 v4, v2, 0x3

    aput p2, v3, v4

    add-int/lit8 v2, v2, 0x1

    sput v2, Lorg/vtlite/reborn/cover/CoverTrace;->used:I

    return v2
.end method

.method public static safeSummary(J)Ljava/lang/String;
    .registers 3

    :try_start_0
    invoke-static {p0, p1}, Lorg/vtlite/reborn/cover/CoverTrace;->summary(J)Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return-object v0

    :catchall_5
    move-exception v0

    const-string v0, "unavailable"

    return-object v0
.end method

.method public static startImage()[J
    .registers 4

    :try_start_0
    invoke-static {}, Lorg/vtlite/reborn/diagnostics/DiagnosticUi;->rebornMemberCaptureId()J

    move-result-wide v0

    const/4 v2, 0x6

    invoke-static {v0, v1, v2}, Lorg/vtlite/reborn/cover/CoverTrace;->ticket(JI)[J

    move-result-object v3
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    return-object v3

    :catchall_a
    move-exception v3

    const/4 v3, 0x0

    return-object v3
.end method

.method public static startProxy(Lcom/vk/dto/stories/model/StoryEntry;Ljava/lang/String;)[J
    .registers 7

    :try_start_0
    invoke-static {}, Lorg/vtlite/reborn/diagnostics/DiagnosticUi;->rebornMemberCaptureId()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_14

    invoke-static {p0, p1}, Lorg/vtlite/reborn/cover/CoverTrace;->kind(Lcom/vk/dto/stories/model/StoryEntry;Ljava/lang/String;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lorg/vtlite/reborn/cover/CoverTrace;->ticket(JI)[J

    move-result-object v4
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    return-object v4

    :catchall_13
    move-exception v4

    :cond_14
    const/4 v4, 0x0

    return-object v4
.end method

.method private static declared-synchronized summary(J)Ljava/lang/String;
    .registers 6

    sget-wide v0, Lorg/vtlite/reborn/cover/CoverTrace;->session:J

    cmp-long v2, p0, v0

    if-nez v2, :cond_3a

    sget-object v2, Lorg/vtlite/reborn/cover/CoverTrace;->rows:[I

    if-eqz v2, :cond_3a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "v1;used="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v3, Lorg/vtlite/reborn/cover/CoverTrace;->used:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ";dropped="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lorg/vtlite/reborn/cover/CoverTrace;->dropped:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ";rows="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-int/lit8 v3, v3, 0x3

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_3a
    const-string v0, "unavailable"

    return-object v0
.end method

.method private static ticket(JI)[J
    .registers 7

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-eqz v2, :cond_17

    const/4 v2, 0x2

    new-array v2, v2, [J

    invoke-static {p0, p1, p2}, Lorg/vtlite/reborn/diagnostics/DiagnosticUi;->coverReserve(JI)I

    move-result v3

    if-lez v3, :cond_17

    const/4 v0, 0x0

    aput-wide p0, v2, v0

    int-to-long v0, v3

    const/4 v3, 0x1

    aput-wide v0, v2, v3

    return-object v2

    :cond_17
    const/4 v2, 0x0

    return-object v2
.end method
