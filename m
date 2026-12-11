Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013380;
	b=jHbNN/aWZvUWMuv53WdJakutJlZpLcplWftco25h6hVz6K3cJa/vT6fKL0Sf8xVCgSeB
	 e81S+4x8ZFm5TWH1IhjguDcEAyrzyuenKapJFP5vxTyfEIcpy0GkgSCxuXB6CWpVTAPdn
	 UinYYN4ipvc7/jMwahmnuzRHzImKn6WxS1UY+G1AU2AC0OuUe0ThT1LfntMxaLbj0VoVa
	 7QStmoQcmqMlc3mXD4w/sYHM89ygIDY2ugz9Fy6wq8KW3/ATH0rq8jbS+2eWS5H4JgOj6
	 TSVwO7d40Opje5ZF/E3nmKPNcalvCziA0qKG9+XZtS8sx7AbU4Nlh0AhsosUe0eJElw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pw3oynXMXgmDkeqW5VerzjAztQMfLYNjaijovbpwRpA=;
	b=GBxLNeoTmVx9LdYEICYaaMUxT64Qps0oawErdq6RP+GOMb/tYXUIG32Hp6h907NR2GwG
	 qCEVr+003zZOTLjvJPJjq92shLOeoUegqypuT0y5vae0iMO1VcFhRqdMjeq2vc0mb0jUC
	 Vug9vyIT6ZNx0KEtNXh/CTD/VooNjhKYLxEmVvHZNwXtacNGf2l6Qm4Aj+zd6jByVrzM7
	 WLhYd2rZuuJjDEtXGDELvSg5YGmpsRPNEUWOOuLC8MCmfCdm/tGTA1CtLT/R+1w1CJ7nj
	 Zgw0OxyVRPuSkrK9HmhnWIq5iVUNtuiw1Q+JgoA5W6nN6YoRbyIT/t5qE118PvNblKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OcguerR5;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A31606C784
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A31606C784
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OcguerR5
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4cc89e86e9eso2033401b6e.3
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013379; x=1797618179; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pw3oynXMXgmDkeqW5VerzjAztQMfLYNjaijovbpwRpA=;
        b=OcguerR5yeUQ9vES+mm2hgQOrEMg78wz0hOYxd6Z7yodMfaOA2f3PqpZLJXA6QX4cA
         IbFBF1pQ8iH7nl2hBZROguKDEzIQy3elVgBAJz5nvtzMMIx2wp9bPkp6EfOS2xH9Gvr/
         fiIO8d/T8zK4ATo/k9rSKhYsVGwMi2QbfDA/rWxkyaeqYvT0S3lMciVwaw6lNkdHDUO0
         glzDc1F45JDYK3mPQZGhtPYFIzxvkv5VJv3FzInZtXeki4irp5B6AfGqk3Uo1KjmwWDm
         vt76inXiZrChJ79yLqvZCs6bAlHbjge+/+ftPpUQG3mAMlkS3nc0h0/Wn6y5Jq/JEvr1
         1LGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013379; x=1797618179;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pw3oynXMXgmDkeqW5VerzjAztQMfLYNjaijovbpwRpA=;
        b=iELAgsZpvB/X4W7R6/EwCzPDYa4XZygmqCgbaZz+kr216NaMLVsyz4acjj52w1cSbk
         JLMZ4zKzxt/l1RVys2ybGfQA89ovpLbkix7O41pJqs9I+owIhdqV/LCmSWRdVY/R/e9h
         w6RlrgZESZthxSmUULLhBLMNgVsODbbtfdeVFB8gCci3UZGA2RD9UGgcxcuruO88cyfY
         2SQKuD92BBDZOSBw+UEgSeAVR9labCxwmcPj274Po/vNNgUCq8NudFwZQUylxB2iWmaS
         n6G8yOfDnIzIAtsS/3zBl4nB2jMR394Ln6Bv77zv9qDax/tOVQ3Z0AK7/a/0v9QuP4bi
         oWzA==
X-Forwarded-Encrypted: i=1; AL+hErGX2zOgKq+9yFZmdkEtDIAMPHyNxUR+pxgWV0RVEMVvFUVs65Lh7OtUVEY9pwDaXFDh8mjiOK0=@lists.linux.dev
X-Gm-Message-State: APuU4Z9aIpof8Ud6x/HETAJmialmcOUOH1BwfhKWSrockP6zRe2cESR6
	YNjsn16jlwDGIOcn1i7rHCdcSbNdKLlmq/dLR7ddjvTCpmo3JfU535669Ve5N1jkZ83ElpuuDeb
	H2DskTWyOkm2AduPQpwVtRcPOgQ==
X-Received: from iobbk17.prod.google.com ([2002:a05:6602:4011:b0:9c4:b80b:7605])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:6509:b0:57e:6f22:6430 with SMTP id 5614622812f47-57fc5eb5dc5mr4125049b6e.3.1797013379487;
 Fri, 11 Dec 2026 10:22:59 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:24 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-18-coltonlewis@google.com>
Subject: [PATCH v11 17/31] perf: Add perf_pmu_resched_update()
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

To modify PMU guest counter reservations dynamically, the per-CPU
available counter mask must be updated while host perf events are
temporarily scheduled out.

Introduce perf_pmu_resched_update() to update PMU state while holding
cpuctx->ctx.lock in between scheduling perf events out and scheduling
them back in. It accepts a callback invoked between ctx_sched_out() and
perf_event_sched_in(), accomplishing atomic counter mask updates with
minimal perf API expansion.

Refactor ctx_resched() into __ctx_resched() to invoke the callback at
the appropriate point.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 include/linux/perf_event.h |  3 +++
 kernel/events/core.c       | 45 +++++++++++++++++++++++++++++++++++---
 2 files changed, 45 insertions(+), 3 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index b52348eca6ef1..395c005be2ab2 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -1243,6 +1243,9 @@ extern int perf_event_task_disable(void);
 extern int perf_event_task_enable(void);
 
 extern void perf_pmu_resched(struct pmu *pmu);
+extern void perf_pmu_resched_update(struct pmu *pmu,
+				    void (*update)(struct pmu *, void *),
+				    void *data);
 
 extern int perf_event_refresh(struct perf_event *event, int refresh);
 extern void perf_event_update_userpage(struct perf_event *event);
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919ac78e9..c8d78cc64e697 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -3016,9 +3016,10 @@ static void perf_event_sched_in(struct perf_cpu_context *cpuctx,
  * event_type is a bit mask of the types of events involved. For CPU events,
  * event_type is only either EVENT_PINNED or EVENT_FLEXIBLE.
  */
-static void ctx_resched(struct perf_cpu_context *cpuctx,
-			struct perf_event_context *task_ctx,
-			struct pmu *pmu, enum event_type_t event_type)
+static void __ctx_resched(struct perf_cpu_context *cpuctx,
+			  struct perf_event_context *task_ctx,
+			  struct pmu *pmu, enum event_type_t event_type,
+			  void (*update)(struct pmu *, void *), void *data)
 {
 	bool cpu_event = !!(event_type & EVENT_CPU);
 	struct perf_event_pmu_context *epc;
@@ -3054,6 +3055,9 @@ static void ctx_resched(struct perf_cpu_context *cpuctx,
 	else if (event_type & EVENT_PINNED)
 		ctx_sched_out(&cpuctx->ctx, pmu, EVENT_FLEXIBLE);
 
+	if (update)
+		update(pmu, data);
+
 	perf_event_sched_in(cpuctx, task_ctx, pmu, 0);
 
 	for_each_epc(epc, &cpuctx->ctx, pmu, 0)
@@ -3065,6 +3069,41 @@ static void ctx_resched(struct perf_cpu_context *cpuctx,
 	}
 }
 
+static void ctx_resched(struct perf_cpu_context *cpuctx,
+			struct perf_event_context *task_ctx,
+			struct pmu *pmu, enum event_type_t event_type)
+{
+	__ctx_resched(cpuctx, task_ctx, pmu, event_type, NULL, NULL);
+}
+
+/**
+ * perf_pmu_resched_update() - Reschedule a PMU on the current CPU with a callback
+ * @pmu: PMU to reschedule on the current CPU
+ * @update: Optional callback invoked after scheduling events out and before
+ *          scheduling them back in
+ * @data: Opaque pointer passed to @update
+ *
+ * Operates only on the current CPU. @update runs with local IRQs disabled and
+ * the perf context raw spinlocks held, so it must not sleep, acquire non-raw
+ * spinlocks, or re-enter perf context locking. perf_pmu_disable(@pmu) is only
+ * invoked if @pmu has an active event context on the current CPU.
+ */
+void perf_pmu_resched_update(struct pmu *pmu, void (*update)(struct pmu *, void *), void *data)
+{
+	struct perf_cpu_context *cpuctx;
+	struct perf_event_context *task_ctx;
+	unsigned long flags;
+
+	local_irq_save(flags);
+	cpuctx = this_cpu_ptr(&perf_cpu_context);
+	task_ctx = cpuctx->task_ctx;
+	perf_ctx_lock(cpuctx, task_ctx);
+	__ctx_resched(cpuctx, task_ctx, pmu, EVENT_ALL | EVENT_CPU, update, data);
+	perf_ctx_unlock(cpuctx, task_ctx);
+	local_irq_restore(flags);
+}
+EXPORT_SYMBOL_GPL(perf_pmu_resched_update);
+
 void perf_pmu_resched(struct pmu *pmu)
 {
 	struct perf_cpu_context *cpuctx = this_cpu_ptr(&perf_cpu_context);
-- 
2.56.1.987.g2ec0ab4260-goog

