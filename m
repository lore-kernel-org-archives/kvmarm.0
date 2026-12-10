Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912045;
	b=Ri5iAAt4Zpq9G77wSV/bv/YqWtgKIQcxSK/dn/JvxLvox7zXOuS7/GNPjEYO3ObO9ydq
	 PvCB6E7If4xcHa3Y3xWudtEVdlsmhxbzHsjURuexteOfPPv5+8sldumKEMuoPDBgl2ezb
	 PwVNniH5Zrt0KNP5eLtKfyyWwAQLb3SVmYBRA108OcUeRx1kDTENdB3BpgqIwF7ym9LSE
	 2fWt87ICD2shwtgPAb4j4MYQEafGRDJhq66DqQi5qE4Zs6XPGbV5nU3SiL8xHe391YdTq
	 8Bp++BvXRAXqGXQ7BUJAsmjDQYhiOoe+fRHqrLLT+Bgse43EDrtoUiJJ0gjR0n+p4zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A2IUibF3zCYJeOgEyvWgGNxnGmZzviFRA295/h5AceE=;
	b=brejSMIISh+45dBYBQAbx8dK5MkY21gstO225kYRrJcOH0lY57ultRbDX7U822ZM+d6V
	 gvPoPSSHf06xUQAd/WcNCAJf8XgX8iHbyPBMC1RGE+vYgswHojZpu6eI+H+gnP5Hok479
	 Z614gThCVj+yVfApBxyiENOF1kCY6rauUGWexdmYlcZq/q08ICR7DzL7weRVorniXAYQw
	 8BzARWXIew+hi1yOTBVIt5N10MzEAysoHmpR4dgUhe6ETv17cmeayFkXTqN5zg8iupmLA
	 bHkqs+l/evp9bA5G1cJwr3JG695/YfNXn2dkT3U0eZFnPu6j+DknUN+RnFQzK+CifoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1mIK62R;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE129606A32F
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 14:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE129606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1mIK62R
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so15200845e9.0
        for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 06:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912043; x=1797516843; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A2IUibF3zCYJeOgEyvWgGNxnGmZzviFRA295/h5AceE=;
        b=E1mIK62Rf9gHXXnmvtXjlPqKgWSB8kwq/LPsR0qsTKcy1g24lW62O1VosYJ86m+C9D
         h73s/ODPm7uo2Fm5MVL49ziiOhtCVwpxxMyE1GM6jyEh6bT4kryVrTFq2oN9Nj1RI4+q
         Po6C/l5M5Y9RHnotdpYh08ZKpED4hsIuioxVBtMQu6IgrEN6AV5rsIU5A0SYPw9zSozX
         ScJntD6Q0a4KAsrXNwshf/qEhGDmvjU21bvzh9TErhojEFvwGxumPmYLqGwTDwoIRVvr
         0taAWY/bpRBXpdFEW1i4TzQUnDcjqw8qIm9iqYFfEqvKqRY4T8lmVOnkA73I0kKcSGXz
         oNMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912043; x=1797516843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A2IUibF3zCYJeOgEyvWgGNxnGmZzviFRA295/h5AceE=;
        b=2nWp3Bna/VkSQdtmCcWi4UYH79Gnop0CYybeDBAkS1I1QayZAcCOdSWSI+gVKgcL0x
         JUIklVt4RyVLaGkkgoWpUL9rhTORhNUrm6etkA8CKyYHE0WoImfZ0KVbN9sbkcusjLfc
         bK6E80Gr35E1X2PWmky90RIbuSwDqHK8AkB6bDadlVwOOHdRyti+0ILSKc1fPidjglLg
         JdRhYKO3yfLSwi8AfttZisVj17khmDYq2w8pb6YthsbjYfgX5dsRQji1UBsJRChvddJt
         a038C8j1q3qUAa+M/2olzYf+U8j2scaj6EC48Wosx+nXzAa85WJsry9AWUwXmV0KgzeG
         TE+Q==
X-Forwarded-Encrypted: i=1; AL+hErH/apg530jakcl/ZpH1ataWRBw2nAuV+O8LGlO8KKU9aDuLgquKznOSdMxAB8WttYjHriCNL2M=@lists.linux.dev
X-Gm-Message-State: APuU4Z+KLeJnoKsFy5EpggKl7HsmETkmf2MiUOvhXQuUx8/8Okv8wu2A
	acVFQAgDtEHLJGifRp3C3FgDihNp8O+ejRoJyLxxOhRkf4BWgb+/YZ1c
X-Gm-Gg: AZFdTZdEMPn6TWaqWiZ3LnABQbo2moDPPgbQ4hKxGpWw9z9tvX+kgq61evxR2NjJvyj
	CxaYcfFVcN/I6FV2j3yzRlF4H/Yi5ACwbXOwvwfRCycg56sKSEEc7n2V4sado1vO0eW5w3xqdO9
	6+63q0BQN+siTl8mN+WiACnjbKEVljuHHeZ5ndyJGPyF0ipd7h7/4NHkwbxKSKYlsdwnUQxXBAD
	siEqo4glvcIGcaoTOukFDiASVMHQXJz1X5VNEBKulKCD5oFn2TXRDQFCO6MRGDp4IzyxnMwRtma
	dXEa9wE3mM/mJHSKtXEVRGK2OMHy2DoIbFBLlBjT8cPIZTxFgUpH6VYoX38Md29D1wmg2DO/gCq
	egPHBfp34w4i3gOIdTUx38mhDd7OtiiAwoB+U+POBSgEvJekhlbu52HlyMUVj5s3SurWopIo8iE
	SMXD3lLfoDeos8AvTM0HlRLfR+OZpJdchVjKUzO5hSdN0zeykWWrDNGq7KzcrZKiR3RMADm3TiG
	b9hefVRJSMLtuWYT3tIe7fosImciWbyKKw9JLyzy6YR9xCZMLVrcpXXbrsd+8Zb7G3s9FX7UxcG
	oMWqoyD5gWi6tapF6XeALIBC1xLW9ARmvrZcV//in35pCEuoCvETHVxwltIJk2u9a5CeIEM4zXi
	8ykC4upJbH/vIPKJcPGFc0MQ5DmvT
X-Received: by 2002:a05:600c:828a:b0:4bc:2600:b6e6 with SMTP id 5b1f17b1804b1-4bc2600b8b9mr610705e9.31.1796912042990;
        Thu, 10 Dec 2026 06:14:02 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.15.109])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm26137395e9.3.2026.12.10.06.13.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:14:02 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 4/5] KVM: selftests: arm64: Test far away timer deadlines
Date: Thu, 10 Dec 2026 19:13:27 +0500
Message-ID: <23ef006479664dcf8634b52b89c45530eb6ed8bd.1796901286.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796901286.git.haseeb.ashraf@siemens.com>
References: <cover.1796901286.git.haseeb.ashraf@siemens.com>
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

Check that an enabled and unmasked timer stays unmet and signals
nothing when its deadline is UINT64_MAX, or 2^63 + 100 ms, 2^63 + 1 ms,
2^63 - 1 ms, 2^63 - 100 ms or 2^62 + 1 ms counts away from the
counter, for a counter at 0 and at 2^62, and that CVAL and CTL read
back as written, also after the vcpu was moved to another physical
CPU. The counter moves on between the read and the write of CVAL, so
the exact limits cannot be tested and the deadlines keep clear of them.

Also check that a vcpu that waits for an interrupt, with a far
deadline on one timer and a near one on the other, wakes up for the
near one, not before it and not for the far one. This is a functional
test; it does not prove that WFI blocked or that KVM did not rearm the
background timer early.

Some HW (AmpereOne AC04_CPU_14) inverts the timer condition for a
deadline that is 2^63 or more counts away: a guest that writes all
ones to disable a timer then gets an interrupt that never goes away.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 .../kvm/arm64/arch_timer_edge_cases.c         | 99 +++++++++++++++++++
 1 file changed, 99 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
index d46799ff91dc..6d216e73059c 100644
--- a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
+++ b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
@@ -587,6 +587,102 @@ static void test_timers_sanity_checks(enum arch_timer timer)
 	timers_sanity_checks(timer, true);
 }
 
+static void check_far_deadline(enum arch_timer timer, uint64_t cval)
+{
+	uint32_t ctl = timer_get_ctl(timer);
+
+	GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+	GUEST_ASSERT_EQ(ctl & (CTL_ENABLE | CTL_IMASK | CTL_ISTATUS), CTL_ENABLE);
+}
+
+/*
+ * A deadline 2^63 counts or more away must not be met, and must not
+ * signal anything, whatever the counter. Some HW (AmpereOne AC04_CPU_14)
+ * gets this wrong. Deadlines are relative to the counter, and on both
+ * sides of the limit.
+ */
+static void test_far_deadlines(enum arch_timer timer)
+{
+	uint64_t slack = msec_to_cycles(100);
+	uint64_t fine = msec_to_cycles(1);
+	uint64_t cnts[] = { 0, BIT_ULL(62) };
+	/*
+	 * Counts from the counter, read before CVAL is written: the counter moves
+	 * on in between, so the exact limits cannot be hit and the deadlines stay
+	 * clear of them. UINT64_MAX stands for an absolute deadline.
+	 */
+	uint64_t deltas[] = {
+		UINT64_MAX,
+		BIT_ULL(63) + slack,
+		BIT_ULL(63) + fine,
+		BIT_ULL(63) - fine,
+		BIT_ULL(63) - slack,
+		BIT_ULL(62) + fine,
+	};
+	uint64_t cval;
+	int i, j;
+
+	for (i = 0; i < ARRAY_SIZE(cnts); i++) {
+		for (j = 0; j < ARRAY_SIZE(deltas); j++) {
+			local_irq_disable();
+			reset_timer_state(timer, cnts[i]);
+
+			cval = deltas[j];
+			if (cval != UINT64_MAX)
+				cval += timer_get_cntct(timer);
+
+			set_cval_irq(timer, cval, CTL_ENABLE);
+			local_irq_enable();
+			isb();
+
+			check_far_deadline(timer, cval);
+			userspace_migrate_vcpu();
+			check_far_deadline(timer, cval);
+
+			/* An unmasked timer that fires early shows up as an IRQ */
+			sleep_poll(timer, TIMEOUT_NO_IRQ_US);
+			check_far_deadline(timer, cval);
+			assert_irqs_handled(0);
+
+			timer_set_ctl(timer, CTL_IMASK);
+		}
+	}
+}
+
+/*
+ * A vcpu that waits for an interrupt with a far deadline on one timer and a
+ * near one on the other must eventually receive the near interrupt, not the
+ * far one. This does not prove that the vCPU blocked or that its background
+ * timer was never rearmed early.
+ */
+static void test_far_deadline_wfi(enum arch_timer timer)
+{
+	enum arch_timer near_timer = timer == VIRTUAL ? PHYSICAL : VIRTUAL;
+	uint64_t delay = msec_to_cycles(30);
+	uint64_t start;
+
+	local_irq_disable();
+	atomic_set(&shared_data.handled, 0);
+	atomic_set(&shared_data.spurious, 0);
+
+	timer_set_cval(timer, UINT64_MAX);
+	timer_set_ctl(timer, CTL_ENABLE);
+
+	start = timer_get_cntct(near_timer);
+	timer_set_cval(near_timer, start + delay);
+	timer_set_ctl(near_timer, CTL_ENABLE);
+
+	wait_for_non_spurious_irq();
+
+	GUEST_ASSERT(timer_get_cntct(near_timer) - start >= delay);
+	assert_irqs_handled(1);
+	check_far_deadline(timer, UINT64_MAX);
+
+	timer_set_ctl(timer, CTL_IMASK);
+	timer_set_ctl(near_timer, CTL_IMASK);
+	local_irq_enable();
+}
+
 static void test_set_cnt_after_tval_max(enum arch_timer timer, irq_wait_method_t wm)
 {
 	local_irq_disable();
@@ -864,6 +960,9 @@ static void guest_code(enum arch_timer timer)
 		guest_run_iteration(timer);
 	}
 
+	test_far_deadlines(timer);
+	test_far_deadline_wfi(timer);
+
 	test_long_timer_delays(timer);
 	GUEST_DONE();
 }
-- 
2.43.0

