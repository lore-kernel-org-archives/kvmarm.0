Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441513;
	b=odeOFUhEE+DnPdiKTxh84y0APeecy1YEKMm7fz3JS2U9huiKfTkEd4+szFSPb9DlJ47u
	 Hkl8+fvqWZZskNVvGTR7j82Gh64T8uLvKTZt//6K+PfSTP7kninE7dyyHhgFWtwqZDck2
	 +Fl/qQcQbZN1k5Pm3JXBoL8R2nS3RqqSG0sQ1liAbcDC1RplrW6UriWBantvmfnhElg2d
	 d8j1VMP/uS6CVu/EqHMIzYqsuf46WotjJm2dFR1vnO9Wu29zCoh5JmvSN/K/UrKzb+dyA
	 PUm4rVPK5YJpnXA3ghnXgVqLOIYFq4UisCl6eryZ4jcdzOreTAKwOljnTxuiwhmX7Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0bCCGGNWcmkYqB97t+4boTP5l8hb0Fsk4WtlhzkM6tk=;
	b=ARTrYXjEaYErrXjuKwqRGcfeaD6cCkZKGOxOhG3trwjiGef2G6RgqvG48SFBflQeG4FC
	 xgQzA02yep9HpCPi5VyUO6jARXRpzrCeTk8kOsYvf5G6eXLy5KS6DGhXa3o94Zk2sjwev
	 7M3MVCmArO6E1jYDYGv/Dlm86d9COLsWU5Y92IJZUWsoNL5jDttQTIcwGiKXJfOJ1hGGs
	 MVT96ZJMemfQGPdRYHEbAtD/Tr1AzgLJRGEnh2W9cj3aNs32WkNniOp6PsyVCLO06j2pc
	 ESyWmlfEWHEFmC9XbBG6kc1Ad1t71YMGYQ4w+Bl6zVkObXZ9DEFYSXa6Gz9WNrCNy4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BXTc5akh;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9622B606A682
	for <kvmarm@lists.linux.dev>; Mon, 28 Dec 2026 07:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9622B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BXTc5akh
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so34730605e9.0
        for <kvmarm@lists.linux.dev>; Sun, 27 Dec 2026 23:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441511; x=1799046311; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0bCCGGNWcmkYqB97t+4boTP5l8hb0Fsk4WtlhzkM6tk=;
        b=BXTc5akh3dX0kNSS1tUN5ZsvPfvpf3HUmr9oK9PpWUoB/dkU96cQEhzJZIw8PYsb6r
         6FOky2pSF5AfUKwmRnmBWz6WF0r16xvjyqmUdUcLUfY9u5X0rsjDgFtFCaIPwx825GYZ
         LmJ9VfKCR+tE7ufu7JSQHxX/z4Ge7qeurFKlzG2TmwmxkBaASCmBpTMzU+RVgc16/s9d
         iQY+Hw9uOZ39n0XsQfStRFMy1ubnH3Nf/eAatxHW+Z6Yg9MoqOZmfCZZ/pONtHgywFQT
         zM3TMbqO7zRKCOTkxKOWeEjE5d0hOxJTGI69TR7ugKp+NXoa9wL24TcGQ9dptWb3QjQe
         n3gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441511; x=1799046311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0bCCGGNWcmkYqB97t+4boTP5l8hb0Fsk4WtlhzkM6tk=;
        b=HnxWndebiIMgzjy/FR31DEqI4YdKDfvdnk/gmDvoWlPQz4IblACJe2VHDkiODC3UA1
         lzWy2eyq9k62pCc8t7OPglH2x49/xkscZSIgDEH7mK30wQUU1oNih+ZLDE/ueRm7FcW6
         0T8ki17a1yfInhtkZjbhAIQN+2Do2yiVIpMdxUceMFMRackCJl+K8rqnL8BnT+ENH8HR
         Z1EC0p7dckqQLUjQ8Cs8FoHP1e8pQbX8/VEi8KdqC7ObOjfEVwVCAPzQKWCpq2mmjIyO
         Nc9RxNrq9LYTb4kVNpBmR3Gn/yFoPmkUrf7HVxD2qxnROP4oBELf2cto5dd0uj/eMKMr
         Gflw==
X-Forwarded-Encrypted: i=1; AL+hErEfSnJ8KUhCFKq3s18IJ8/NE/oCGL6BQrv5Cex2ipZgq7oYdaDso9SjupWQfao61Qmi8bcJg/k=@lists.linux.dev
X-Gm-Message-State: AB4q+uEWEwplH0mGJMVURZaMKlRLd8Ac1ove3+WokNWRXHXdEfJHWxlD
	HUK2PubNe36RKRcp2b+jqkV8j2f2tRVshA+ty6LxU8qjaoxIRzppHieg
X-Gm-Gg: AZFdTZeQgqinXwALpH4mYo7UrvLzXNpq5BYtCbhVmBXYyKao0KoIJbdRoV5UlIl8u2F
	KyrMWRU5uTGDUh5CO8pV19ugI6B+ptBcuoJNKMq/nHiiZWKbZ2exTm0GcPQEkm/3RTci4X6yp42
	1tIhSBUILdRWJ9eLJvll5JFsVaHHYfAr+iQjUCAeIrGaGt023fJ9wCckipygvKDHVkQWD8S5XHW
	Y9NNh5KmDEKl+iBZCUnHd3kUCPjWZWfBf14jRJz7gBm2yRvDxkfHhEPcEpfCdwDglL4pnTBfnUv
	TkkLG2fGweQsWTbdEGdXNC7H2nPTMY+MGoEYMCE4NHgE8ytbFBdGWn0Vzq5Ggey+bIpB4B6gx+m
	uSDji7yhQgzQH18rabuZM2Wc82W9JoHRzpRuatR7pcyBfM6VG8XMXFuNlSA2UeZSV4VZXM6UoF7
	nm41ZViEodSyaUnnEfvSOjOSsLzEw0JM+HUVFy9SXwim50EBnVksqmpmXhxJsuakOmVjBqIWr4X
	ZnoSaoKHjWPY28lPSnTe1j0yWQF8OncN8BuRD6R0JMliecJykyCTKfXLrRqk/RpB/2A6oNWsJJ5
	gZktQLiM5/c/s3amNcSlfviZ2WUcOCwtUYTZjjGmGScq7Dy9P8fszcyjDYrhsiO86Zp84E/hfNl
	fyA23McA+s2wZNVATPiVCrdriJL1hRAgp3n4=
X-Received: by 2002:a05:600c:354c:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bdcf8cf479mr330680975e9.19.1798441510986;
        Sun, 27 Dec 2026 23:05:10 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.05.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:05:10 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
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
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 5/5] KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead
Date: Mon, 28 Dec 2026 12:04:16 +0500
Message-ID: <cbf854461bd85937e08233dee065b9264fad9732.1798440271.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798440271.git.haseeb.ashraf@siemens.com>
References: <cover.1798440271.git.haseeb.ashraf@siemens.com>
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
and at all ones, with the counter at 0 and at DEF_CNT. Check that CVAL
reads back, that ISTATUS stays clear, and that no interrupt is taken
when the vCPU is migrated to another physical CPU and reloaded. The
condition is evaluated as soon as the timer is enabled, so the test
does not wait.

When the host supports NV, the selftest library runs the guest at EL2,
so this also covers the timers of a guest hypervisor.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 .../kvm/arm64/arch_timer_edge_cases.c         | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
index d46799f..d55b94f 100644
--- a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
+++ b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
@@ -606,6 +606,53 @@ static void test_set_cnt_after_tval_max(enum arch_timer timer, irq_wait_method_t
 }
 
 /* Test timers set for: cval = now + TVAL_MAX + wait_ms / 2 */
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
+	u64 cnts[] = { 0, DEF_CNT };
+	int i, j;
+
+	for (i = 0; i < ARRAY_SIZE(cnts); i++) {
+		/* Counts ahead of the counter as read before writing CVAL */
+		u64 deltas[] = { BIT_ULL(63) - margin, BIT_ULL(63) + margin, 0 };
+
+		for (j = 0; j < ARRAY_SIZE(deltas); j++) {
+			u64 cval;
+
+			local_irq_disable();
+			reset_timer_state(timer, cnts[i]);
+			/* 0 stands for an all-ones CVAL */
+			cval = UINT64_MAX;
+			if (deltas[j])
+				cval = timer_get_cntct(timer) + deltas[j];
+			set_cval_irq(timer, cval, CTL_ENABLE);
+			isb();
+			GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+			GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
+
+			/*
+			 * Exit and reload the timer on another physical CPU. A
+			 * HW timer that wrongly fired is injected on the way
+			 * back, and taken as soon as IRQs are unmasked.
+			 */
+			local_irq_enable();
+			userspace_migrate_vcpu();
+			isb();
+			assert_irqs_handled(0);
+			GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+			GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
+			timer_set_ctl(timer, CTL_IMASK);
+		}
+	}
+}
+
 static void test_timers_above_tval_max(enum arch_timer timer)
 {
 	u64 cval;
@@ -831,6 +878,7 @@ static void guest_run_iteration(enum arch_timer timer)
 	test_timers_sanity_checks(timer);
 
 	test_timers_past_counter_wrap(timer);
+	test_timers_far_ahead(timer);
 	test_timers_above_tval_max(timer);
 	test_timers_in_the_past(timer);
 
-- 
2.43.0

