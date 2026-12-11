Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013369;
	b=Hqv6l/g3JvRavThr3LRCmcM9nTX2IbfMIEAkfagfgLNB1Hpu23jknXQGvjTk9CMHwtNG
	 rMg5vkPd5g1b2/RlQl0wtQ2/5LUZRylzV50fSgpysGZ7ogStWfK626SpWtC9sq6Nq+i7W
	 GO9733InWx03KHsYcuW3LIPAyWjnRzCpbonW6NlZWRRI0P7XDHC58Kwrey6aIpBum62I1
	 tRbyAYo39lTKF3dF+OJ7N41uepXchoXLtK73n1qokExF3n2qP5JWNON0dh5BGYEcWTTAf
	 MBo22K18z94hWVocZVFatPZJhkVemNlXr0PW/gZyT5CElleuIvmpRdhVeS/d6PflOrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=qjgj39iHtL8TrCfI/iHphUbjZ6++2PyqkGQ6z/2+vdE=;
	b=vQnJWis3bYA4vgiva3rs7uaX5HfOaL0rFB6hpx9pzOWcfhP3T1sCwI/cFdXTHcyfrmWt
	 DY1jzdgRo/7BkcYRxHhzbuaK5fs1dP8DCtk4/Oh5aQUYBK94en87wkRxTwRIBJgPRRUHZ
	 uOeNHeCfIW36wZhn2gCqUTjgqzY9wNzmw4CdaQGeikIyp0TkfqyH1ZQHu9i+kElLSj1bh
	 hC/jUxNFw47zYEiu3IqB07jPfJ4P3MTUmRI2/0UBBoZWQmFSZiG+2TlApMUq/qnGxz38L
	 ysdA6HxJG0yxvzqZgkm1SSBMvjf+0ObkXR1y4VN53cV7fBX4sFIz386dF00qXCI4EOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YDKy1cM7;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B328460A3831
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B328460A3831
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YDKy1cM7
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c55ba309c2so1758953b6e.1
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013368; x=1797618168; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qjgj39iHtL8TrCfI/iHphUbjZ6++2PyqkGQ6z/2+vdE=;
        b=YDKy1cM7U8nkq2RijjLqo6hf6ig9diijl1E53aLvJcjPHN48cwywbABweohPess9KV
         PbOZg+Kz55WD3OK1aKVznGDLOKXDkisNEd6AhCYlMt4kqZTWRk4PUM9KvApIG9vodUqH
         qJSLjlkLuzo8ukDHytOJ6hr+hLlWH67eyR1+Hal2ST9aG1QZSKWqgYVkE6oP7LC/1RbP
         GFJNjR+J/N7dPWSGnLRfb8pa8ne9/AcHc3dfWS8cutD7iy/4xrmkhba6EmhYaQ8KIQug
         fjNsYRggSoZOuxujEtgB/hdbdxGAoSHuaf8/umJMIxyreXF3pQkmez5VXQkV6ZiSaESX
         KeOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013368; x=1797618168;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qjgj39iHtL8TrCfI/iHphUbjZ6++2PyqkGQ6z/2+vdE=;
        b=nr164kF4UfA+aLmVwPFhtDbEl7nTEUaAwGVJR/d//cxvyNKDmtotKCcB2xPOydf4oC
         821IdF4AFVCg+u69nvURm41HTEtgQYwWqPpupfmijZYfRHDhkO6gcV+UtyQPa0n7y7gy
         VqcPeSpOS5azR5svfJA2UkVOPCDILYfr78AOiiC8iD2Ng92Nbr7IOjfFsBA+Yb/CiclT
         bzXGdsnkUTXWP/Se5Tvr2nWKzD3Phy6cWPntCX4Pm+PVOLnL0Ib5Yjw7Tt6P1GPT6chZ
         y4vNXLM00biM0VJ3WsB2YLbV3RUF1JkEeLzDvAdg9LOgrGiUZZZNhNhUS63u3x1nynFd
         vp3Q==
X-Forwarded-Encrypted: i=1; AL+hErFoOkwkGWXVNyzcevnwt2N6pLUvT6frE73kDBxNmpdhwGOH53BbrULauX8B4lRDqnO9lbc2oJs=@lists.linux.dev
X-Gm-Message-State: APuU4Z+rgq6KUteY6JJLlN1hgFlkuklNGyZXBbtc2OjRY13fTjYPqyGb
	5ah2qm4Q+fqCnwk3F3pXgozW9CRL0bVcAKsdEOkMo0a1DoBoa8UdQFwTzsa97rur0D/gqRKD783
	VSqa5rL8Zofi5LHAPhKx35xChPg==
X-Received: from jafz12.prod.google.com ([2002:a05:6638:6ccc:b0:624:74eb:fc5e])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c3ea:b0:57e:dbc0:270b with SMTP id 5614622812f47-57fc638cf36mr3539141b6e.59.1797013367547;
 Fri, 11 Dec 2026 10:22:47 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:15 +0000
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
Message-ID: <20261211182238.2460233-9-coltonlewis@google.com>
Subject: [PATCH v11 08/31] perf: arm_pmuv3: Check cntr_mask before using pmccntr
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

When the PMU is partitioned, PMCCNTR_EL0 is reserved for the guest and
removed from cpuc->cntr_mask. Move the PMCCNTR_EL0 availability checks
(cpuc->cntr_mask and cpuc->used_mask) into armv8pmu_can_use_pmccntr()
and un-nest the 64-bit user-access fallback check in
armv8pmu_get_event_idx() so host CPU_CYCLES events fall back to
general-purpose event counters when PMCCNTR_EL0 is unavailable.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 drivers/perf/arm_pmuv3.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 973d4abcb3a6e..9ce915754b0a5 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -1013,6 +1013,10 @@ static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 	if (cpu_pmu->avoid_pmccntr)
 		return false;
 
+	if (!test_bit(ARMV8_PMU_CYCLE_IDX, cpuc->cntr_mask) ||
+	    test_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask))
+		return false;
+
 	return true;
 }
 
@@ -1025,14 +1029,15 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
 
 	/* Always prefer to place a cycle counter into the cycle counter. */
 	if (armv8pmu_can_use_pmccntr(cpuc, event)) {
-		if (!test_and_set_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask))
-			return ARMV8_PMU_CYCLE_IDX;
-		else if (armv8pmu_event_is_64bit(event) &&
-			   armv8pmu_event_want_user_access(event) &&
-			   !armv8pmu_has_long_event(cpu_pmu))
-				return -EAGAIN;
+		set_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask);
+		return ARMV8_PMU_CYCLE_IDX;
 	}
 
+	if (armv8pmu_event_is_64bit(event) &&
+	    armv8pmu_event_want_user_access(event) &&
+	    !armv8pmu_has_long_event(cpu_pmu))
+		return -EAGAIN;
+
 	/*
 	 * Always prefer to place a instruction counter into the instruction counter,
 	 * but don't expose the instruction counter to userspace access as userspace
-- 
2.56.1.987.g2ec0ab4260-goog

