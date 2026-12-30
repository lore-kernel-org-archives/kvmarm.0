Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622065;
	b=jfFFd/pR7qPtz7NjpT3lr+MT1swdye3DTidnW/fMTCTGXQIs/IUpgDA8aqIHenjDjnRW
	 r5BWULH71pv6MTzSqQohirnI43eb8aXLdgDE6ionqKfuAWMUdAi3T8nSXmJ1rKPa9kzfw
	 A8FcwPQfZK0aF/lHKXbfLHKPdo0fKIl+rLZprh0u58BwT+HOoe2jy4Up+8VhQVl78jtJj
	 G6+/LI1hrlPVFy01MwcgVzS72Ajgpm78VeDMLkHYq4aELP7rCn7vJThpYzN3owVx7WXvJ
	 dkRky99I0/mHobVHq98+y2rogNCQGtYr+GCZG3cizfd0uZ8mx1Tn/HDaK6KOCIvfscw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bubXTICFrrHQFox4pPHzvBCwF7XbaAp6BCMy8OSRJk0=;
	b=vZVT7cxBeuMjNHtwAGxhcefO25ZOA+DtpujTZxDi5tHD+EFp9PXtP8IP5y8ruFhPcmSM
	 anwpCgRCHKJQ7ddDf334Nh7bp3Pw8Ll0ohEVV5FyFRpebEPlHQbzY/gYsuWBYblYBE8dp
	 N8IqvZFtqU4gtJq7cwb3di5vkButuT4etzWB8g9iiDdSAI91w2b8S/iz1k2WtC7MKFt78
	 zgoVp8QwDSFMMbHeuXye97aKKe3tRQIfb6R9J39dVWTd5+3hwFqF+6sEFsgknk7zDpUSa
	 tDh0ULK2+Rr9aNC4wPf9x0XiJY5DoQbuCG0zF68isBL16P/WC1l8ncz5DVBYhdj9y7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otGwgbeG;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95435606A335
	for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 09:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95435606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otGwgbeG
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so50634705e9.2
        for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 01:14:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622064; x=1799226864; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bubXTICFrrHQFox4pPHzvBCwF7XbaAp6BCMy8OSRJk0=;
        b=otGwgbeGrn/QXioRLuGrhSpeviY9JU2+DssHQI2MKvgJLGnvS8iMbj4mXiYHD9OXZP
         +Wr0uLmWjvDDhBm0aE9baujfLtXW/R1BptWjscExiutZLk0wK0WiRzRKJIq8nayIsj8H
         xGjoqDpS8zXaZWQGdID/Mh1ApyJlleScWLL92IqMtsPkzoCMwMAF5sXVl8PuUyj7vR1B
         ddpa4qA4aK4WVSjzLJrp9VMV+DM/onmEkVYjtLS9b/61pv+SjiL6hUphXrzsdoPX/l0t
         YneSJjfAhS2jcPZAnpmjJ7XhCEdP+0+Z/AEHjijiiinz+dKH++mQWUaj0Y8lRXXJu5Sv
         WnJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622064; x=1799226864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bubXTICFrrHQFox4pPHzvBCwF7XbaAp6BCMy8OSRJk0=;
        b=ARkGgA309votW37feDRAcfbLjZj/2787NzyzZD7XiKAaVW/+LPQVe7uO5oLx5Hh0bu
         bsRgBG/MHdSyv7U/KVioZt+qAUrr5oq6r0qRIj3Ty7/qtqZoT63YzjQWCL28av2ZtUNY
         a6u1D/R74B/Y02FoJELWwTVh79/yjfjpfsPpWDCI75nI+EhwzoZbwzshmza+0P4Im6q8
         O8xeIUsAYQiZnFO214wUYCWbJPjl6e46fb/JGfkgHI+bpBNTGZUbYwelEYK7KmTKbB1q
         R/9Ip5ws3C++1ikNXnROOu2ZcUYWWsVEKkw7TUVtmmx+8atkHLvqonE3nO1nPQexGd0I
         OTLA==
X-Forwarded-Encrypted: i=1; AL+hErGUbOPDAJQBredsZh3IX0ltzcCEf4IefnJ/Wz4KvKo5ThCC3KAHkcL/aEQjCIvqUZimiohWrtw=@lists.linux.dev
X-Gm-Message-State: AB4q+uFXzLNUsMW6d7JA+Q7CGmZ7WZdTyfA6R+F97pPVqLqZGu8LUAnc
	u6CeB0JqhcgXbCDPGt2UyXNTampM5DXNqyZmDPnrQju+GnFa/dRlXSwF
X-Gm-Gg: AZFdTZf5cKzpE/u8LbRHDbPdL8KBC8VLnC25NKK3QQC71ETMRN/eOSREdIPy8j4P0de
	lA5/uCIRJ0OfDCYivtj9Ry46WvDFC8FG8mYHqnq5+XHvRq5KAw/edto3ed1jwkKD8Ycx2TZloc3
	KtZ4fcZUwv3WZhtri810aOqJfcF2gcMxjkOBSS5xJHREfh/LzW6CijxrNKypUWbcFCnmaObGfXS
	sLsCuT4rMiX7Ozr3pL5+GWXMymiX8Tjz6jzzjx+7kkX1BAI74uUjbbtr5ujgas0gulm9EdvfWey
	LnFQ0fzzjPSjP4tWUyra1jcTfqC+JcGykdCkium6JYTDaQtOZK8YNZAkUxhugBCiHxUBmyJUY3l
	wHRHhsXr9y9XmrkI2cA3qtlu0reW4W/DVDeA0HJWrk9Ev/G/OGJiiFAMkdup6xeabDZ1AuxmX06
	SvmRpuxEP0h0jfxML8Qx83iHRA5cHYN//4rA4hPAJj/QjZHiT6/z2atlHnOfyaKy5AGvfTp1+qE
	xVsyguYxDKpqSOmMhB6ZwNLO3Cuo/PooFPbOV8JgImv9M20MbBZnl87z6oCfmvwhZv0GSUDlWUa
	OFwET3D8DWlSqe6NTMFUO6oCW9dYYfLa+5Z2hH8x0dUctGQr4Q8mbiwJsFY8b9m0IcKFpetz35c
	NsqrsFgYS6akYVUU=
X-Received: by 2002:a05:600c:474c:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bdcf8b197emr386911975e9.20.1798622063920;
        Wed, 30 Dec 2026 01:14:23 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.39.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm346351305e9.0.2026.12.30.01.14.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:14:22 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3 4/4] KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead
Date: Wed, 30 Dec 2026 14:13:47 +0500
Message-ID: <20261230091347.346701-5-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091347.346701-1-haseebashraf091@gmail.com>
References: <20261230091347.346701-1-haseebashraf091@gmail.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

CVAL is compared with the counter as an unsigned 64-bit value, so a
deadline is not met before the counter reaches it, however far away it
is. AmpereOne erratum AC04_CPU_14 inverts the condition when CVAL is
2^63 or more counts ahead, so that, for example, an all-ones CVAL fires
at once.

Program enabled, unmasked timers just below and above 2^63 counts ahead
and at all ones, with the counter at 0 and at 2^55. Check that CVAL
reads back, that ISTATUS stays clear, and that no interrupt is taken
when the vCPU is migrated to another physical CPU and reloaded. The
condition is evaluated as soon as the timer is enabled, so the test
does not wait.

When the host supports NV, the selftest library runs the guest at EL2,
so this also covers the timers of a guest hypervisor.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 .../kvm/arm64/arch_timer_edge_cases.c         | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
index d46799f..0681e8d 100644
--- a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
+++ b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
@@ -605,6 +605,63 @@ static void test_set_cnt_after_tval_max(enum arch_timer timer, irq_wait_method_t
 	local_irq_enable();
 }
 
+/* Enable the timer with 'cval', which must not be met, and check it holds */
+static void check_cval_unmet(enum arch_timer timer, u64 cval)
+{
+	set_cval_irq(timer, cval, CTL_ENABLE);
+	isb();
+	GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+	GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
+
+	/*
+	 * Exit and reload the timer on another physical CPU. A HW timer that
+	 * wrongly fired is injected on the way back, and taken as soon as IRQs
+	 * are unmasked.
+	 */
+	local_irq_enable();
+	userspace_migrate_vcpu();
+	isb();
+	assert_irqs_handled(0);
+	GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+	GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
+	timer_set_ctl(timer, CTL_IMASK);
+}
+
+/*
+ * CVAL is compared with the counter as an unsigned 64-bit value, so a
+ * deadline is not met before the counter reaches it, however far away it
+ * is. Some HW (AmpereOne AC04_CPU_14) inverts the condition when CVAL is
+ * 2^63 or more counts ahead. That is visible as soon as the timer is
+ * enabled, so nothing needs to wait here.
+ */
+static void test_timers_far_ahead(enum arch_timer timer)
+{
+	u64 margin = msec_to_cycles(1000);
+	/* Valid counter values for any counter width */
+	u64 cnts[] = { 0, BIT_ULL(55) };
+	u64 cval;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cnts); i++) {
+		/* Just below 2^63 counts ahead */
+		local_irq_disable();
+		reset_timer_state(timer, cnts[i]);
+		cval = timer_get_cntct(timer) + BIT_ULL(63) - margin;
+		check_cval_unmet(timer, cval);
+
+		/* Just above */
+		local_irq_disable();
+		reset_timer_state(timer, cnts[i]);
+		cval = timer_get_cntct(timer) + BIT_ULL(63) + margin;
+		check_cval_unmet(timer, cval);
+
+		/* All ones */
+		local_irq_disable();
+		reset_timer_state(timer, cnts[i]);
+		check_cval_unmet(timer, UINT64_MAX);
+	}
+}
+
 /* Test timers set for: cval = now + TVAL_MAX + wait_ms / 2 */
 static void test_timers_above_tval_max(enum arch_timer timer)
 {
@@ -831,6 +888,7 @@ static void guest_run_iteration(enum arch_timer timer)
 	test_timers_sanity_checks(timer);
 
 	test_timers_past_counter_wrap(timer);
+	test_timers_far_ahead(timer);
 	test_timers_above_tval_max(timer);
 	test_timers_in_the_past(timer);
 
-- 
2.43.0

